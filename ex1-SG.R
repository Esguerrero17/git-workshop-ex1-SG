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

#model 4
model4 <- gam(formula = disp~s(mpg, k=6)+s(hp, k=4), family = gaussian(),data=mtcars)
summary(model4)
plot.gam(model4, all.terms = T)
gam.check(model4)

#model 4
model5<- gam(formula = disp~s(mpg, k=6)+s(hp, k=4)+s(drat), family = gaussian(),data=mtcars)
summary(model5)
plot.gam(model5, all.terms = T)
gam.check(model5)
