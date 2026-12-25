#################################
###### Advent of Code 2015 ######
#################################

#' @Author Tensorhype
#' @Purpose Solve AoC - Day 1 (parts 1 and 2)
#'
#' Day 1: Not Quite Lisp

############################### Part 1 #################################

#' Santa starts on floor 0. Each "(" moves him up one floor,
#' and each ")" moves him down one floor.
#' Find his final floor after completing all instructions. e.g., ()))()()))

# Read the puzzle input.
instructions <- readLines(
  file.path(Sys.getenv("USERPROFILE"), "Downloads", "input.txt"),
  warn = FALSE
)

# Split the string into characters.
characters <- strsplit(instructions, "")[[1]]

#' u = number of upward movements
#' d = number of downward movements
#' n = total number of movements
#' d = n - u
#' => floor = u - d = 2u - n
u <- sum(characters == "(")
n <- length(characters)
floor <- 2 * u - n

print(floor)

################################ Part 2 ################################

#' Given the same instructions, find the position of the first
#' character that causes Santa to reach floor -1.

#' Strategy: Extend formula for "floor" in Part 1 to calculate
#' floor at every step. (Rather than just the final step.)

# Step 1 - Count the cumulative number of upward movements at each position.
u <- cumsum(characters == "(") # At each character/index, count number of ups.

#' Step 2 - Generate the position of each character (1, 2, ..., n).
#' Each position represents the total movements completed at that point.
n <- seq_along(characters)

# Step 3 - Apply the formula element-wise to determine the floor at EACH position.
floors <- 2 * u - n

# Step 4 - match() returns the position of the first occurrence of -1 in floors,
# corresponding to the first instruction that takes Santa to the basement.
position <- match(-1, floors)

print(position)
