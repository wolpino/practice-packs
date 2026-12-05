from data import LICENSES, REFERENCE_DATE, WINDOW_DAYS
from processor import build_report

if __name__ == "__main__":
    print(build_report(LICENSES, REFERENCE_DATE, WINDOW_DAYS))
