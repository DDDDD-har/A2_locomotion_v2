from dataclasses import dataclass
from math import isfinite

@dataclass(frozen=True)
class Field:
    name: str
    width: int
    unit: str
    frame: str
    scale: float

class ObservationSchema:
    """Explicit named fields. Unknown factory schemas cannot be constructed implicitly."""
    def __init__(self, fields):
        self.fields=tuple(fields)
        if not fields or len({f.name for f in fields})!=len(fields): raise ValueError('Invalid fields')
        if any(f.width<1 or not f.unit or not f.frame or not isfinite(f.scale) for f in fields): raise ValueError('Missing semantics')

    def assemble(self, values):
        if set(values)!={f.name for f in self.fields}: raise ValueError('Missing or extra fields')
        result=[]
        for f in self.fields:
            v=tuple(values[f.name])
            if len(v)!=f.width: raise ValueError('Field shape mismatch')
            result.extend(x*f.scale for x in v)
        if not all(isfinite(x) for x in result): raise ValueError('Nonfinite observation')
        return tuple(result)
