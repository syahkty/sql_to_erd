
// Mocking the parseSql logic from src/utils/sqlParser.ts to test it directly
function parseSql(sql) {
  const tables = [];
  const relationships = [];

  const cleanSql = sql
    .replace(/--.*$/gm, '') 
    .replace(/\/\*[\s\S]*?\*\//g, ''); 

  const tableRegex = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`"]?(\w+)[`"]?\.([`"]?))?[`"]?(\w+)[`"]?\s*\(([\s\S]*?)\)(?:;|$)/gmi;
  
  // Revised Regex for "CREATE TABLE [schema.]table"
  const betterRegex = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`"]?(\w+)[`"]?\.)?[`"]?(\w+)[`"]?\s*\(([\s\S]*?)\)(?:;|$)/gmi;
  
  let match;
  while ((match = betterRegex.exec(cleanSql)) !== null) {
      const tableName = match[2]; 
      const body = match[3];
      
      console.log(`Found Table: ${tableName}`);
      
      const columns = [];
      const columnLines = splitSqlBody(body);

      columnLines.forEach(line => {
          line = line.trim();
          if (!line) return;

          console.log(`  Processing Line: ${line}`);

          if (/^PRIMARY\s+KEY/i.test(line)) {
              return;
          }

          if (/^CONSTRAINT/i.test(line) || /^FOREIGN\s+KEY/i.test(line)) {
             console.log(`    -> Detected Constraint/FK line`);
             const fkMatch = /FOREIGN\s+KEY\s*\(`?(\w+)`?\)\s*REFERENCES\s*`?(\w+)`?\s*\(`?(\w+)`?\)/i.exec(line);
             if (fkMatch) {
                 const [_, colName, refTable, refCol] = fkMatch;
                 console.log(`       -> CAPTURED FK: ${colName} -> ${refTable}(${refCol})`);
                 relationships.push({
                     fromTable: tableName,
                     fromColumn: colName,
                     toTable: refTable,
                     toColumn: refCol
                 });
             } else {
                 console.log(`       -> FAILED to match FK regex on this line!`);
             }
             return;
          }
      });
  }

  return { relationships };
}

function splitSqlBody(body) {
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

const testSql = `
CREATE TABLE \`users\` (
  \`id\` int(11) NOT NULL AUTO_INCREMENT,
  \`username\` varchar(255) NOT NULL,
  PRIMARY KEY (\`id\`)
);

CREATE TABLE \`posts\` (
  \`id\` int(11) NOT NULL AUTO_INCREMENT,
  \`user_id\` int(11) NOT NULL,
  PRIMARY KEY (\`id\`),
  CONSTRAINT \`fk_posts_user\` FOREIGN KEY (\`user_id\`) REFERENCES \`users\` (\`id\`)
);

CREATE TABLE \`comments\` (
  \`id\` int(11) NOT NULL,
  \`post_id\` int(11) NOT NULL,
  PRIMARY KEY (\`id\`),
  FOREIGN KEY (\`post_id\`) REFERENCES \`posts\` (\`id\`)
);
`;

const result = parseSql(testSql);
console.log("Final Relationships:", JSON.stringify(result.relationships, null, 2));
