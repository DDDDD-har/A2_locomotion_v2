from dataclasses import dataclass
from math import isfinite

@dataclass(frozen=True)
class PositionAction:
    """Research clip(raw) -> scale -> offset. NOT the factory execution chain."""
    scale: tuple[float, ...]
    offset: tuple[float, ...]
    low: tuple[float, ...]
    high: tuple[float, ...]

    def __post_init__(self):
        n=len(self.scale)
        if n == 0 or any(len(v)!=n for v in (self.offset,self.low,self.high)):
            raise ValueError('Action configuration shape mismatch')
        if not all(isfinite(x) for v in (self.scale,self.offset,self.low,self.high) for x in v):
            raise ValueError('Nonfinite action configuration')
        if any(l>h for l,h in zip(self.low,self.high)):
            raise ValueError('Invalid clipping interval')

    def apply(self, raw):
        raw=tuple(float(x) for x in raw)
        if len(raw)!=len(self.scale) or not all(isfinite(x) for x in raw):
            raise ValueError('Invalid action')
        clipped=tuple(min(h,max(l,x)) for x,l,h in zip(raw,self.low,self.high))
        target=tuple(s*x+q for s,x,q in zip(self.scale,clipped,self.offset))
        if not all(isfinite(x) for x in target): raise ValueError('Target overflow')
        return {'raw':raw,'clipped':clipped,'target':target,'saturated':tuple(a!=b for a,b in zip(raw,clipped))}
