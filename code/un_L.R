## -----------------------------------------------------------------------------
Houses <- read.table("data/houses.csv", header = TRUE, sep = ",")

## -----------------------------------------------------------------------------
#| eval: false
# path <- "https://tommasorigon.github.io/EnvEcoStat/data/houses.csv"
# Houses <- read.table(path, header = TRUE, sep = ",")

## -----------------------------------------------------------------------------
Houses$new <- factor(Houses$new, levels = c(0, 1), labels = c("no", "yes"))

## -----------------------------------------------------------------------------
fit_new <- lm(price ~ new, data = Houses)
coef(fit_new)

## -----------------------------------------------------------------------------
price_no <- Houses$price[Houses$new == "no"]
price_yes <- Houses$price[Houses$new == "yes"]
mean(price_no)
mean(price_yes) - mean(price_no)

## -----------------------------------------------------------------------------
boxplot(size ~ new, data = Houses)

## -----------------------------------------------------------------------------
fit_size_new <- lm(price ~ size + new, data = Houses)
summary(fit_size_new)

## -----------------------------------------------------------------------------
mean(Houses$size[Houses$new == "yes"]) # Mean size of the new houses
new_house <- data.frame(size = 2355, new = "yes")
predict(fit_size_new, newdata = new_house, interval = "confidence")
predict(fit_size_new, newdata = new_house, interval = "prediction")

## -----------------------------------------------------------------------------
round(cor(Houses[, c("price", "size", "taxes", "bedrooms", "baths")]), 2)

## -----------------------------------------------------------------------------
fit_all <- lm(price ~ size + new + taxes + bedrooms + baths, data = Houses)
summary(fit_all)

## -----------------------------------------------------------------------------
fit_final <- lm(price ~ size + new + taxes, data = Houses)
summary(fit_final)

## -----------------------------------------------------------------------------
par(mfrow = c(1, 2)) # Two plots side by side
plot(fit_final, which = 1:2)
par(mfrow = c(1, 1))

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
