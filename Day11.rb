#Part 1
acc = 2026 #given by problem
puts eval(File.read("Day11.txt")) #Input is perfectly valid Ruby syntax as is :D:D

#Part 2 -- INPUT
rev_list = File.read("Day11.txt").split("\n").reverse.map{|line|
  if_status=[false]
  condit_check = line.split(' if ')
  
  if condit_check.size > 1
    _,op_if,v_if = condit_check[1].split
    if_status = [true, op_if.to_sym, v_if.to_i]
  end
  a,op_main,b = condit_check[0].split(' = ')[1].split
  v_main = op_main == '+' ? b : a

  [[op_main.to_sym, v_main.to_i],if_status]
}

#Part 2 - attempt3 - working with ranges instead of loose numbers. hopefully numbers are bunch together and not all seperate, or it will be the same
def add_range(out, lo, hi) = out << [lo, hi]
def merge_ranges(ranges)
  ranges.sort_by!(&:first)
  merged = [ranges[0]]

  ranges[1..].each{|lo, hi|
    if lo <= merged[-1][1] + 1 #ranges touch, so merge
      merged[-1][1] = [merged[-1][1], hi].max
    else                        #add second range
      merged << [lo, hi]
    end
  }
  merged
end

states = Set[[2026,2026]] #[min, max] of each range

rev_list.each{|equation,if_status|
  new_states=[]
  op,arg = equation
  states.each{|lo,hi|
    if !if_status[0] #no if in line
      a,b = lo-arg, hi-arg
      a,b = -b,-a if op == :-
      add_range(new_states, a, b)

    else #conditional present
      _,cmp,k = if_status
      slo,shi = lo,hi
      slo = [slo,k].max if cmp == :<
      shi = [shi,k].min if cmp == :>
      add_range(new_states,slo,shi)
  
      # branch where condition SUCCEEDED
      slo,shi = lo - arg, hi-arg
      slo,shi = -shi, -slo if  op == :-
      slo = [slo, k+1].max if cmp == :>
      shi = [shi, k-1].min if cmp == :<
      add_range(new_states,slo,shi)
    end
  }
  states = merge_ranges(new_states)
}
answer = states.sum {|lo, hi| hi - lo + 1 }

puts answer


