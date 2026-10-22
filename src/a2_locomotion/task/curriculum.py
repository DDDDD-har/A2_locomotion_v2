def eligible(report, required_scenarios):
    """No reward-based automatic promotion; require complete fixed scenario results."""
    return bool(required_scenarios) and all(report.get(s) is True for s in required_scenarios)
