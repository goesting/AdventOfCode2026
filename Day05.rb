#To cook an egg, you must first create a microwave
class Microwave
  attr_accessor :value, :buttons

  def initialize(x = 0)
    @value = x
    @buttons = File.read("Day05.txt").split.map{|x|
      x=x[1..-2] #drop brackets
      if x[0]==?*
        [:multi,x[1..].to_i]
      elsif x[0]==?/
        [:div,x[1..].to_i]
      elsif x[0]==?o
        [:oct]
      elsif x[0]==?b
        [:bksp]
      elsif x.include?('>')
        [:repl] + x.split('->').map(&:to_i)
      else #only digits remain
        [:append,x.to_i]
      end
    }
  end

  #methods for every possible button
  def append(a)
    @value = (@value.to_s+a.to_s).to_i
  end
  def multi(a)
    @value *= a
  end
  def div(a)
    @value /= a
  end
  def repl(a,b)
    @value = @value.to_s.tr(a.to_s,b.to_s).to_i
  end
  def oct
    @value = @value.to_s(8).to_i
  end
  def bksp
    @value = @value.to_s
    if @value.size <2
      @value = 0
    else
      @value = @value[..-2].to_i
    end
  end
end
#Say hello to chef Mike
mike = Microwave.new


#==================Part 1========================
NR_OF_PRESSES = 3             #from input
possible_results = Set.new    #results set
#generate all possible sets of 3 buttons presses. Set mike to 0 and send each 3-button-set to mike as method calls. Put result in set.
mike.buttons.repeated_permutation(NR_OF_PRESSES).each{|methods|
  mike.value = 0
  methods.each{|m,*args|mike.public_send(m,*args) }
  possible_results << mike.value
}
puts possible_results.sum #output

#==================Part 2========================
#Initiliaze mike, visited values set, and checking queue (0 as only start nr)
mike.value = 0
visited = Set.new
to_check = [0]

#From current value, put all possible 1-button results into to_check queue
until to_check.empty?
  mike.value = to_check.pop

  #Skip if already seen, or exceeds limit(from input)
  next if visited.include?(mike.value)
  next if mike.value > 9999

  #New nr, so add to visited
  visited << mike.value

  #Add all possible results from pressing any button to to_check queue
  ori_val = mike.value
  mike.buttons.each{|m, *args|
    mike.value = ori_val
    mike.public_send(m, *args)
    to_check << mike.value
  }
end

puts visited.sum
