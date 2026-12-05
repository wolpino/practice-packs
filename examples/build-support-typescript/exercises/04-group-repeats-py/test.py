import sys, pathlib; sys.path.insert(0, str(pathlib.Path(__file__).parents[2] / "lib"))
from check import check, done, load
sol = load(__file__)

print("04 · Group repeat errors")
check("example from the prompt: digits become #", lambda: sol.group_repeats([
    {"message": "Order 4812 failed to sync for customer 77", "customer_id": "c1"},
]), [{"signature": "order # failed to sync for customer #", "count": 1, "customers": 1}])
check("same problem, different ids → one group", lambda: sol.group_repeats([
    {"message": "Order 1 failed to sync", "customer_id": "c1"},
    {"message": "order 22 failed to sync ", "customer_id": "c2"},
    {"message": "Order 333 failed to sync", "customer_id": "c1"},
]), [{"signature": "order # failed to sync", "count": 3, "customers": 2}])
check("sorted by count, then A→Z", lambda: sol.group_repeats([
    {"message": "Timeout 5", "customer_id": "a"},
    {"message": "Bad token", "customer_id": "a"},
    {"message": "Timeout 6", "customer_id": "b"},
    {"message": "Auth failed", "customer_id": "c"},
]), [
    {"signature": "timeout #", "count": 2, "customers": 2},
    {"signature": "auth failed", "count": 1, "customers": 1},
    {"signature": "bad token", "count": 1, "customers": 1},
])
check("empty", lambda: sol.group_repeats([]), [])
done()
