# Brackenford Harbor Dressing Plan

## Art direction
Brackenford is a working medieval river port, not a modern marina and not a theme-park harbor. The quay should tell its story through purposeful clutter: cargo handling, ropework, fish preparation, boat maintenance, net drying, lanterns and weathered fittings. Props must leave readable paths and preserve boat access.

## Layout
The companion data file `data/settlements/brackenford_harbor_dressing.json` defines five prop zones:
- River Quay cargo apron
- Main loading pier
- Fishers' pier
- Ferry landing
- South natural bank

The data uses local X/Z coordinates and references pier proposals by stable IDs where possible. Static positions are provisional until final terrain and pier geometry are reconciled.

## Candidate resources and honest quality gate
- ambientCG Bricks 096 is a photogrammetry PBR surface with CC0 licensing. Its 1K JPG package is 4 MB and 2K is 14 MB; begin with 1K/2K rather than shipping huge maps.
- Mint's realistic harbor collection lists 71 CC0 models in the 10,728–19,996 triangle range. It includes a wooden rowboat and wooden dock pier. These are candidates, not blanket approvals; each individual preview must be checked for historical fit.
- Grab3D's modular fishing pier has 12,476 triangles and 2K PBR maps, but the publisher classifies it as stylized/cozy. It is not approved as final hero art.
- Grab3D's dock bollard and net-float bundle are also stylized candidates. They may be considered only for secondary props after visual review.

## Mobile resource policy
Keep source textures at 1K or 2K for close props where detail matters. Generate smaller mip/LOD variants for distant props. Avoid 4K/8K source maps in the default Android package unless a measured benefit justifies their memory cost. Repeated small props should use instancing where possible.

## Current status
This is a placement and asset-selection plan. No listed asset has been downloaded, imported, or approved as final art. No new prop meshes are being represented as already present in the game. Final placement depends on terrain and pier reconciliation.
