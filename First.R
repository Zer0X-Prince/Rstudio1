x <- c(1,2,3)
y <- c(9,8,7)
c <- c(x + y)



if(!require(ggplot2)) install.packages("ggplot2")
if(!require(dplyr)) install.packages("dplyr")

library(datasets)
library(ggplot2)
library(dplyr)

data(mtcars)
ggplot(mtcars, aes(x = mpg, y = wt)) + geom_point()
plot(mpg ~ wt, data = mtcars,
        col = rainbow(2),
        pch = 19,
        main = "Miles Per Gallen vs Weight", 
        xlab = "Miles Per Gallen" , ylab = "Weight")
plot(mpg ~ vs, data = mtcars,
     col = rainbow(2),
     pch = 20,
     main = "MPG vs Engine Shape",
     xlab = "vs",
     ylab = "Miles Per Gallon")

hist(mtcars$wt, data = mtcars, borders = "red", 
     col = rainbow(5) )

       
mtcars <- mtcars

#ggplot2 and GGally
if(!require(GGally)) install.packages("GGally")
library(GGally)
library(datasets)
data("iris")

plot(iris$Sepal.Length, iris$Sepal.Width,
     col = iris$Species,
     pch = 19,
     xlab = "Sepal Length",
     ylab = "Sepal Width")

ggpairs(iris[1:4], aes(color = iris$Species))
ggpairs(iris, aes(color = Species))
        

