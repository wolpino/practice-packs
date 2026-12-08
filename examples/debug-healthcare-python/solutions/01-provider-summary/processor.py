def count_by_status(providers):
    counts = {"active": 0, "pending": 0, "inactive": 0}
    for provider in providers:
        status = provider["status"].strip().lower()
        if status in counts:
            counts[status] += 1
    return counts


def count_by_specialty(providers):
    tallies = {}
    for provider in providers:
        specialty = provider.get("specialty")
        if specialty not in tallies:
            tallies[specialty] = 0
        tallies[specialty] += 1
    return tallies


def build_report(providers):
    status_counts = count_by_status(providers)
    specialty_counts = count_by_specialty(providers)
    lines = [
        "Provider Summary Report",
        "=======================",
        f"Total providers: {len(providers)}",
        f"Active: {status_counts['active']}",
        f"Pending: {status_counts['pending']}",
        f"Inactive: {status_counts['inactive']}",
        "",
        "By specialty:",
    ]
    for specialty in sorted(specialty_counts, key=str):
        lines.append(f"  {specialty}: {specialty_counts[specialty]}")
    return "\n".join(lines)
