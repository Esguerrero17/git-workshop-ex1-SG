#git workshop -- excercise 1

#libraries
library(ggplot2)
library(mgcv)
data <- mtcars
#model 1
model1 <- gam(formula = disp~mpg,data=mtcars)
summary(model1)
