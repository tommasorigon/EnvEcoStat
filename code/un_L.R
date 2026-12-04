## -----------------------------------------------------------------------------
Houses <- read.table("data/houses.csv", header = TRUE, sep = ",")

## -----------------------------------------------------------------------------
#| eval: false
# path <- "https://tommasorigon.github.io/EnvEcoStat/data/houses.csv"
# Houses <- read.table(path, header = TRUE, sep = ",")

## -----------------------------------------------------------------------------
str(Houses)

## -----------------------------------------------------------------------------
fit_size <- lm(price ~ size, data = Houses)
summary(fit_size)

plot(Houses$size, Houses$price, pch = 16)
abline(fit_size)

## -----------------------------------------------------------------------------
fit_new <- lm(price ~ new, data = Houses)
summary(fit_new)

plot(Houses$new, Houses$price)
abline(fit_new)

## -----------------------------------------------------------------------------
coef(fit_new)

price_old <- Houses$price[Houses$new == 0]
price_new <- Houses$price[Houses$new == 1]
mean(price_old)
mean(price_new)
mean(price_new) - mean(price_old)

## -----------------------------------------------------------------------------
boxplot(size ~ new, data = Houses)

## -----------------------------------------------------------------------------
fit_size_new <- lm(price ~ size + new, data = Houses)
summary(fit_size_new)

## -----------------------------------------------------------------------------
plot(Houses$size, Houses$price, pch = 16, col = Houses$new + 2)
abline(a = coef(fit_size_new)[1], b = coef(fit_size_new)[2], col = "red")
abline(a = coef(fit_size_new)[1] + coef(fit_size_new)[3], b = coef(fit_size_new)[2], col = "green")

## -----------------------------------------------------------------------------
mean(Houses$size[Houses$new == 1]) # Mean size of the new houses
new_house <- data.frame(size = 2355, new = 1)
predict(fit_size_new, newdata = new_house, interval = "confidence")
predict(fit_size_new, newdata = new_house, interval = "prediction")

## -----------------------------------------------------------------------------
fit_full <- lm(price ~ size + new + baths + bedrooms, data = Houses)
summary(fit_full)

## -----------------------------------------------------------------------------
plot(Houses$bedrooms, Houses$price, pch = 16)
cor(Houses$bedrooms, Houses$price)
summary(lm(price ~ bedrooms, data = Houses))

## -----------------------------------------------------------------------------
fit_taxes <- lm(price ~ size + new + taxes, data = Houses)
summary(fit_taxes)

## -----------------------------------------------------------------------------
par(mfrow = c(1, 2)) # Two plots side by side
plot(fit_size_new, which = 1:2)
par(mfrow = c(1, 1))
Houses[64, ]

## -----------------------------------------------------------------------------
Income <- read.table("data/income.csv", header = TRUE, sep = ",")

## -----------------------------------------------------------------------------
#| eval: false
# path <- "https://tommasorigon.github.io/EnvEcoStat/data/income.csv"
# Income <- read.table(path, header = TRUE, sep = ",")

## -----------------------------------------------------------------------------
Income$race <- factor(Income$race)
table(Income$race)
boxplot(income ~ race, data = Income)

## -----------------------------------------------------------------------------
fit_race <- lm(income ~ race, data = Income)
summary(fit_race)

## -----------------------------------------------------------------------------
income_B <- Income$income[Income$race == "B"]
income_H <- Income$income[Income$race == "H"]
income_W <- Income$income[Income$race == "W"]
c(mean(income_B), mean(income_H), mean(income_W))
c(mean(income_H) - mean(income_B), mean(income_W) - mean(income_B))

## -----------------------------------------------------------------------------
fit_race_edu <- lm(income ~ race + education, data = Income)
summary(fit_race_edu)

## -----------------------------------------------------------------------------
par(mfrow = c(1, 2))
plot(fit_race_edu, which = 1:2)
par(mfrow = c(1, 1))
