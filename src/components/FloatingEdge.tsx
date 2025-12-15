import { useCallback } from 'react';
import { useStore, getBezierPath, getStraightPath, EdgeProps } from 'reactflow';
import { getEdgeParams } from '../utils/graphUtils';

export default function FloatingEdge({ id, source, target, markerEnd, style, selected }: EdgeProps) {
  const sourceNode = useStore(useCallback((store) => store.nodeInternals.get(source), [source]));
  const targetNode = useStore(useCallback((store) => store.nodeInternals.get(target), [target]));

  if (!sourceNode || !targetNode) {
    return null;
  }

  const { sx, sy, tx, ty } = getEdgeParams(sourceNode, targetNode);

  const [edgePath] = getStraightPath({
    sourceX: sx,
    sourceY: sy,
    targetX: tx,
    targetY: ty,
  });

  return (
    <>
      {/* Invisible thicker interaction path for easier clicking */}
      <path
        id={`${id}-interaction`}
        d={edgePath}
        fill="none"
        strokeOpacity={0}
        strokeWidth={20}
        className="react-flow__edge-interaction"
      />
      
      {/* Visible Path */}
      <path
        id={id}
        className="react-flow__edge-path"
        d={edgePath}
        markerEnd={markerEnd}
        style={{
            ...style,
            stroke: selected ? '#3b82f6' : (style?.stroke || '#b1b1b7'), // Blue if selected
            strokeWidth: selected ? (Number(style?.strokeWidth || 1) + 2) : style?.strokeWidth,
        }}
      />
    </>
  );
}
