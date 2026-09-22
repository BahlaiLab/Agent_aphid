#create the phenology ticker
update_phenology <- function(
    plant,
    env,
    params
) {
  dd <- env$degree_days
  if(dd >= params$plant$senescence_dd) {
    plant$stage <- "senescence"
  } else if(dd >= params$plant$seed_dd) {
    plant$stage <- "seed"
  } else if(dd >= params$plant$flower_dd) {
    plant$stage <- "flower"
  } else if(dd >= params$plant$bolt_dd) {
    plant$stage <- "bolt"
  } else if(dd >= params$plant$rosette_dd) {
    plant$stage <- "rosette"
  }
  plant
  
}