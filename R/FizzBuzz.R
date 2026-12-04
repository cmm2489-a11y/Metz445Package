#' FizzBuzz
#'
#' Plays the FizzBuzz game for the numbers from 1 to n.
#'
#' @param n An integer specifying how many numbers to include.
#'
#' @return A vector containing the FizzBuzz results for the numbers from 1 to n.
#'
#' @export
FizzBuzz <- function(n){

  if (is.infinite(n)) {
    stop("n must be a finite value.")
  }

  if (n <= 0) {
    stop("n must be greater than zero.")
  }

  output <- NULL;

  for (i in 1:n) {
    if (i %% 3 == 0 & i %% 5 == 0) {
      output[i] <- "Fizz-Buzz"
    } else if (i %% 3 == 0) {
      output[i] <- "Fizz"
    } else if (i %% 5 == 0) {
      output[i] <- "Buzz"
    } else {
      output[i] <- i
    }
  }

  return(output)
}
