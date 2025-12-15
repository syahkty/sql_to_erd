import { memo } from 'react';
import { Handle, Position } from 'reactflow';
import { Column } from '../types';
import { cn } from '../lib/utils';
import { Key, Unlink } from 'lucide-react';

interface TableNodeProps {
  data: {
    label: string;
    columns: Column[];
  };
}

export default memo(function TableNode({ data }: TableNodeProps) {
  return (
    <div className="min-w-[200px] bg-card border border-border rounded-md shadow-sm overflow-hidden text-sm">
      <div className="bg-primary/5 px-3 py-2 border-b border-border font-semibold flex items-center justify-between">
        <span>{data.label}</span>
      </div>
      <div className="divide-y divide-border bg-card/50">
        {data.columns.map((col) => (
          <div key={col.name} className="px-3 py-1.5 flex items-center justify-between relative group hover:bg-muted/50 transition-colors">
            
            <div className="flex items-center gap-2">
                 {col.isPrimary && <Key className="w-3 h-3 text-yellow-500" />}
                 {col.isForeignKey && <Unlink className="w-3 h-3 text-blue-400 rotate-45" />}
                 <span className={cn("text-foreground", col.isPrimary && "font-medium")}>
                    {col.name}
                 </span>
            </div>
            
            <span className="text-xs text-muted-foreground ml-4">
              {col.type}
            </span>

             {/* Handles for edges - simplified: Left Target, Right Source for now. 
                 In a real ERD we usually have handles on both sides for every column, 
                 but mapping specific handles to columns in React Flow is complex.
                 We will use handles on the NODE body for simplicity, or we can add hidden handles.
                 Let's stick to Node Handles for simplicity in V1.
              */}
          </div>
        ))}
      </div>
       {/* 
          We place one target handle on left and one source on right for simple left-to-right flow.
          Dagre usually arranges top-down or left-right.
       */}
      <Handle type="target" position={Position.Left} className="!bg-primary !w-3 !h-3" />
      <Handle type="source" position={Position.Right} className="!bg-primary !w-3 !h-3" />
    </div>
  );
});
