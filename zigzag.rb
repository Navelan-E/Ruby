# The string "PAYPALISHIRING" is written in a zigzag pattern on a given number of rows like this: (you may want to display this pattern in a fixed font for better legibility)

# P   A   H   N
# A P L S I I G
# Y   I   R
# And then read line by line: "PAHNAPLSIIGYIR"

# Write the code that will take a string and make this conversion given a number of rows:

# string convert(string s, int numRows);

def convert(s, num_rows)
    step = +1
    inx = 0
    ans = []
    for i in 0...s.length
        ans[inx]? ans[inx] : ans[inx] = ''
        ans[inx] += s[i]
        if inx == num_rows-1
            step = -1
        end
        if inx == 0
            step = +1
        end
        inx += step
    end
    puts ans
    return ans.join
end

puts (convert("PAYPALISHIRING", 3));