#git workshop -- excercise 1

#libraries
library(ggplot2)
library(mgcv)
data <- mtcars
#model 1
model1 <- gam(formula = disp~mpg,data=mtcars)
summary(model1)
#model 2
model2 <- gam(formula = disp~s(mpg, k=4),data=mtcars)
summary(model2)
plot.gam(model2)
gam.check(model2)
#model 3
model3 <- gam(formula = disp~s(mpg, k=4)+s(hp, k=4),data=mtcars)
summary(model3)
plot.gam(model3)
gam.check(model3)
