#===========INPUT==============
connections = {}
File.read("Day06.txt").split("\n").each{|line| 
  from,to = line.split('-')
  from = from.to_i
  to = to.split(',').map(&:to_i)
  
  connections[from] = [] unless connections.key? from
  to.each{|n| connections[from] << n}

  to.each{|n|
    connections[n] = [] unless connections.key? n
    connections[n] << from  
  }
}
square_size = (connections.size**0.5).to_i


#====================PART !====================
#Any center will have 4 edges. So delete any that do not (the entire edge)
edge, inner = connections.partition{|k,v| v.size < 4}.map &:to_h

#Now repeat check all remaining nodes, and delete any where 1 (or more) of their connections no longer exist
#should delete outer ring each time, untill there is only 1 left
edge, inner = inner.partition{|k,v| v.any?{|x| !inner.key?(x)}}.map &:to_h until inner.size <2

#Remaining node is center
puts inner.inspect



#====================PART 2====================
TARGET_1 = [47,30] #From problem input
TARGET_2 = [29,59]
TARGET_3 = [56,35]
coords = {}

#--Create the full square in a random orientation--
  square = Array.new(square_size){Array.new(square_size)}

  #Find 1 corner and set to 0,0
  square[0][0] = connections.select{|k,v| v.size == 2}.first.first
  connections.delete(square[0][0])

  #Work right and up, and place node that matches the previous nodes left and down from it.
  0.upto(square_size-1){|row|
    0.upto(square_size-1){|col|
      next if row == 0 and col == 0

      left = square[col-1][row] unless col == 0
      down = square[col][row-1] unless row == 0

      square[col][row] = connections.select{|k,v| (col==0 && v.size <4 || v.include?(left)) && (row==0 && v.size < 4|| v.include?(down))}.first.first
      connections.delete(square[col][row])
      
      #Save coords of 1, 2, 3, and 2026 in the square
      coords[square[col][row]] = [col, row] if [1, 2, 3, 2026].include?(square[col][row])
    }
  }
#--Square created--


x_2026,y_2026 = coords[2026]
# 8 possible orientations: 4 rotations, plus after flipping it again 4 rotations
#Apply each orientation to point 1, and check how much we need to shimmy over. If its the same shimmy for 2 and 3, we win
[
  ->(x,y){ [ x,  y] }, # 0
  ->(x,y){ [ y, -x] }, # 90
  ->(x,y){ [-x, -y] }, # 180
  ->(x,y){ [-y,  x] }, # 270
  ->(x,y){ [-x,  y] }, # flipped x
  ->(x,y){ [ y,  x] }, # flipped x + 90
  ->(x,y){ [ x, -y] }, # flipped x +180
  ->(x,y){ [-y, -x] }  # flipped x + 270
].each{|orient|
  rotato = [coords[1], coords[2],coords[3]].map{|x,y| orient[x,y]}
  dx= TARGET_1[0] - rotato[0][0]
  dy=TARGET_1[1] - rotato[0][1]
  
  #Needs sort for equality. Output result
  if [TARGET_1, TARGET_2,TARGET_3].sort == rotato.map{|x,y| [x+dx,y+dy]}.sort
    puts [orient[x_2026,y_2026]].map{|x,y| [x+dx,y+dy]}.inspect
  end
}
