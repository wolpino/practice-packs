# 01 · Provider summary  ·  warm-up  ·  ~15 min

## START HERE

The operations dashboard shows a count of providers by status and by specialty. **The numbers are wrong.** Five providers go in, but the status counts don't add up to five, and the specialty list is broken.

Run `./run.sh 1` to see expected vs actual output.

---

## Background

The provider network platform tracks healthcare providers through credentialing, licensing, payer enrollment and ongoing monitoring. Operations teams use the summary report to plan onboarding work, spot gaps in specialty coverage, and report on the network to health-system leadership.

Each provider record holds demographics, practice locations, taxonomy codes and a current status. Status moves through `pending` (intake), `active` (credentialed and enrolled) and `inactive` (terminated or lapsed).

Records are loaded from a staging sync that pulls from three upstream systems. The credentialing service sets status when committee approval completes. The payer enrollment API may set providers back to pending during re-enrollment. The monitoring worker flags inactive providers with expired licenses.

The report runs nightly at 02:00 UTC and feeds the weekly network health email. If counts look wrong, check that the staging sync finished before rerunning by hand. Pipeline issues go to the provider-data on-call channel.

Specialty labels follow the national taxonomy code set. Some older records still use free-text labels until the migration finishes next quarter.
