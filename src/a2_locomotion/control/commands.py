from dataclasses import dataclass
from math import isfinite

@dataclass(frozen=True)
class CommandSchedule:
    """Pure tick-indexed research command schedule; no filtering or factory phase."""
    segments: tuple[tuple[int, tuple[float, float, float]], ...]

    def __post_init__(self):
        if not self.segments or any(type(n) is not int or n<=0 or len(v)!=3 or not all(isfinite(x) for x in v) for n,v in self.segments):
            raise ValueError('Invalid schedule')

    def at(self, tick):
        if type(tick) is not int or tick<0: raise ValueError('Invalid tick')
        for duration,command in self.segments:
            if tick<duration: return command
            tick-=duration
        raise IndexError('Schedule exhausted; no silent looping')
