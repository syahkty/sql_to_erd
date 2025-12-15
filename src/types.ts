export interface Column {
  name: string;
  type: string;
  isPrimary: boolean;
  isForeignKey: boolean;
  references?: {
    table: string;
    column: string;
  };
}

export interface TableData {
  name: string;
  columns: Column[];
}

// Ensure Node and Edge types are compatible with React Flow if needed, 
// but we'll use these for our internal parsed structure.
export interface ParsedSchema {
  tables: TableData[];
  relationships: Relationship[];
}

export interface Relationship {
  fromTable: string;
  fromColumn: string;
  toTable: string;
  toColumn: string;
}
