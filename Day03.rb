#  Day 3
#  Process input into Set containing [x,y] coords
corners = Set.new
x=y=0
File.read("Day03.txt").chars.each{|c|
  if c=='#'
    corners << [x,y]
  elsif c=="\n"
    x=-1
    y+=1
  elsif c=='.'
    #do nothing
  else
    throw "Invalid char #{c} in input"
  end
  x+=1
}


#  Part 1
squares_found = 0
#  For each point, check if any other points lie on the diagonal through it (required to make grid aligned square)
corners.to_a.combination(2).each{|pa, pb|
  xa,ya = pa
  xb,yb = pb
  #puts "LOG: Checking #{pa.inspect} #{pb.inspect}"
  next if (xa-xb).abs != (ya-yb).abs # makes a rectangle, not square so go next pair

  # Opposite corners of a possible square found
  # Check if the other 2 corners are a subset of the original Corners-set
  pc = [xa,yb]
  pd = [xb,ya]
  #puts "LOG: Checking #{pa.inspect} #{pb.inspect} #{pc.inspect} #{pd.inspect}"
  if Set[pc,pd].subset?(corners)
    squares_found+=1 #hip hip hooray
  end
}
puts squares_found / 2 #Divide by two since we are detecting each square twice [pa,pb],  [pb,pa]


#  Part 2
squares_found2 = 0
# Similar. but we dont throw out the non diagonal combinations of 2 points.
# Harder to calculate opposite corners, but doable
corners.to_a.combination(2).each{ |pa, pb|
  xa,ya = pa
  xb,yb = pb
  
  #===Calculate opposite 2 points with vector calculus===
  # find center point                            (xa+xb)/2, (ya+yb)/2
  # get vector from center to point A.           (xa-xb)/2, (ya-yb)/2
  # rotate vector 90 degrees clockwise (-y,x)    (yb-ya)/2, (xa-xb)/2
  #    or anticlockwise(y,-x)                    (ya-yb)/2, (xb-xa)/2
  # Add those two vectors to center points:
  xc = xa + xb - ya + yb
  yc = ya + yb + xa - xb
  xd = xa + xb + ya - yb
  yd = ya + yb - xa + xb
  # Needs to be divided by 2. But if odd, point misses the grid by 0.5, we can skip next immediately
  next if xc%2!=0 or yc%2!=0 #only need to check 1 point. If 3 of 4 points are on integers, so is the 4th

  # Check if the other 2 corners are a subset of the original Corners-set
  pc = [xc/2,yc/2]
  pd = [xd/2,yd/2]
  if Set[pc,pd].subset?(corners)
    squares_found2+=1 #hip hip hooray
  end
}
puts squares_found2 / 2 #divide by 2 again
