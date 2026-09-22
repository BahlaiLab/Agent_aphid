#R file where we define all the parameters going into the model

#start with plant phenology


params <- list(
  
  environment = list(
    #create a counter
    season_length = 180,
    base_temp = 5
    
  ),
  
  plant = list(
    #start with plant phenology
    sprout_dd = 50,
    rosette_dd = 150,
    bolt_dd = 400,
    flower_dd = 650,
    seed_dd = 900,
    senescence_dd = 1100
    
  )
  
)

