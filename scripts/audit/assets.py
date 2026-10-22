"""Offline, lossless URDF field inventory and comparison; no simulator or hardware."""
import argparse, hashlib, json
from pathlib import Path
import xml.etree.ElementTree as ET

def tree(e):
    return {'tag':e.tag,'attributes':dict(sorted(e.attrib.items())), 'children':[tree(c) for c in e]}

def inventory(path):
    p=Path(path); root=ET.fromstring(p.read_text(encoding="utf-8"))
    joints={e.attrib['name']:tree(e) for e in root.findall('joint')}
    links={e.attrib['name']:{k:[tree(x) for x in e.findall(k)] for k in ['inertial','collision','visual']} for e in root.findall('link')}
    mass=sum(float(x.attrib['value']) for x in root.findall('link/inertial/mass'))
    return {'path':str(p.resolve()),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'mass_sum_kg':mass,'joints':joints,'links':links}

def compare(a,b):
    out={}
    for group in ['joints','links']:
        aa,bb=a[group],b[group]
        out[group]={'only_a':sorted(aa.keys()-bb.keys()),'only_b':sorted(bb.keys()-aa.keys()),'changed':{n:{'a':aa[n],'b':bb[n]} for n in sorted(aa.keys()&bb.keys()) if aa[n]!=bb[n]}}
    return out

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('paths',nargs='+');p.add_argument('--output',required=True);a=p.parse_args()
    items=[inventory(x) for x in a.paths]
    Path(a.output).write_text(json.dumps({'assets':items,'comparisons':[{'a':items[0]['path'],'b':b['path'],**compare(items[0],b)} for b in items[1:]],'scope':'XML authored fields; mesh geometry and runtime overrides not verified'},indent=2))
