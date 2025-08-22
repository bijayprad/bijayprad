library(devtools)
library(roxygen2)

document()   # generates documentation in /man/
check()
build()
usethis::use_git()
usethis::use_github()
usethis::create_package("E:/R/bijayprad")
usethis::use_git()
