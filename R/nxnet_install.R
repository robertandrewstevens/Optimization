# http://mxnet.io/get_started/install.html

# The CPU version of MXNet R package can be installed in R like other packages

cran <- getOption("repos")
cran["dmlc"] <- "https://s3-us-west-2.amazonaws.com/apache-mxnet/R/CRAN/"
options(repos = cran)
install.packages("mxnet")

# didn't work, so tried
# https://github.com/dmlc/mxnet/issues/6015
install.packages("drat", repos="https://cran.rstudio.com")
drat:::addRepo("dmlc")
install.packages("mxnet")
# Warning in install.packages :
#   package ‘mxnet’ is not available (for R version 3.3.3)
# so updated R to 3.4 (and RStudio) and the original instrutions worked

# Validate MXNet Installation
# Run a short MXNet R program to create a 2X3 matrix of ones, multiply each element in the matrix by 2 followed by adding 1. We expect the output to be a 2X3 matrix with all elements being 3.

library(mxnet)
a <- mx.nd.ones(c(2, 3), ctx = mx.cpu())
b <- a * 2 + 1
b
