#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    http://shiny.rstudio.com/
#

library(shiny)
library(shinythemes)
library(visNetwork)
library(shinyWidgets) 
# library(flexdashboard)
library(shinydashboard)
library(shinydashboardPlus)
library(fontawesome)
ui <- 
  fluidPage(
   theme = shinytheme("cerulean"),
   useShinydashboard(),
    navbarPage("Mexico - Network Analysis on Institutions Working in the Provision of Legal Services for Social Justice",
               tabPanel("",
                        # Application title
                        # Sidebar with a select input for the Time Period
                        sidebarLayout(
                          sidebarPanel(
                            selectInput("state", "Select State:",
                                        c("Chihuahua" = "chihuahua",
                                        "Coahuila" = "coahuila",
                                        "Hidalgo" = "hidalgo",
                                        "Nayarit" = "nayarit",
                                        "San Luis Potosi" = "slp",
                                        "Sonora" = "sonora",
                                        "Zacatecas" = "zacatecas")),
                            pickerInput("category", "Select Category:",
                                        multiple = F, 
                                        choices = c("Information on Access to Legal Services" = "q_5",
                                                    "Mediation Services for Legal Disputes" = "q_6",
                                                    "Continuous Legal Assistance for Legal Disputes" = "q_7", 
                                                    "Improving Access to Justice for Women, Children, and Vulnerable Groups " = "q_8",
                                                    "Familiarity Network" = "q_9"),
                                        selected = "q_5",
                                        options = list(`actions-box` = TRUE))
                          ),
                          
                          # Show a plot of the network graph
                          mainPanel(
                            fluidRow("Network Metrics",
                                     hr(),
                                     column(width = 12,
                                     uiOutput("v1", width = NULL),
                                     uiOutput("v2", width = NULL),
                                     uiOutput("v3", width = NULL),
                                     uiOutput("v4", width = NULL),
                                     uiOutput("v5", width = NULL)
                                     )),
                            hr(),
                            fluidRow("Network Map",
                              visNetworkOutput("sna")
                          )
                        )
                        )
                        )
               )
    )