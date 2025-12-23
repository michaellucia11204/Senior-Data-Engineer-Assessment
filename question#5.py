def check_duplicates(nums):
    return len(nums) != len(set(nums))

print(check_duplicates([1,1,2,3]))