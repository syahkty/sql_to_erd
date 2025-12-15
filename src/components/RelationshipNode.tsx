import { memo, useState } from 'react';
import { Handle, Position, NodeProps } from 'reactflow';
import { cn } from '../lib/utils';

export default memo(function RelationshipNode({ id, data, selected }: NodeProps) {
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
    <div className="group relative w-[120px] h-[80px] flex items-center justify-center">
        {/* SVG Diamond Background */}
        <svg className="absolute inset-0 w-full h-full drop-shadow-md overflow-visible">
            <polygon 
                points="60,0 120,40 60,80 0,40" 
                className={cn(
                    "stroke-2",
                    selected ? "stroke-[4px]" : ""
                )}
                style={{
                    fill: data.color || '#1e3a8a', // Default Blue 900
                    stroke: data.color || '#2563eb' // Default Blue 600
                }}
            />
        </svg>
        
        {/* Content */}
        <div className="relative z-10 pointer-events-none flex items-center justify-center w-full h-full px-4">
             {isEditing ? (
                <input 
                    value={label}
                    onChange={(e) => setLabel(e.target.value)}
                    onBlur={handleBlur}
                    autoFocus
                    className="bg-transparent text-white text-center w-full outline-none border-b border-white text-xs pointer-events-auto"
                />
            ) : (
                <span 
                    className="text-white text-sm font-bold pointer-events-auto truncate max-w-full" 
                    onDoubleClick={handleDoubleClick}
                    title={label}
                >
                    {label}
                </span>
            )}
        </div>

      {/* Handles - Centered on edges of the diamond roughly */}
      <Handle id="top" type="source" position={Position.Top} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="right" type="source" position={Position.Right} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="bottom" type="source" position={Position.Bottom} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="left" type="source" position={Position.Left} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      
      <Handle id="top" type="target" position={Position.Top} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="right" type="target" position={Position.Right} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="bottom" type="target" position={Position.Bottom} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="left" type="target" position={Position.Left} className="w-2 h-2 bg-blue-300 opacity-0 group-hover:opacity-100 transition-opacity" />
    </div>
  );
});
