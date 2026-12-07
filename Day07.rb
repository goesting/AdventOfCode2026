#PArt 1 only for now

def offset(coord1, offs) = coord1.zip(offs).map(&:sum)
def halfway(coord1, coord2) = coord1.zip(coord2).map(&:sum).map{_1/2}


coords = {}
instruc = File.read("Day07.txt").split("\n").map{|line|
  line=line.split
  if line[3]== "from" #relative distance
    [1,line[0].to_sym,line[4].to_sym, line[2].split(',').map(&:to_i)] #[ID, FROM, TO, [DISTANCE]]
  elsif line[2] == "between" #midway
    [2,line[0].to_sym, line[3].to_sym, line[5].to_sym]
  elsif line[2] == "at"
    [0,line[0].to_sym,line[3].split(',').map(&:to_i)]
  else
    warn "INVALID INPUT #{line}"
    [-1]
  end
}
instruc.select{|arf| arf[0] == 0}.each{|_,loc,xy| coords[loc] = xy}
instruc.reject!{|arf| arf[0] == 0}

puts coords.inspect
puts instruc.inspect

until coords.key?(:SHOVEL)
instruc.each{|line|
  if line[0] == 1 #distance from another point
    if coords.key?(line[2])
      coords[line[1]] = offset(coords[line[2]],line[3])
      instruc.delete(line)
    end

  elsif line[0] == 2 #in between
    if coords.key?(line[2]) && coords.key?(line[3])
      coords[line[1]] = halfway(coords[line[2]], coords[line[3]])
      instruc.delete(line)
    end
  else
    warn "INVALID LINE OPERATION IDENTIFIER FOUND"
    throw :up
  end
}
end
puts "SHOVEL is at #{coords[:SHOVEL]}"
#puts "X is at #{coords[:X]}"
