from data import TASKS, MIN_PRIORITY
from processor import build_report

if __name__ == "__main__":
    print(build_report(TASKS, MIN_PRIORITY))
