#==========CONSTANTS==========
CONNECTS = {
  "|" => 12, #1100
  "-" => 3,  #0011
  "L" => 9,  #1001
  "J" => 10, #1010
  "7" => 6,  #0110
  "F" => 5,  #0101,
  '#' => 0,
  nil => 0,
  '.' => 0
}
REV_CONNECTS = CONNECTS.to_a.map(&:reverse).to_h

#==========METHODS==========
#Input -> grid array of all chars
def read_input = File.read("Day09.txt").split("\n").map{|line| line.chars}
#count the number of lines found. If 0 change after one iteration, we are finished
def trace_count(grid) = grid.flatten.join.count("|7LFJ-")
#Calculate required solution based on fully filled grid
def time_to_print(grid)
  grid.map.with_index{|line,row| line.map.with_index{|cell,col|  
    multiplier = case cell
      when "|" then 2
      when '-' then 3
      when 'F' then 5
      when '7' then 7
      when 'L' then 11
      when 'J' then 13
      else 0
    end
    (1000*col + 1 + row)*multiplier}.sum}.sum
end

#Fill out grid with all the obvious points, ie. points where 2 of its sides are locked open or closed
def deduce_obvious(grid, dirs)
  solved_count = -1
  while solved_count != trace_count(grid) #repeat untill no new deductions can be made with these rules
    solved_count = trace_count(grid)
    grid=grid.map.with_index{|line, y| line.map.with_index{|c,x|
      if ["F","7","L","J","-","|","#"].include?(c)
        c
      else
        neighbours = dirs.map{|dy,dx|
          ny, nx = y+dy, x+dx
          if ny.between?(0,grid.size-1) && nx.between?(0,grid[0].size-1)
            grid[ny][nx]
          else
            nil
          end
          }
        solve_neighbours(neighbours)
  end}}end
  grid #return line
end

def deduce_nontrivial(grid, dirs)
  solved_count=-1
  while solved_count != trace_count(grid)
    solved_count = trace_count(grid)
    grid=grid.map.with_index{|line, y| line.map.with_index{|c,x|
      if ["F","7","L","J","-","|","#"].include?(c)
        c
      else
        #How?
        #1)keep all possibilities and DFS all of them, breaking when a loop is found? (How woudl i find a loop anyway)
        #2) ... no other idea yet
      end
    }}
  end
  grid #return line
end

#Given an array of 4 neighbouring characters, find out if this guarantees a symbol in current cell
def solve_neighbours(ngb) #[N S W E]
  #map neighbours that must connect: 1, and must block = 0. -1 if inconclusive
  ngb = ngb.map.with_index{|c,i| c=='.' ? -1 : CONNECTS[c].to_s(2).rjust(4,'0')[i^1].to_i}
  #if 2 sides blocked => inconclusive -1 becomes 1. if 2 must connect, -1 becomes 0.
    if ngb.count(1) == 2
      ngb.map!{|x| x==-1? 0 : x}
    elsif ngb.count(0)==2
      ngb.map!(&:abs)
    end
    ngb = [0] if ngb.count(1) != 2
  #map binary string back to actual character
    REV_CONNECTS[ngb.join.to_i(2)]
end

#==========ENTRY POINT==========
def main
  grid = read_input
  dirs = [[-1,0],[1,0],[0,-1],[0,1]] #U D L R directions for neighbour checking

  #part 1
    grid = deduce_obvious(grid, dirs)
    puts time_to_print(grid)
  #part 2
    grid = deduce_nontrivial(grid,dirs)
    puts time_to_print(grid)
end

main





#==========DONT LOOK HERE==========
#cries in wasted effort
def solve_neighbours_old(ngb)
  #transform blockages to nils
  puts "neighbours : #{ngb.inspect}"
  ngb.map!{|c| c=="#" ? nil : c}
  #Case 1: 2 nil spots
  if ngb.count(nil) == 2 then
    ngb_bin = ngb.map{|c| c==nil ? 1 : 0}.join.to_i(2)
    #puts "binary points to #{ngb_bin}"
    [nil,nil,nil,"|",nil,"J","L",nil,nil,"7","F",nil,"-",nil,nil,nil,nil][ngb_bin]
  #Case2: 2 connections
  elsif ["|","7","F"].include?(ngb[0]) then
    return "|" if ["|","L","J"].include?(ngb[1])
    return "J" if ["-","L","F"].include?(ngb[2])
    return "L" if ["-","7","J"].include?(ngb[3])
    return '.'
  elsif ["|","L","J"].include?(ngb[1]) then
    return "7" if ["-","L","F"].include?(ngb[2])
    return "F" if ["-","7","J"].include?(ngb[3])
    return '.'
  elsif ["-","L","F"].include?(ngb[2]) then
    return "-" if ["-","7","J"].include?(ngb[3])
    return '.'
  #Case3: 2 blocked side by non-connecting traces
  elsif ["-","J","L"].include?(ngb[0]) then
    return "-" if ["-","F","7"].include?(ngb[1])
    return "F" if ["|","7","J"].include?(ngb[2])
    return "7" if ["|","F","L"].include?(ngb[3])
    return '.'
  elsif ["-","F","7"].include?(ngb[1]) then
    return "L" if ["|","7","J"].include?(ngb[2])
    return "J" if ["|","F","L"].include?(ngb[3])
    return '.'
  elsif ["|","7","J"].include?(ngb[2])
    return "|" if ["-","7","J"].include?(ngb[3])
    return '.'
  #Case 4 1 connect, 1 nil, 1 open, 1 block
  
  else
    '.'
  end
end


