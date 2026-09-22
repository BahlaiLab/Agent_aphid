#place where all the object classes will be defined and live


#make a plant, start it when it sprouts
create_plant <- function(id){
    list(
    id = id,
    stage = "sprout",
    biomass = 1,
    reserves = 10,
    seeds = 0,
    age = 0
    
  )
  
}

#start the clock
create_environment <- function(){
  
  list(
    
    day = 0,
    degree_days = 0,
    temperature = 10,
    soil_moisture = 0.8
    
  )
  
}

