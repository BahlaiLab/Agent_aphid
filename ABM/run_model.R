source("ABM/parameters.R")
source("ABM/classes.R")
source("ABM/environment.R")
source("ABM/plant.R")
source("ABM/simulation.R")

history <- run_simulation(params)

# #test degree day curve
# plot(
#   history$day,
#   history$degree_days,
#   type = "l",
#   lwd = 2,
#   xlab = "Day",
#   ylab = "Degree Days"
# )
# 
# abline(
#   h = c(
#     params$plant$rosette_dd,
#     params$plant$bolt_dd,
#     params$plant$flower_dd,
#     params$plant$seed_dd,
#     params$plant$senescence_dd
#   ),
#   col = "red",
#   lty = 2
# )