# 02 · License expiry  ·  standard  ·  ~15 min

## START HERE

The compliance team runs this every morning to see which licenses expire **in the next 30 days, counting today and day 30**. Already-expired licenses belong in a different report. **Today the list is missing some licenses, shows one it shouldn't, and is in a strange order.** It should be soonest first.

Run `./run.sh 2` to see expected vs actual output.

---

## Background

Every provider must hold an active license in each state where they see patients. A lapsed license means the provider has to stop seeing patients in that state until it's renewed, and claims filed during the gap can be denied.

The license monitor pulls primary-source data from state boards on a rolling schedule. Some boards publish daily, some weekly, and a few only on request. The monitor normalizes expiry dates to the provider's home time zone before storing them.

Compliance analysts work the list from the top. Each row becomes a renewal task assigned to the provider's credentialing specialist, with reminders at 30, 14 and 3 days out.

Expired licenses are handled by the separate lapse report, which also opens an incident and notifies the provider's practice manager. Showing them here creates duplicate tasks.

The 30-day window comes from the shortest renewal lead time across states. Some states let analysts configure a longer window; that's out of scope for this script.
