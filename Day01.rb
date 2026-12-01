#part 1
puts File.read('Day01.txt').split.map(&:to_i).tally.sort_by{|k,v| -v}.first(3).map{|a,b|a}.reduce :*
#part2
puts File.read('Day01.txt').split.map(&:to_i).tally.sort_by{|k,v| v}.first(3).map{|a,b|a}.reduce :*
