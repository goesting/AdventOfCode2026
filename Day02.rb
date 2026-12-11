puts File.read("Day02.txt")
         .chars
         .map{|c| %w(r o y g b v).index(c)}
         .reduce(0){|acc,n|acc + (n-1 - acc%6)%6+1}

puts File.read("Day02.txt")
         .chars
         .tally
         .map{|k,v| [%w(x o y g b v r).index(k),v]}
         .sort
         .reverse
         .reduce([6,0]){|acc,n|[n[0],acc[1]+ (n[1]-1)*6 + (n[0]-acc[0]-1)%6+1]}[1]
