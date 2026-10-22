from math import isfinite

class History:
    """One history per environment. Explicit initialization and layout, no defaults.

    reset(frame) establishes control tick 0. advance(1, frame) commits tick 1.
    read() returns immutable data and never advances or initializes history.
    """
    def __init__(self, width, frames, *, initialization, order):
        if width < 1 or frames < 1 or initialization not in ('repeat', 'zero_prefix') or order not in ('oldest_first', 'newest_first'):
            raise ValueError('Explicit valid history specification required')
        self.width, self.frames = width, frames
        self.initialization, self.order = initialization, order
        self._data = None
        self.tick = None

    def _frame(self, frame):
        frame = tuple(float(x) for x in frame)
        if len(frame) != self.width or not all(isfinite(x) for x in frame):
            raise ValueError('Invalid observation')
        return frame

    def reset(self, frame):
        frame = self._frame(frame)
        prefix = frame if self.initialization == 'repeat' else (0.,) * self.width
        self._data = (prefix,) * (self.frames - 1) + (frame,)
        self.tick = 0

    def advance(self, tick, frame):
        if self.tick is None or tick != self.tick + 1:
            raise ValueError('History must advance exactly once per consecutive tick')
        frame = self._frame(frame)
        self._data = self._data[1:] + (frame,)
        self.tick = tick

    def read(self):
        if self._data is None:
            raise RuntimeError('Reset required')
        frames = self._data if self.order == 'oldest_first' else self._data[::-1]
        return tuple(x for f in frames for x in f)
