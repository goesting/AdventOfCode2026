#   PART 1
puts File.readlines("Day04.txt", chomp: true).sum{|b| (1..b.size).find{|n|(b.chars+[??]*(n-b.size%n)).each_slice(n).to_a.transpose.all?{|c| c.reject{_1==??}.uniq.size<2}}}
#   PART 2
puts [File.readlines("Day04.txt", chomp: true).join].sum{|b| (1..b.size).find{|n|(b.chars+[??]*(n-b.size%n)).each_slice(n).to_a.transpose.all?{|c| c.reject{_1==??}.uniq.size<2}}}
