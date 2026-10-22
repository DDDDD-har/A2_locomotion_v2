"""Inspect composed USD offline. Requires pxr; never launches a simulator."""
import argparse,json,hashlib
from pathlib import Path
from pxr import Usd,UsdGeom,UsdPhysics
p=argparse.ArgumentParser();p.add_argument('asset');p.add_argument('--output',required=True);a=p.parse_args()
s=Usd.Stage.Open(a.asset)
if s is None: raise RuntimeError('USD stage did not open')
rows=[]
for prim in s.Traverse():
    attrs={x.GetName():str(x.Get()) for x in prim.GetAttributes() if x.GetName().startswith(('physics:','physx','drive:'))}
    if attrs:
        rows.append({'path':str(prim.GetPath()),'type':prim.GetTypeName(),'attributes':attrs,'relationships':{r.GetName():[str(x) for x in r.GetTargets()] for r in prim.GetRelationships()}})
layers=[]
for l in s.GetUsedLayers():
    q=Path(l.realPath)
    if q.is_file(): layers.append({'path':str(q),'sha256':hashlib.sha256(q.read_bytes()).hexdigest()})
Path(a.output).write_text(json.dumps({'asset':a.asset,'meters_per_unit':UsdGeom.GetStageMetersPerUnit(s),'up_axis':str(UsdGeom.GetStageUpAxis(s)),'layers':layers,'prims':rows,'scope':'Composed authored properties, not PhysX runtime validation'},indent=2))
