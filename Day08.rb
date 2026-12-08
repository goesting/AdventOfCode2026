#Input/Constants
SEED      = "vpfbcgqd"
PWD_START = 1400
PWD_SIZE  = 16
P2_ADD    = 100_000_000_000_000

#Helper functions
#Find end point of block that contains the target position, and i = size of the block
#this could be pre-computed and saved in array, but performance is still good
def containing_block_end(pos)
  return SEED.size if pos < SEED.size

  i = (((8 * (pos - SEED.size) + 1)**0.5 - 1) / 2).ceil
  [SEED.size + i * (i + 1) / 2,i]
end
#Method to reverse the last flip for any zone. Recurses back and splits if needed to keep going untill we hit seed phrase
def flip_back(target_start, target_end)
  return SEED[target_start-1..target_end-1] if target_end <= SEED.size  #Check success (entire range lands within SEED). return the string

  s,i = containing_block_end(target_start)                              #Each step copies a block to the end. Find where the block starts that contains the target
  return flip_back(target_start, s) + flip_back(s + 1, target_end) if s < target_end #If multi block => Split and run on each subset
  return flip_back(s - target_end+i, s - target_start+i).reverse        #Otherwise, continue with the new flipped target, untill we hit SEED
end


#=====================PArt 1================================
puts flip_back(PWD_START, PWD_START+PWD_SIZE-1)                         #rewritten after part 2 was completed, since it can use the same functions

#=====================PArt 2================================
puts flip_back(PWD_START+P2_ADD, PWD_START+PWD_SIZE-1+P2_ADD)           #call recursive function, that reverses the puzzle all the way back to SEED
