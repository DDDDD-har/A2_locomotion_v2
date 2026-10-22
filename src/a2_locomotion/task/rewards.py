from math import exp, isfinite

def velocity_tracking_rate(actual, command, sigma):
    """Dimensionless exp(-sum(error²)/sigma²), sigma in velocity units; no state update."""
    if sigma<=0 or not isfinite(sigma) or len(actual)!=len(command) or not actual:
        raise ValueError('Invalid tracking inputs')
    if not all(isfinite(x) for x in (*actual,*command)): raise ValueError('Nonfinite state')
    return exp(-sum((a-c)**2 for a,c in zip(actual,command))/sigma**2)

def integrate_rate(rate, dt):
    if not isfinite(rate) or not isfinite(dt) or dt<=0: raise ValueError('Invalid rate/dt')
    return rate*dt
