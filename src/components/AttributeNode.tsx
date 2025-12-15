import { memo, useState } from 'react';
import { Handle, Position, NodeProps } from 'reactflow';
import { cn } from '../lib/utils';

export default memo(function AttributeNode({ id, data, selected }: NodeProps) {
  const [isEditing, setIsEditing] = useState(false);
  const [label, setLabel] = useState(data.label);

  const handleDoubleClick = () => {
    setIsEditing(true);
  };

  const handleBlur = () => {
    setIsEditing(false);
    data.onLabelChange?.(id, label);
  };

  return (
    <div className="group relative w-[120px] h-[50px] flex items-center justify-center">
       {/* SVG Oval Background */}
       <svg className="absolute inset-0 w-full h-full drop-shadow-sm overflow-visible" style={{ color: '#f1f5f9' }}>
            <ellipse 
                cx="60" 
                cy="25" 
                rx="60" 
                ry="25" 
                className={cn(
                    "stroke-1",
                    data.isPrimary ? "underline" : "", 
                    selected ? "stroke-[3px] stroke-blue-400" : ""
                )}
                style={{ 
                    fill: data.color || '#ffffff', 
                    stroke: '#64748b' 
                }}
            />
            {data.isPrimary && (
                 <ellipse cx="60" cy="25" rx="55" ry="20" className="fill-none stroke-slate-300 stroke-1" />
            )}
       </svg>

       <div className="relative z-10 w-full text-center px-2 pointer-events-none">
           {isEditing ? (
                <input 
                    value={label}
                    onChange={(e) => setLabel(e.target.value)}
                    onBlur={handleBlur}
                    autoFocus
                    className="bg-transparent text-center w-full outline-none border-b border-slate-500 text-sm pointer-events-auto"
                />
            ) : (
                <span 
                    onDoubleClick={handleDoubleClick}
                    className={cn(
                        "text-sm text-slate-800 pointer-events-auto",
                        data.isPrimary && "font-bold underline decoration-slate-400 decoration-2"
                    )}
                >
                    {label}
                </span>
            )}
       </div>

       {/* Floating Edges don't strictly need Handles, but React Flow does. 
           We place one central handle or invisible ones. 
           FloatingEdge calculates position from node bounds, so handle pos doesn't matter much visually. 
       */}
       <Handle type="source" position={Position.Bottom} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
       
       {/* Use a center target handle for easier dropping */}
       <Handle type="target" position={Position.Top} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" style={{ top: '50%' }} />
    </div>
  );
});
