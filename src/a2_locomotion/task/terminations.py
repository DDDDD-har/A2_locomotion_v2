from math import isfinite

def termination(*, height, tilt, elapsed, minimum_height, maximum_tilt, horizon):
    """Research thresholds must be supplied; timeout is separate from failure."""
    if not all(isfinite(x) for x in (height,tilt,elapsed,minimum_height,maximum_tilt,horizon)):
        return {'terminated':True,'truncated':False,'reason':'nonfinite'}
    if minimum_height<=0 or maximum_tilt<=0 or horizon<=0 or elapsed<0: raise ValueError('Invalid thresholds/time')
    failed=height<minimum_height or abs(tilt)>maximum_tilt
    return {'terminated':failed,'truncated':elapsed>=horizon and not failed,'reason':'fall' if failed else ('timeout' if elapsed>=horizon else None)}
