def is_expiring(license_record, reference, window_days):
    days_until = (license_record["expires"] - reference).days
    return 0 <= days_until <= window_days


def expiring_soon(licenses, reference, window_days):
    matches = [lic for lic in licenses if is_expiring(lic, reference, window_days)]
    return sorted(matches, key=lambda lic: lic["expires"])


def format_days(n):
    return "1 day" if n == 1 else f"{n} days"


def build_report(licenses, reference, window_days):
    title = f"Licenses expiring within {window_days} days of {reference.isoformat()}"
    lines = [title, "=" * len(title)]
    rows = expiring_soon(licenses, reference, window_days)
    for lic in rows:
        days = (lic["expires"] - reference).days
        lines.append(f"{lic['expires'].isoformat()}  {lic['state']}  {lic['provider']:<16} {format_days(days)}")
    lines.append("")
    lines.append(f"Total: {len(rows)}")
    return "\n".join(lines)
