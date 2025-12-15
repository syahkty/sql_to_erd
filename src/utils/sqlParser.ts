import { ParsedSchema, TableData, Column, Relationship } from '../types';

export function parseSql(sql: string): ParsedSchema {
  const tables: TableData[] = [];
  const relationships: Relationship[] = [];

  const cleanSql = sql
    .replace(/--.*$/gm, '') 
    .replace(/\/\*[\s\S]*?\*\//g, ''); 

  // We need to loop manually to find CREATE TABLE and match parentheses accurately
  const createTablePtn = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`"]?(\w+)[`"]?\.([`"]?))?[`"]?(\w+)[`"]?\s*\(/gmi;
  const betterCreateTablePtn = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`"]?(\w+)[`"]?\.)?[`"]?(\w+)[`"]?\s*\(/gmi;

  let match;
  // Use a loop that manually advances the index
  while ((match = betterCreateTablePtn.exec(cleanSql)) !== null) {
      const tableName = match[2];
      const startIndex = betterCreateTablePtn.lastIndex; // Index right after the opening '('
      
      // Find the closing parenthesis
      let parenDepth = 0;
      let stopIndex = -1;
      
      // We start inside the first parenthesis (depth 1 implicitly if we consider the one we just passed)
      // Actually we are scanning the body, so we start depth 0, and wait for -1? 
      // No, let's treat startIndex as inside. We need to find the matching closing.
      // Scan content:
      let depth = 1;
      for (let i = startIndex; i < cleanSql.length; i++) {
          const char = cleanSql[i];
          if (char === '(') depth++;
          if (char === ')') depth--;
          
          if (depth === 0) {
              stopIndex = i;
              break;
          }
      }
      
      if (stopIndex === -1) continue; // Malformed or cut off

      const body = cleanSql.substring(startIndex, stopIndex);
      
      // ... parse body ...
      const columns: Column[] = [];
      const columnLines = splitSqlBody(body);

      columnLines.forEach(line => {
          line = line.trim();
          if (!line) return;

          if (/^PRIMARY\s+KEY/i.test(line)) {
              const pkMatch = /\((.*?)\)/.exec(line);
              if (pkMatch) {
                  const pkStr = pkMatch[1];
                  const pkCols = pkStr.split(',').map(s => s.replace(/[`"]/g, '').trim());
                  pkCols.forEach(pkName => {
                      const col = columns.find(c => c.name === pkName);
                      if (col) col.isPrimary = true;
                  });
              }
              return;
          }

          if (/^CONSTRAINT/i.test(line) || /^FOREIGN\s+KEY/i.test(line)) {
             // Robust FK regex that allows for spaces and quotes
             const fkMatch = /FOREIGN\s+KEY\s*\(\s*[`"]?(\w+)[`"]?\s*\)\s*REFERENCES\s*[`"]?(\w+)[`"]?\s*\(\s*[`"]?(\w+)[`"]?\s*\)/i.exec(line);
             if (fkMatch) {
                 const [_, colName, refTable, refCol] = fkMatch;
                 const col = columns.find(c => c.name === colName);
                 if (col) {
                     col.isForeignKey = true;
                     col.references = { table: refTable, column: refCol };
                 } 
                 relationships.push({
                     fromTable: tableName,
                     fromColumn: colName,
                     toTable: refTable,
                     toColumn: refCol
                 });
             }
             return;
          }
          
          const colMatch = /^`?(\w+)`?\s+([a-zA-Z0-9().]+)/.exec(line);
          if (colMatch) {
              const [_, Name, Type] = colMatch;
              const isPrimary = /PRIMARY\s+KEY/i.test(line);
              columns.push({
                  name: Name,
                  type: Type,
                  isPrimary: isPrimary,
                  isForeignKey: false 
              });
          }
      });


      tables.push({ name: tableName, columns });
  }

  // Parse ALTER TABLE for Foreign Keys (common in phpMyAdmin dumps)
  // Pattern: ALTER TABLE `tablename` ADD CONSTRAINT `fk_name` FOREIGN KEY (`col`) REFERENCES `ref_table` (`ref_col`) ...
  const alterTablePtn = /ALTER\s+TABLE\s+[`"]?(\w+)[`"]?\s+ADD\s+CONSTRAINT\s+[`"]?(\w+)[`"]?\s+FOREIGN\s+KEY\s*\(\s*[`"]?(\w+)[`"]?\s*\)\s*REFERENCES\s*[`"]?(\w+)[`"]?\s*\(\s*[`"]?(\w+)[`"]?\s*\)/gmi;
  
  while ((match = alterTablePtn.exec(cleanSql)) !== null) {
      const [_, tableName, constraintName, colName, refTable, refCol] = match;
      
      // Add relationship
      relationships.push({
          fromTable: tableName,
          fromColumn: colName,
          toTable: refTable,
          toColumn: refCol
      });

      // Update Column metadata
      const table = tables.find(t => t.name === tableName);
      if (table) {
          const col = table.columns.find(c => c.name === colName);
          if (col) {
              col.isForeignKey = true;
              col.references = { table: refTable, column: refCol };
          }
      }
  }

  return { tables, relationships };
}

function splitSqlBody(body: string): string[] {
    const parts = [];
    let current = '';
    let parenDepth = 0;

    for (let i = 0; i < body.length; i++) {
        const char = body[i];
        if (char === '(') parenDepth++;
        if (char === ')') parenDepth--;
        if (char === ',' && parenDepth === 0) {
            parts.push(current.trim());
            current = '';
        } else {
            current += char;
        }
    }
    if (current.trim()) parts.push(current.trim());
    return parts;
}
