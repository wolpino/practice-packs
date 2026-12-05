# Hints · 01 (open one at a time)

1. Status counts add up to 3, not 5. Which two providers aren't counted? Look at their raw `status` values in `data.py`.
2. Every specialty comes out as `None`. What key does the code read, and what key does the data use?
3. The status fix belongs where the value is read, so every caller gets the cleaned value.
