import dagre from 'dagre';
import { Node, Edge, Position } from 'reactflow';

const nodeWidth = 250;
const nodeHeight = 50; // approximate, varies by columns

export const getLayoutedElements = (nodes: Node[], edges: Edge[], direction = 'LR') => {
  const dagreGraph = new dagre.graphlib.Graph();
  dagreGraph.setDefaultEdgeLabel(() => ({}));

  dagreGraph.setGraph({ rankdir: direction });

  // 1. Separate Backbone (Entities, Relationships) from Attributes
  const backboneNodes = nodes.filter(n => n.type === 'entity' || n.type === 'relationship');
  const backboneNodeIds = new Set(backboneNodes.map(n => n.id));
  
  // Only use edges connecting backbone nodes for Dagre
  const backboneEdges = edges.filter(e => backboneNodeIds.has(e.source) && backboneNodeIds.has(e.target));

  backboneNodes.forEach((node) => {
    let width = 150;
    let height = 50;
    if (node.type === 'relationship') {
        width = 100; // Diamond
        height = 80;
    }
    dagreGraph.setNode(node.id, { width, height });
  });

  backboneEdges.forEach((edge) => {
    dagreGraph.setEdge(edge.source, edge.target);
  });

  dagre.layout(dagreGraph);

  // Helper to store final positions
  const positions: Record<string, { x: number, y: number }> = {};

  // 2. Set Backbone Positions
  backboneNodes.forEach((node) => {
    const pos = dagreGraph.node(node.id);
    let width = 150;
    let height = 50;
    if (node.type === 'relationship') {
        width = 100;
        height = 80;
    }
    positions[node.id] = {
      x: pos.x - width / 2,
      y: pos.y - height / 2,
    };
  });

  // 3. Position Attributes Radially around connected Entities
  // First, map entities to their attributes
  const entityAttributes: Record<string, string[]> = {};
  
  edges.forEach(edge => {
      // connecting Edge: Attribute <-> Entity
      const isSourceBackbone = backboneNodeIds.has(edge.source);
      const isTargetBackbone = backboneNodeIds.has(edge.target);
      
      if (isSourceBackbone && !isTargetBackbone) {
          // Source is Entity/Rel, Target is Attribute
          if (!entityAttributes[edge.source]) entityAttributes[edge.source] = [];
          entityAttributes[edge.source].push(edge.target);
      } else if (!isSourceBackbone && isTargetBackbone) {
          // Target is Entity/Rel, Source is Attribute
          if (!entityAttributes[edge.target]) entityAttributes[edge.target] = [];
          entityAttributes[edge.target].push(edge.source);
      }
  });

  // Now calculate positions
  Object.keys(entityAttributes).forEach(entityId => {
      const attributeIds = entityAttributes[entityId];
      if (!positions[entityId]) return; // Should not happen if backbone logic is correct

      const center = positions[entityId];
      // Entity Center (approximate, since position is top-left)
      // Assuming Entity is roughly 150x50, Center is x+75, y+25
      const cx = center.x + 75;
      const cy = center.y + 25;

      const radius = 180; // Distance for attributes
      const angleStep = (2 * Math.PI) / attributeIds.length;

      attributeIds.forEach((attrId, index) => {
          const angle = index * angleStep;
          // Attribute size approx 120x40
          const attrW = 120;
          const attrH = 40;
          
          positions[attrId] = {
              x: cx + radius * Math.cos(angle) - (attrW / 2),
              y: cy + radius * Math.sin(angle) - (attrH / 2)
          };
      });
  });

  // 4. Update Nodes
  const layoutedNodes = nodes.map((node) => {
      if (positions[node.id]) {
          return { ...node, position: positions[node.id] };
      }
      return node; // Fallback for orphans
  });

  return { nodes: layoutedNodes, edges };
};

export const routeEdges = (nodes: Node[], edges: Edge[]) => {
    return edges.map(edge => {
        const sourceNode = nodes.find(n => n.id === edge.source);
        const targetNode = nodes.find(n => n.id === edge.target);

        if (!sourceNode || !targetNode) return edge;

        const sx = sourceNode.position.x + (sourceNode.width || 150) / 2;
        const sy = sourceNode.position.y + (sourceNode.height || 50) / 2;
        const tx = targetNode.position.x + (targetNode.width || 150) / 2;
        const ty = targetNode.position.y + (targetNode.height || 50) / 2;

        const dx = tx - sx;
        const dy = ty - sy;

        // Simple heuristic: Determine dominant direction
        let sourceHandle = 'bottom';
        let targetHandle = 'top';

        if (Math.abs(dx) > Math.abs(dy)) {
            // Horizontal
            if (dx > 0) {
                sourceHandle = 'right';
                targetHandle = 'left';
            } else {
                sourceHandle = 'left';
                targetHandle = 'right';
            }
        } else {
            // Vertical
            if (dy > 0) {
                sourceHandle = 'bottom';
                targetHandle = 'top';
            } else {
                sourceHandle = 'top';
                targetHandle = 'bottom';
            }
        }

        return {
            ...edge,
            sourceHandle,
            targetHandle,
            type: 'smoothstep', // Ensure edges are orthogonal/angular, not curved bezier
        };
    });
};
