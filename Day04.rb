#Part 1
#-Get input in array of lines
#-Get sum of all results for each line
#-Each line find first result from (1 and line size) that leads to:
#-Splitting the array in slices of that length (and padding with extra ? )
#-Transpose the split to gather first chars of each slice, second chars of each slice, etc...
#-Each transposed split must lead to maximum 1 unique character after deleting the '?' (or 0 if only '?' were present

puts File.readlines("Day04.txt", chomp: true).sum{|b| (1..b.size).find{|n|(b.chars+[??]*(-b.size%n)).each_slice(n).to_a.transpose.all?{|c| c.reject{_1==??}.uniq.size<2}}}

#join entire input together after splitting on \n. Then do the same
puts [File.readlines("Day04.txt", chomp: true).join].sum{|b| (1..b.size).find{|n|(b.chars+[??]*(-b.size%n)).each_slice(n).to_a.transpose.all?{|c| c.reject{_1==??}.uniq.size<2}}}
