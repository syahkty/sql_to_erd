import { memo, useState } from 'react';
import { Handle, Position, NodeProps } from 'reactflow';
import { Lock, Unlock } from 'lucide-react';
import { cn } from '../lib/utils';

export default memo(function EntityNode({ id, data, selected }: NodeProps) {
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
    <div 
        onDoubleClick={handleDoubleClick}
        className={cn(
            "group min-w-[120px] px-4 py-2 text-white border-2 shadow-md flex items-center justify-center text-center",
            selected ? "ring-2 ring-offset-2 ring-blue-500" : ""
        )}
        style={{
             backgroundColor: data.color || '#3b82f6', // Default blue-500
             borderColor: data.color ?  '#1e293b' : '#1d4ed8', // Darker border
             color: data.color === '#ffffff' ? '#000000' : '#ffffff'
        }}
    >
        {isEditing ? (
            <input 
                value={label}
                onChange={(e) => setLabel(e.target.value)}
                onBlur={handleBlur}
                autoFocus
                className="bg-transparent text-white text-center w-full outline-none border-b border-white"
            />
        ) : (
             <span className="font-bold pointer-events-none">{label}</span>
        )}

        <button 
            className={cn(
                "absolute -top-3 -right-3 p-1 rounded-full bg-slate-100 border border-slate-300 shadow-sm hover:bg-slate-200 text-slate-600 cursor-pointer nodrag nopan z-50 transition-opacity duration-200",
                selected ? "opacity-100" : "opacity-0 pointer-events-none"
            )}
            onClick={(e) => {
                e.preventDefault(); 
                e.stopPropagation();
                data.onLockToggle?.(id);
            }}
            onMouseDown={(e) => e.stopPropagation()} // Critical: prevent drag start on button click
            onDoubleClick={(e) => e.stopPropagation()} // Prevent node edit on button dblclick
            title={data.isLocked ? "Unlock Attributes" : "Lock Attributes"}
        >
            {data.isLocked ? <Lock className="w-3 h-3" /> : <Unlock className="w-3 h-3" />}
        </button>
      
      {/* Handles for connections from any direction */}
      <Handle id="top" type="source" position={Position.Top} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="right" type="source" position={Position.Right} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="bottom" type="source" position={Position.Bottom} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="left" type="source" position={Position.Left} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      
      <Handle id="top" type="target" position={Position.Top} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="right" type="target" position={Position.Right} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="bottom" type="target" position={Position.Bottom} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
      <Handle id="left" type="target" position={Position.Left} className="w-2 h-2 bg-slate-400 opacity-0 group-hover:opacity-100 transition-opacity" />
    </div>
  );
});
