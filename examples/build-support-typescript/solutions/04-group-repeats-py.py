import re


def signature(message: str) -> str:
    return re.sub(r"\d+", "#", message.lower()).strip()


def group_repeats(events: list[dict]) -> list[dict]:
    by_sig = {}
    for event in events:
        sig = signature(event["message"])
        entry = by_sig.setdefault(sig, {"count": 0, "customers": set()})
        entry["count"] += 1
        entry["customers"].add(event["customer_id"])
    groups = [
        {"signature": sig, "count": e["count"], "customers": len(e["customers"])}
        for sig, e in by_sig.items()
    ]
    return sorted(groups, key=lambda g: (-g["count"], g["signature"]))
