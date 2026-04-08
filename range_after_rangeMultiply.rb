# You are given an integer array nums of length n and a 2D integer array queries of size q, where queries[i] = [li, ri, ki, vi].

# For each query, you must apply the following operations in order:

# Set idx = li.
# While idx <= ri:
# Update: nums[idx] = (nums[idx] * vi) % (109 + 7)
# Set idx += ki.
# Return the bitwise XOR of all elements in nums after processing all queries.

def xor_after_queries(nums, queries)
    idx = 0
    for i in 0..queries.length-1
        idx = queries[i][0]
        while idx <= queries[i][1]
            nums[idx] = (nums[idx] * queries[i][3]) % (10**9 + 7)
            idx += queries[i][2]
        end
    end
    puts nums
    print("ANS: ")
    return nums.reduce(:^)
end

puts (xor_after_queries([1,2,3,4,5], [[0,4,1,2],[0,3,2,2],[0,1,1,2]]));