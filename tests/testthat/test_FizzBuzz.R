test_that("FizzBuzz output has the same length as n", {
  expect_length(FizzBuzz(10), 10)
  expect_length(FizzBuzz(25), 25)
  expect_length(FizzBuzz(100), 100)
})

test_that("FizzBuzz catches invalid n values", {
  expect_error(FizzBuzz(-5), "n must be greater than zero.")
  expect_error(FizzBuzz(0), "n must be greater than zero.")
  expect_error(FizzBuzz(Inf), "n must be a finite value.")
  expect_error(FizzBuzz(-Inf), "n must be a finite value.")
})
