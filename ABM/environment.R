#build a degree day accumulator

update_environment <- function(env, params){
  
  env$day <- env$day + 1
  env$temperature <-10 + 10*sin(pi*env$day/180)
  dd_today <-
    max(0,
        env$temperature -
          params$environment$base_temp)
  env$degree_days <-
    env$degree_days + dd_today
  
  env
  
}

# # quick test of dd accumulation function w constant temp
# 
# #simple params
# params <- list(
#   environment = list(
#     base_temp = 5
#   )
# )
# 
# #simple env
# env <- list(
#   day = 0,
#   temperature = 15,
#   degree_days = 0
# )
# 
# #run 10 days of DD accum
# for(i in 1:10){
#   env <- update_environment(env, params)
#     print(c(
#     day = env$day,
#     dd = env$degree_days
#   ))
# }

