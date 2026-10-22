from dataclasses import dataclass

@dataclass(frozen=True)
class JointMap:
    source: tuple[str, ...]
    target: tuple[str, ...]

    def __post_init__(self):
        if not self.source or len(set(self.source)) != len(self.source) or len(set(self.target)) != len(self.target):
            raise ValueError('Joint names must be nonempty and unique')
        if set(self.source) != set(self.target):
            raise ValueError('Joint sets differ; implicit dropping or zero filling is forbidden')

    def apply(self, values):
        if len(values) != len(self.source):
            raise ValueError('Joint vector length mismatch')
        return tuple(values[self.source.index(n)] for n in self.target)
