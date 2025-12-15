import { useState, useCallback } from 'react';
import { Node, Edge } from 'reactflow';

interface HistoryState {
    nodes: Node[];
    edges: Edge[];
}

export function useHistoryWithCallback(initialNodes: Node[], initialEdges: Edge[]) {
    const [past, setPast] = useState<HistoryState[]>([]);
    const [future, setFuture] = useState<HistoryState[]>([]);

    const takeSnapshot = useCallback((nodes: Node[], edges: Edge[]) => {
        setPast(prev => [...prev.slice(-49), { nodes, edges }]);
        setFuture([]);
    }, []);

    const undo = useCallback((currentNodes: Node[], currentEdges: Edge[], callback: (n: Node[], e: Edge[]) => void) => {
        setPast(oldPast => {
            if (oldPast.length === 0) return oldPast;
            const previous = oldPast[oldPast.length - 1];
            const newPast = oldPast.slice(0, -1);
            
            setFuture(oldFuture => [{ nodes: currentNodes, edges: currentEdges }, ...oldFuture]);
            callback(previous.nodes, previous.edges);
            
            return newPast;
        });
    }, []);

    const redo = useCallback((currentNodes: Node[], currentEdges: Edge[], callback: (n: Node[], e: Edge[]) => void) => {
        setFuture(oldFuture => {
            if (oldFuture.length === 0) return oldFuture;
            const next = oldFuture[0];
            const newFuture = oldFuture.slice(1);
            
            setPast(oldPast => [...oldPast, { nodes: currentNodes, edges: currentEdges }]);
            callback(next.nodes, next.edges);
            
            return newFuture;
        });
    }, []);

    return { takeSnapshot, undo, redo, canUndo: past.length > 0, canRedo: future.length > 0 };
}
