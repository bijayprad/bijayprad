#' Population Variance
#'
#' Computes the population variance of a numeric vector.
#'
#' @param x A numeric vector.
#' @param na.rm Logical, whether to remove missing values (default FALSE).
#'
#' @return The population variance.
#' @examples
#' popvar(c(1, 2, 3, 4, 5))
#' popvar(c(1, 2, NA, 4), na.rm = TRUE)
popvar <- function(x, na.rm = FALSE) {
  if (na.rm) x <- x[!is.na(x)]
  m <- mean(x)
  sum((x - m)^2) / length(x)
}

#' Population Standard Deviation
#'
#' Computes the population standard deviation of a numeric vector.
#'
#' @param x A numeric vector.
#' @param na.rm Logical, whether to remove missing values (default FALSE).
#'
#' @return The population standard deviation.
#' @examples
#' popsd(c(1, 2, 3, 4, 5))
#' popsd(c(1, 2, NA, 4), na.rm = TRUE)
popsd <- function(x, na.rm = FALSE) {
  sqrt(popvar(x, na.rm = na.rm))
}
