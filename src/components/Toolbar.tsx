import { Panel } from 'reactflow';
import { Database, CircleDot, Diamond, PaintBucket } from 'lucide-react';

interface ToolbarProps {
  onAddEntity: () => void;
  onAddAttribute: () => void;
  onAddRelationship: () => void;
  onColorChange: (color: string) => void;
  onBulkColorChange: (type: 'entity' | 'attribute' | 'relationship', color: string) => void;
}

export default function Toolbar({ onAddEntity, onAddAttribute, onAddRelationship, onColorChange, onBulkColorChange }: ToolbarProps) {
  const colors = [
      '#3b82f6', // blue-500
      '#ef4444', // red-500
      '#10b981', // emerald-500
      '#f59e0b', // amber-500
      '#8b5cf6', // violet-500
      '#ec4899', // pink-500
      '#64748b', // slate-500
      '#ffffff', // white
  ];

  return (
    <Panel position="top-center" className="bg-white/90 dark:bg-slate-900/90 backdrop-blur p-2 rounded-xl border border-slate-200 dark:border-slate-800 shadow-xl flex gap-4 items-center">
      {/* Add Nodes */}
      <div className="flex gap-2 border-r border-slate-200 dark:border-slate-700 pr-4">
        <button onClick={onAddEntity} className="flex flex-col items-center gap-1 p-2 hover:bg-slate-100 dark:hover:bg-slate-800 rounded text-xs text-slate-600 dark:text-slate-300 transition-colors" title="Add Entity">
            <Database className="w-5 h-5 text-blue-500" />
            <span>Entity</span>
        </button>
        <button onClick={onAddAttribute} className="flex flex-col items-center gap-1 p-2 hover:bg-slate-100 dark:hover:bg-slate-800 rounded text-xs text-slate-600 dark:text-slate-300 transition-colors" title="Add Attribute">
            <CircleDot className="w-5 h-5 text-slate-500" />
            <span>Attribute</span>
        </button>
        <button onClick={onAddRelationship} className="flex flex-col items-center gap-1 p-2 hover:bg-slate-100 dark:hover:bg-slate-800 rounded text-xs text-slate-600 dark:text-slate-300 transition-colors" title="Add Relationship">
            <Diamond className="w-5 h-5 text-indigo-500" />
            <span>Relation</span>
        </button>
      </div>

      {/* Selected Node Color */}
      <div className="flex gap-1 items-center border-r border-slate-200 dark:border-slate-700 pr-4">
        {colors.map(c => (
            <button key={c} onClick={() => onColorChange(c)} className="w-6 h-6 rounded-full border border-slate-200 shadow-sm" style={{ backgroundColor: c }} title={`Color Selection: ${c}`} />
        ))}
        <div className="relative w-6 h-6 rounded-full overflow-hidden border border-slate-200 shadow-sm bg-gradient-to-br from-red-500 via-green-500 to-blue-500 cursor-pointer">
            <input type="color" className="opacity-0 absolute inset-0 w-full h-full cursor-pointer" title="Custom Color Selection" onChange={(e) => onColorChange(e.target.value)} />
        </div>
      </div>

      {/* Bulk Coloring */}
      <div className="flex gap-2 items-center">
            <div className="relative group p-2 hover:bg-slate-100 dark:hover:bg-slate-800 rounded cursor-pointer">
                <div className="flex flex-col items-center gap-1">
                    <div className="relative">
                        <PaintBucket className="w-4 h-4 text-blue-500" />
                        <Database className="w-3 h-3 absolute -bottom-1 -right-1 text-slate-500" />
                    </div>
                    <span className="text-[10px] text-slate-500">All Ent</span>
                </div>
                <input type="color" className="opacity-0 absolute inset-0 w-full h-full cursor-pointer" title="Color ALL Entities" onChange={(e) => onBulkColorChange('entity', e.target.value)} />
            </div>

            <div className="relative group p-2 hover:bg-slate-100 dark:hover:bg-slate-800 rounded cursor-pointer">
                <div className="flex flex-col items-center gap-1">
                    <div className="relative">
                        <PaintBucket className="w-4 h-4 text-slate-500" />
                        <CircleDot className="w-3 h-3 absolute -bottom-1 -right-1 text-slate-500" />
                    </div>
                    <span className="text-[10px] text-slate-500">All Attr</span>
                </div>
                <input type="color" className="opacity-0 absolute inset-0 w-full h-full cursor-pointer" title="Color ALL Attributes" onChange={(e) => onBulkColorChange('attribute', e.target.value)} />
            </div>

             <div className="relative group p-2 hover:bg-slate-100 dark:hover:bg-slate-800 rounded cursor-pointer">
                <div className="flex flex-col items-center gap-1">
                    <div className="relative">
                        <PaintBucket className="w-4 h-4 text-indigo-500" />
                        <Diamond className="w-3 h-3 absolute -bottom-1 -right-1 text-slate-500" />
                    </div>
                     <span className="text-[10px] text-slate-500">All Rel</span>
                </div>
                <input type="color" className="opacity-0 absolute inset-0 w-full h-full cursor-pointer" title="Color ALL Relationships" onChange={(e) => onBulkColorChange('relationship', e.target.value)} />
            </div>
      </div>
    </Panel>
  );
}
