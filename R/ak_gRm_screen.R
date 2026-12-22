# Item screening of the AK data with the gRm package (asymptotic p-values).
library(gRm)

d <- read.csv("ak.csv")
items <- paste0("Q", 1:10)

a <- gRm(d, items = items, exogenous = c("woman", "Alder"))

s <- screen(a, inference = "asymptotic")
print(s)
print(summary(s))
