import { useState, useCallback, useEffect, useRef } from 'react';
import ReactFlow, { 
  Background, 
  Controls, 
  Node, 
  Edge,
  applyNodeChanges,
  applyEdgeChanges,
  NodeChange,
  EdgeChange,
  ConnectionMode,
  addEdge,
  Panel,
  useReactFlow,
  ReactFlowProvider,
  MarkerType
} from 'reactflow';
import 'reactflow/dist/style.css';
import { Upload, Database, RefreshCcw, Download } from 'lucide-react';
import { toPng } from 'html-to-image';
import { cn } from './lib/utils';
import { parseSql } from './utils/sqlParser';
import { getLayoutedElements } from './utils/layout';
import FloatingEdge from './components/FloatingEdge';
import Toolbar from './components/Toolbar';
import EntityNode from './components/EntityNode';
import AttributeNode from './components/AttributeNode';
import RelationshipNode from './components/RelationshipNode';
import { useHistoryWithCallback } from './hooks/useHistory';

// Define custom node types
const edgeTypes = {
  floating: FloatingEdge,
};

const nodeTypes = {
  entity: EntityNode,
  attribute: AttributeNode,
  relationship: RelationshipNode,
};

function Flow() {
  const [nodes, setNodes] = useState<Node[]>([]);
  const [edges, setEdges] = useState<Edge[]>([]);
  const [isDragOver, setIsDragOver] = useState(false);
  const [hasLoaded, setHasLoaded] = useState(false);
  const { fitView } = useReactFlow();
  const { takeSnapshot, undo, redo } = useHistoryWithCallback(nodes, edges);

  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.ctrlKey && e.key === 'z') {
        e.preventDefault();
        undo(nodes, edges, (newNodes, newEdges) => {
            setNodes(newNodes);
            setEdges(newEdges);
        });
      } else if (e.ctrlKey && e.key === 'y') {
        e.preventDefault();
        redo(nodes, edges, (newNodes, newEdges) => {
            setNodes(newNodes);
            setEdges(newEdges);
        });
      }
    };
    
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [undo, redo, nodes, edges]);

  const onNodesChange = useCallback(
    (changes: NodeChange[]) => {
        setNodes((nds) => {
            let nextNodes = applyNodeChanges(changes, nds);
            
            // Find explicit Entity drags
            changes.forEach(change => {
                if (change.type === 'position' && change.dragging && change.position) {
                    const oldNode = nds.find(n => n.id === change.id);
                    const newNode = nextNodes.find(n => n.id === change.id);
                    
                    if (oldNode && newNode && oldNode.type === 'entity' && oldNode.data.isLocked) {
                        const dx = newNode.position.x - oldNode.position.x;
                        const dy = newNode.position.y - oldNode.position.y;
                        
                        if (dx !== 0 || dy !== 0) {
                             // Find connected attributes
                             const connectedEdges = edges.filter(e => e.source === change.id || e.target === change.id);
                             const attributeIds = new Set<string>();
                             
                             connectedEdges.forEach(e => {
                                 const otherId = e.source === change.id ? e.target : e.source;
                                 const otherNode = nds.find(n => n.id === otherId);
                                 if (otherNode && otherNode.type === 'attribute') {
                                     attributeIds.add(otherId);
                                 }
                             });
                             
                             // Move attributes immutably
                             nextNodes = nextNodes.map(node => {
                                 if (attributeIds.has(node.id)) {
                                     return {
                                         ...node,
                                         position: {
                                             x: node.position.x + dx,
                                             y: node.position.y + dy
                                         }
                                     };
                                 }
                                 return node;
                             });
                        }
                    }
                }
            });
            return nextNodes;
        });
    },
    [edges] // Dependency on edges to find connections
  );
  const onEdgesChange = useCallback(
    (changes: EdgeChange[]) => setEdges((eds) => applyEdgeChanges(changes, eds)),
    [],
  );

  const onLabelChange = useCallback((id: string, newLabel: string) => {
    setNodes((nds) =>
      nds.map((node) => {
        if (node.id === id) {
          // deep copy data just in case
          return { ...node, data: { ...node.data, label: newLabel } };
        }
        return node;
      })
    );
  }, []);

  const onLockToggle = useCallback((id: string) => {
      console.log('onLockToggle called for ID:', id); // DEBUG LOG
      setNodes((nds) => 
        nds.map((node) => {
            if (node.id === id) {
                const newState = !node.data.isLocked;
                console.log(`Toggling lock for ${id} to ${newState}`); // DEBUG LOG
                return { ...node, data: { ...node.data, isLocked: newState } };
            }
            return node;
        })
      );
  }, []);

  const onConnect = useCallback((params: any) => {
    setEdges((eds) => addEdge({ 
        ...params, 
        type: 'floating', 
        style: { stroke: '#64748b', strokeWidth: 1.5 } 
    }, eds));
  }, []);

  const addNode = (type: 'entity' | 'attribute' | 'relationship') => {
      const id = `${type}-${Date.now()}`;
      const newNode = {
          id,
          type,
          position: { 
              x: Math.random() * 400 + 100, 
              y: Math.random() * 400 + 100 
          },
          data: { 
              label: type === 'entity' ? 'New Entity' : type === 'attribute' ? 'New Attribute' : 'Relates',
              onLabelChange,
              onLockToggle,
              isLocked: true // Default Locked for new entities
          },
      };
      setNodes((nds) => nds.concat(newNode));
  };

  // Store offsets: { [attributeId]: { dx, dy } }
  const dragOffsetsRef = useRef<Record<string, { dx: number; dy: number }>>({});

  /* const { past, future, takeSnapshot, undo, redo } = useHistory(nodes, edges); */ // Removed old hook usage line if present, replaced by above import logic
  // WAIT, I need to place the hook call INSIDE the component.
  
  // Finding 'function Flow() {' ... 
  
  // Since I cannot do multi-point edit easily blindly, let me assume I replaced the top imports.
  // Now I need to inject the hook inside Flow(). 
  
  // I will use a separate

  // Wrap setNodes to take snapshot on changes? 
  // No, purely reactive is hard because of 'onNodesChange' freq.
  // We need to snapshot on "DragStart" or specific actions.
  
  const onNodeDragStart = useCallback((event: React.MouseEvent, node: Node) => {
      // Snapshot before drag
      takeSnapshot(nodes, edges);

      if (node.type !== 'entity' || !node.data.isLocked) return;
      
      // Calculate offsets for all connected attributes
      const offsets: Record<string, { dx: number; dy: number }> = {};
      
      const connectedEdges = edges.filter(e => e.source === node.id || e.target === node.id);
      connectedEdges.forEach(e => {
          const otherId = e.source === node.id ? e.target : e.source;
          const otherNode = nodes.find(n => n.id === otherId);
          if (otherNode && otherNode.type === 'attribute') {
              offsets[otherId] = {
                  dx: otherNode.position.x - node.position.x,
                  dy: otherNode.position.y - node.position.y
              };
          }
      });
      
      dragOffsetsRef.current = offsets;
  }, [edges, nodes, takeSnapshot]);

  const onNodesDelete = useCallback((deleted: Node[]) => {
      // Snapshot before delete
      takeSnapshot(nodes, edges);

      const deletedIds = new Set(deleted.map(n => n.id));
      const additionalDeletions = new Set<string>();

      // Cascading Delete: If Entity is deleted, finding attached Attributes
      deleted.forEach(node => {
          if (node.type === 'entity') {
               // Find connected attributes
               edges.forEach(e => {
                   if (e.source === node.id || e.target === node.id) {
                       const otherId = e.source === node.id ? e.target : e.source;
                       const otherNode = nodes.find(n => n.id === otherId);
                       if (otherNode && otherNode.type === 'attribute') {
                           additionalDeletions.add(otherId);
                       }
                   }
               });
          }
      });

      // Filter nodes
      setNodes((nds) => nds.filter(n => !deletedIds.has(n.id) && !additionalDeletions.has(n.id)));

      // Filter edges
      setEdges((eds) => eds.filter(e => {
           const sourceDeleted = deletedIds.has(e.source) || additionalDeletions.has(e.source);
           const targetDeleted = deletedIds.has(e.target) || additionalDeletions.has(e.target);
           return !sourceDeleted && !targetDeleted;
      }));
  }, [nodes, edges, takeSnapshot]);

  const handleFileUpload = async (file: File) => {
    if (!file) return;
    const text = await file.text();
    
    try {
        const { tables, relationships } = parseSql(text);
        
        const initialNodes: Node[] = [];
        const initialEdges: Edge[] = [];

        // 1. Create Entity Nodes (Tables)
        tables.forEach(table => {
            initialNodes.push({
                id: `entity-${table.name}`,
                type: 'entity',
                data: { label: table.name, onLabelChange, onLockToggle, isLocked: true }, // Default Locked
                position: { x: 0, y: 0 }
            });

        // Edges: Attribute -> Entity
            table.columns.forEach(col => {
                const attrId = `attr-${table.name}-${col.name}`;
                initialNodes.push({
                    id: attrId,
                    type: 'attribute',
                    data: { label: col.name, isPrimary: col.isPrimary, onLabelChange },
                    position: { x: 0, y: 0 }
                });
                
                initialEdges.push({
                    id: `e-${attrId}-entity`,
                    source: attrId,
                    target: `entity-${table.name}`,
                    type: 'floating',
                    style: { stroke: '#64748b', strokeWidth: 1.5 },
                });
            });
        });

        // 3. Create Relationship Nodes (Foreign Keys)
        relationships.forEach((rel, i) => {
            const relId = `rel-${i}`;
            const label = rel.fromColumn.replace(/_id$/, '') || 'related_to'; // Heuristic for label
            
            initialNodes.push({
                id: relId,
                type: 'relationship',
                data: { label: label, onLabelChange },
                position: { x: 0, y: 0 }
            });

            // Edges: Entity1 - Diamond - Entity2
            // From Child (Foreign Key Holder) -> Diamond
            initialEdges.push({
                id: `e-${rel.fromTable}-${relId}`,
                source: `entity-${rel.fromTable}`,
                target: relId,
                type: 'floating',
                style: { stroke: '#1e3a8a', strokeWidth: 2 },
            });

            // From Diamond -> Parent (Reference)
            initialEdges.push({
                id: `e-${relId}-${rel.toTable}`,
                source: relId,
                target: `entity-${rel.toTable}`,
                type: 'floating',
                style: { stroke: '#1e3a8a', strokeWidth: 2 },
            });
        });

        const { nodes: layoutedNodes, edges: layoutedEdges } = getLayoutedElements(
            initialNodes,
            initialEdges,
            'LR' // Left-Right often spreads "Chen" stars better than Top-Down
        );

        setNodes(layoutedNodes);
        setEdges(layoutedEdges);
        setHasLoaded(true);
        setTimeout(() => fitView(), 100);

    } catch (e) {
        console.error("Failed to parse SQL", e);
        alert("Failed to parse SQL file.");
    }
  };

  // Drag State Counter to handle child element enter/leave events cleanly
  const [dragCounter, setDragCounter] = useState(0);

  const onDragEnter = useCallback((event: React.DragEvent) => {
    event.preventDefault();
    setDragCounter((prev) => prev + 1);
    setIsDragOver(true);
  }, []);

  const onDragLeave = useCallback((event: React.DragEvent) => {
    event.preventDefault();
    setDragCounter((prev) => {
        const newCount = prev - 1;
        if (newCount === 0) {
            setIsDragOver(false);
        }
        return newCount;
    });
  }, []);

  const onDragOver = useCallback((event: React.DragEvent) => {
    event.preventDefault();
    event.stopPropagation(); // Critical to prevent browser open
  }, []);

  const onDrop = useCallback((event: React.DragEvent) => {
    event.preventDefault();
    event.stopPropagation();
    setIsDragOver(false);
    setDragCounter(0);
    
    if (event.dataTransfer.files && event.dataTransfer.files[0]) {
      handleFileUpload(event.dataTransfer.files[0]);
    }
  }, []);

  const handleFileSelect = (e: React.ChangeEvent<HTMLInputElement>) => {
      if (e.target.files && e.target.files[0]) {
          handleFileUpload(e.target.files[0]);
      }
  };

  const { getNodes } = useReactFlow();

  const handleDownload = async () => {
    // We use the viewport to ensure we capture the specific flow container
    const selector = '.react-flow__viewport';
    const element = document.querySelector(selector) as HTMLElement;
    if (!element) return;

    // 1. Calculate the bounding box of all nodes to ensure we capture everything
    // We can't just use element.offsetWidth because the graph might be larger than the view.
    // However, react-flow's viewport transformation handles the visual positioning.
    // A better approach for "full export" regardless of zoom is often to use the getNodesBounds logic
    // but simply leveraging the current logic with a transform reset is easier for 'what you see is what you get'
    // adjusted for full content.
    
    // Actually, users usually want the whole graph.
    // Let's use getRectOfNodes or similar. But since we don't have that imported, 
    // we can calculate min/max of nodes.
    const nodes = getNodes();
    if (nodes.length === 0) return;

    let minX = Infinity, minY = Infinity, maxX = -Infinity, maxY = -Infinity;
    nodes.forEach(node => {
        minX = Math.min(minX, node.position.x);
        minY = Math.min(minY, node.position.y);
        const width = node.width || 150; // Fallback or use measured
        const height = node.height || 50; 
        maxX = Math.max(maxX, node.position.x + width);
        maxY = Math.max(maxY, node.position.y + height);
    });

    // Add some padding
    const padding = 50;
    const width = maxX - minX + padding * 2;
    const height = maxY - minY + padding * 2;

    try {
        const dataUrl = await toPng(element, {
            backgroundColor: '#ffffff', // Force white background
            width: width,
            height: height,
            style: {
                width: width + 'px',
                height: height + 'px',
                transform: `translate(${-minX + padding}px, ${-minY + padding}px) scale(1)`,
            },
            pixelRatio: 3, // High quality
        });

        const link = document.createElement('a');
        link.download = 'erd-diagram.png';
        link.href = dataUrl;
        link.click();
    } catch (err) {
        console.error("Export failed", err);
    }
  };

  // Global Drop prevention
    useEffect(() => {
        const handleWindowDragOver = (e: any) => {
            e.preventDefault();
        };
        const handleWindowDrop = (e: any) => {
            e.preventDefault();
        };
        window.addEventListener('dragover', handleWindowDragOver);
        window.addEventListener('drop', handleWindowDrop);

        return () => {
            window.removeEventListener('dragover', handleWindowDragOver);
            window.removeEventListener('drop', handleWindowDrop);
        };
    }, []);

  return (
    <div 
        className="flex flex-col h-screen w-full bg-background text-foreground overflow-hidden"
        onDrop={onDrop}
        onDragOver={onDragOver}
        onDragEnter={onDragEnter}
        onDragLeave={onDragLeave}
    >
      <header className="flex items-center justify-between px-6 py-4 border-b border-border/40 bg-background/95 backdrop-blur z-50">
        <div className="flex items-center gap-2">
          <div className="p-2 rounded-lg bg-primary/10 text-primary">
            <Database className="w-6 h-6" />
          </div>
          <h1 className="text-xl font-bold tracking-tight">ERD Generator (Chen Notation)</h1>
        </div>
        <div className="flex items-center gap-4">
            {hasLoaded && (
                <>
                <button 
                    onClick={handleDownload}
                    className="flex items-center gap-2 px-3 py-1.5 text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 transition-colors rounded-md shadow-sm"
                >
                    <Download className="w-4 h-4" />
                    Export PNG
                </button>
                
                <div className="h-6 w-px bg-border/50 mx-1" />

                <button 
                    onClick={() => {
                        const data = JSON.stringify({ nodes, edges, version: '1.0.0' }, null, 2);
                        const blob = new Blob([data], { type: 'application/json' });
                        const url = URL.createObjectURL(blob);
                        const link = document.createElement('a');
                        link.href = url;
                        link.download = `erd-project-${Date.now()}.json`;
                        link.click();
                        URL.revokeObjectURL(url);
                    }}
                    className="flex items-center gap-2 px-3 py-1.5 text-sm font-medium text-foreground hover:bg-muted transition-colors rounded-md border border-border"
                >
                    <Upload className="w-4 h-4 rotate-180" /> {/* Reuse Upload icon rotated as Save/Export */}
                    Save Project
                </button>

                <div className="relative">
                    <button 
                        className="flex items-center gap-2 px-3 py-1.5 text-sm font-medium text-foreground hover:bg-muted transition-colors rounded-md border border-border"
                    >
                        <Upload className="w-4 h-4" />
                        Load Project
                    </button>
                    <input 
                        type="file" 
                        accept=".json"
                        className="absolute inset-0 opacity-0 cursor-pointer"
                        onChange={(e) => {
                            const file = e.target.files?.[0];
                            if (!file) return;
                            const reader = new FileReader();
                            reader.onload = (event) => {
                                try {
                                    const json = JSON.parse(event.target?.result as string);
                                    if (json.nodes && json.edges) {
                                        setNodes(json.nodes);
                                        setEdges(json.edges);
                                        setHasLoaded(true);
                                        setTimeout(() => fitView(), 100);
                                    } else {
                                        alert("Invalid project file");
                                    }
                                } catch (err) {
                                    alert("Failed to parse project file");
                                }
                            };
                            reader.readAsText(file);
                            // Reset input
                            e.target.value = '';
                        }}
                    />
                </div>

                <div className="h-6 w-px bg-border/50 mx-1" />

                <button 
                    onClick={() => setHasLoaded(false)}
                    className="flex items-center gap-2 px-3 py-1.5 text-sm font-medium text-red-500 hover:text-red-600 hover:bg-red-50 transition-colors rounded-md"
                >
                    <RefreshCcw className="w-4 h-4" />
                    Reset
                </button>
                </>
            )}
        </div>
      </header>

      <main className="flex-1 relative bg-slate-50/50 dark:bg-slate-950/50">
        {!hasLoaded ? (
            <div className={cn(
                "absolute inset-0 flex items-center justify-center p-8 transition-colors duration-200",
                isDragOver ? "bg-primary/5" : ""
            )}>
                <div className="max-w-md w-full text-center space-y-6 p-10 rounded-xl border-2 border-dashed border-muted-foreground/25 hover:border-primary/50 transition-colors bg-card/50 backdrop-blur-sm">
                     <div className="mx-auto w-20 h-20 rounded-full bg-secondary/50 flex items-center justify-center mb-4">
                        <Upload className="w-10 h-10 text-primary" />
                     </div>
                     <div className="space-y-2">
                        <h2 className="text-2xl font-bold">Upload SQL File</h2>
                        <p className="text-muted-foreground text-sm">
                            Drag and drop your <code className="bg-muted px-1 py-0.5 rounded text-foreground font-mono">.sql</code> file
                        </p>
                     </div>
                     <div className="relative">
                        <input 
                            type="file" 
                            accept=".sql,.txt" 
                            onChange={handleFileSelect}
                            className="absolute inset-0 w-full h-full opacity-0 cursor-pointer"
                        />
                        <button className="z-10 inline-flex h-10 items-center justify-center rounded-md bg-primary px-8 text-sm font-medium text-primary-foreground shadow transition-colors hover:bg-primary/90">
                            Select File
                        </button>
                     </div>
                </div>
            </div>
        ) : (
            <div className="w-full h-full">
                <Toolbar 
                    onAddEntity={() => addNode('entity')}
                    onAddAttribute={() => addNode('attribute')}
                    onAddRelationship={() => addNode('relationship')}
                    onColorChange={(color) => {
                        // Update Selected Nodes
                        setNodes((nds) => nds.map((node) => {
                            if (node.selected) {
                                return { ...node, data: { ...node.data, color } };
                            }
                            return node;
                        }));

                        // Update Selected Edges
                        setEdges((eds) => eds.map((edge) => {
                            if (edge.selected) {
                                return { 
                                    ...edge, 
                                    style: { ...edge.style, stroke: color, strokeWidth: edge.style?.strokeWidth || 1.5 },
                                    markerEnd: { type: MarkerType.ArrowClosed, color: color } 
                                };
                            }
                            return edge;
                        }));
                    }}
                    onBulkColorChange={(type, color) => {
                        setNodes((nds) => nds.map((node) => {
                            if (node.type === type) {
                                return { ...node, data: { ...node.data, color } };
                            }
                            return node;
                        }));
                    }}
                />
                <ReactFlow
                    nodes={nodes}
                    edges={edges}
                    onNodesChange={onNodesChange}
                    onEdgesChange={onEdgesChange}
                    onConnect={onConnect}
                    onNodesDelete={onNodesDelete}
                    onNodeDragStart={onNodeDragStart}
                    nodeTypes={nodeTypes}
                    edgeTypes={edgeTypes}
                    connectionMode={ConnectionMode.Loose}
                    fitView
                    className="bg-slate-50 dark:bg-slate-950"
                >
                    <Background color="#94a3b8" gap={20} size={1} className="opacity-20" />
                    <Controls className="!bg-card !border-border !shadow-md [&>button]:!border-border [&>button]:!fill-foreground [&>button:hover]:!bg-muted" />
                    <Panel position="bottom-center" className="bg-card/80 backdrop-blur p-2 rounded-full border border-border text-xs text-muted-foreground shadow-sm">
                        Double-click nodes to edit labels
                    </Panel>
                </ReactFlow>
            </div>
        )}
        {isDragOver && !hasLoaded && (
            <div className="absolute inset-0 bg-primary/20 backdrop-blur-sm z-50 flex items-center justify-center pointer-events-none">
                <p className="text-2xl font-bold text-primary">Drop SQL file here</p>
            </div>
        )}
      </main>
    </div>
  );
}

export default function App() {
  return (
    <ReactFlowProvider>
      <Flow />
    </ReactFlowProvider>
  );
}
