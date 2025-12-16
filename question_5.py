# Returns True if the array contains duplicates, else False.

from typing import List

def contains_duplicates(nums: List[int]) -> bool:
    return len(nums) != len(set(nums)) # O(n) time complexity

if __name__ == "__main__":
    sample_list = [1, 2, 3, 4, 5, 1]
    print(contains_duplicates(sample_list))  # Output: True