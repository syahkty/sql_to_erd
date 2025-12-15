// Helper to get Center-to-Center points
export function getEdgeParams(source: Node, target: Node) {
  // @ts-ignore
  const { width: sw, height: sh, position: sp } = source;
  // @ts-ignore
  const { width: tw, height: th, position: tp } = target;

  const sourceWidth = sw ?? 150;
  const sourceHeight = sh ?? 50;
  const targetWidth = tw ?? 150;
  const targetHeight = th ?? 50;

  const sx = sp.x + sourceWidth / 2;
  const sy = sp.y + sourceHeight / 2;
  const tx = tp.x + targetWidth / 2;
  const ty = tp.y + targetHeight / 2;

  return {
    sx,
    sy,
    tx,
    ty,
  };
}
