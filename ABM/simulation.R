#create simulation code

run_simulation <- function(params) {
  plant <- create_plant(1)
  env <- create_environment()
  history <- data.frame()
  for(i in 1:params$environment$season_length) {
    env <- update_environment(
      env,
      params
    )
    plant <- update_phenology(
      plant,
      env,
      params
    )
    history <- rbind(
      history,
      data.frame(
        day = env$day,
        temperature = env$temperature,
        degree_days = env$degree_days,
        stage = plant$stage
      )
    )
    
  }
  
  history
  
}