# Brackenford Shoreline Integration

The scene assembler now composes the shoreline blockout after the river and harbor:
1. Terrain
2. Streets
3. River water and bed
4. Harbor piers
5. North quay wall and bank transition ribbons

Three additional material slots are exposed for the quay wall, gravel shelf and upper-bank transition. The generated group is cleared and rebuilt on each assembly pass.

This integration remains a geometry foundation only. Final materials, sculpted terrain conformity, shoreline dressing and runtime verification are outstanding.