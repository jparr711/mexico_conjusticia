library(shiny)
library(BiocManager)
options(repos = BiocManager::repositories())

shinyServer(function(session, input, output) {
  source("src/mx_conjusticia_sna.R", local = TRUE) 
})
