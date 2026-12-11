puts [-1,1].map{|x| File.read('Day01.txt')
                        .split
                        .map(&:to_i)
                        .tally
                        .sort_by{|k,v| x*v}
                        .first(3)
                        .map{|a,b|a}.reduce :*}
