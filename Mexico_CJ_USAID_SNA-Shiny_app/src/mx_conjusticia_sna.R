library(tidyverse)
library(magrittr)
library(igraph)
library(xlsx)
library(RColorBrewer)
library(ggstatsplot)
library(sjPlot)
library(psych)
library(broom)
library(ggplot2)
library(sjmisc)
library(lubridate)
library(scales)
library(fontawesome)
# library(MASS)
library(reshape2)
library(grid)
library(shinydashboard)
library(shinydashboardPlus)
library(ggrepel)
library(visNetwork)
library(ggthemes)
# library(directlabels)
# library(fuzzyjoin)
# library(vtable)
library(haven)
library(readxl)
# library(lme4)
# library(brms)
library(KoboconnectR)


# setwd("C:/Users/jparr/OneDrive - DAI/Mexico-Conjusticia/SNA Data/Mexico_CJ_USAID_SNA")

#### read data ####
#### load SURVEY DATA from Collect

# get_kobo_token(url="collect.dai.com", uname="jparr", pwd="C1l2e3o4k5i6m7!")
# KoboconnectR::kobotools_api(url="collect.dai.com", simplified=T, uname="jparr", pwd="C1l2e3o4k5i6m7!")

# coahuila
coahuila_df <- read_csv("data/coahuila_df.csv")
# coahuila_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", uname="jparr", pwd="C1l2e3o4k5i6m7!",
#                                                  assetid="aR8xm2iL2oThpiKof7HipS", 
#                                    # all="false",
#                                    lang = "_default",
#                                    hierarchy="false", 
#                                   # include_grp="true",
#                                    grp_sep="/") # Create export
# 
cols_vector <- c('q_1', 'q_2', 'q_3', 'q_5a', 'q_6a', 'q_7a', 'q_8a', 
                 'q_10d1', 'q_10d2', 'q_10d3', 'q_10d4', 'q_10d5')

# clean accents and characters
for (col in cols_vector){
  Encoding(coahuila_df[[col]]) <- "UTF-8"
  print(col)
  }

# chihuahua
chihuahua_df <- read_csv("data/chihuahua_df.csv")
# chihuahua_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
#                                                uname="jparr", 
#                                                pwd="C1l2e3o4k5i6m7!",
#                                               assetid="aaVKvhpfwdUNuNanTFMSUx", 
#                                               all="false", lang="_default",
#                                               hierarchy="false", 
#                                               include_grp="true",
#                                               grp_sep="/",
#                                               fsep=";",
#                                               multi_sel="both", media_url="true", fields=NULL, 
#                                               sub_ids=NULL, sleep=2) # Create export
# 
# 
# clean accents and characters
for (col in cols_vector){
  Encoding(chihuahua_df[[col]]) <- "UTF-8"
  print(col)
}

# hidalgo
hidalgo_df <- read_csv("data/hidalgo_df.csv")

# hidalgo_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
#                                                uname="jparr", 
#                                                pwd="C1l2e3o4k5i6m7!",
#                                                assetid="aFg6bVMG643SZqqQk9XNav", 
#                                                all="false", lang="_default",
#                                                hierarchy="false", 
#                                                include_grp="true",
#                                                grp_sep="/",
#                                                fsep=";",
#                                                multi_sel="both", media_url="true", fields=NULL, 
#                                                sub_ids=NULL, sleep=2) # Create export
# 

# clean accents and characters
for (col in cols_vector){
  Encoding(hidalgo_df[[col]]) <- "UTF-8"
  print(col)
}



# slp
slp_df <- read_csv("data/slp_df.csv")
# slp_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
#                                              uname="jparr", 
#                                              pwd="C1l2e3o4k5i6m7!",
#                                              assetid="aByZcUQxxpTm5uCgVNDzXw", 
#                                              all="false", lang="_default",
#                                              hierarchy="false", 
#                                              include_grp="true",
#                                              grp_sep="/",
#                                              fsep=";",
#                                              multi_sel="both", media_url="true", fields=NULL, 
#                                              sub_ids=NULL, sleep=2) # Create export
# 
# 
# clean accents and characters
for (col in cols_vector){
  Encoding(slp_df[[col]]) <- "UTF-8"
  print(col)
}


# zacatecas
zacatecas_df <- read_csv("data/zacatecas_df.csv")
# zacatecas_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
#                                          uname="jparr", 
#                                          pwd="C1l2e3o4k5i6m7!",
#                                          assetid="afVFibdp7rSKvN3ZztsjjK", 
#                                          all="false", lang="_default",
#                                          hierarchy="false", 
#                                          include_grp="true",
#                                          grp_sep="/",
#                                          fsep=";",
#                                          multi_sel="both", media_url="true", fields=NULL, 
#                                          sub_ids=NULL, sleep=2) # Create export
# 

# clean accents and characters
for (col in cols_vector){
  Encoding(zacatecas_df[[col]]) <- "UTF-8"
  print(col)
}
# sonora
sonora_df <- read_csv("data/sonora_df.csv")

# sonora_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
#                                          uname="jparr", 
#                                          pwd="C1l2e3o4k5i6m7!",
#                                          assetid="aQJ9i4kMDVCxiryYkLBueo", 
#                                          all="false", lang="_default",
#                                          hierarchy="false", 
#                                          include_grp="true",
#                                          grp_sep="/",
#                                          fsep=";",
#                                          multi_sel="both", media_url="true", fields=NULL, 
#                                          sub_ids=NULL, sleep=2) # Create export
# 

# clean accents and characters
for (col in cols_vector){
  Encoding(sonora_df[[col]]) <- "UTF-8"
  print(col)
}
# nayarit

# sonora
nayarit_df <- read_csv("data/nayarit_df.csv")
# nayarit_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
#                                          uname="jparr", 
#                                          pwd="C1l2e3o4k5i6m7!",
#                                          assetid="aktbVv3pLiqY9nzaf2Bjwa", 
#                                          all="false", lang="_default",
#                                          hierarchy="false", 
#                                          include_grp="true",
#                                          grp_sep="/",
#                                          fsep=";",
#                                          multi_sel="both", media_url="true", fields=NULL, 
#                                          sub_ids=NULL, sleep=2) # Create export


# clean accents and characters
for (col in cols_vector){
  Encoding(nayarit_df[[col]]) <- "UTF-8"
  print(col)
}


# remove empty rows
chihuahua_df <- dplyr::filter(chihuahua_df, q_2 != "")
coahuila_df <-  dplyr::filter(coahuila_df,  q_2 != "")
hidalgo_df <-   dplyr::filter(hidalgo_df,   q_2 != "")
nayarit_df <-   dplyr::filter(nayarit_df,   q_2 != "")
slp_df <-       dplyr::filter(slp_df,       q_2 != "")
sonora_df <-    dplyr::filter(sonora_df,    q_2 != "")
zacatecas_df <- dplyr::filter(zacatecas_df, q_2 != "")



  
# upload reference lists for cleaning up organization of respondent
# 

chihuahua_frame <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 1)
coahuila_frame  <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 2)
hidalgo_frame   <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 3)
nayarit_frame   <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 4)
slp_frame       <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 5)
sonora_frame    <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 6)
zacatecas_frame <- readxl::read_excel("data/Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 7)


### data wrangling ####

dfs <- list(chihuahua_df, coahuila_df, hidalgo_df, nayarit_df, slp_df, sonora_df, zacatecas_df)
frames <- list(chihuahua_frame, coahuila_frame, hidalgo_frame, nayarit_frame, slp_frame, sonora_frame, zacatecas_frame)
appdfs <- list()

for(i in 1:length(dfs)){
  print(dim(dfs[[i]]))
  appdfs[[i]] <- frames[[i]] %>% left_join(dfs[[i]], by = c("Name in Survey" = "q_2") )
  print(dim(appdfs[[i]]))
  }



# upload reference lists for organizations
# 



chihuahua_orgs <-  readxl::read_excel("data/aaVKvhpfwdUNuNanTFMSUx.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
coahuila_orgs  <-  readxl::read_excel("data/aR8xm2iL2oThpiKof7HipS.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
hidalgo_orgs   <-  readxl::read_excel("data/aFg6bVMG643SZqqQk9XNav.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
nayarit_orgs   <-  readxl::read_excel("data/aktbVv3pLiqY9nzaf2Bjwa.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
slp_orgs       <-  readxl::read_excel("data/aByZcUQxxpTm5uCgVNDzXw.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
sonora_orgs    <-  readxl::read_excel("data/aQJ9i4kMDVCxiryYkLBueo.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25") 
zacatecas_orgs <-  readxl::read_excel("data/afVFibdp7rSKvN3ZztsjjK.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")


#### name the dataframes
names(appdfs) <- c("chihuahua_df", "coahuila_df", "hidalgo_df", "nayarit_df", "slp_df", "sonora_df", "zacatecas_df")


#### analysis ####
#### select df here 

# state <- "nayarit"
# category <- "q_5"
df_sna_reac <- reactive({
  df_sna <- appdfs[[paste0(input$state, "_", "df")]]
  df_frame <- get(paste0(  input$state, "_", "frame"))
  df_orgs <- get(paste0(   input$state, "_", "orgs"))

  
  # access to information
  Encoding(df_frame$Organizacion) <- "UTF-8"
  Encoding(df_orgs$label) <- "UTF-8"

#### select question here - 
# q_5 - Providing direct information to potential victims on access to the justice system
# q_6 - Providing mediation services for individuals involved in legal disputes.
# q_7 - Providing continuous legal assistance to individuals involved in legal disputes. 
# q_8 - Providing support in improving access to justice for women, children, and vulnerable groups
# q_9 - Organizations you know best
  df_sna_fin <- 
  df_sna %>%
  dplyr::select(Organizacion, Type, .data[[input$category]]) %>%
  dplyr::filter(!is.na(.data[[input$category]])) %>%
  tidyr::separate_rows(.data[[input$category]], sep = " ") %>%
  dplyr::mutate(qname = .data[[input$category]]) %>%
  left_join(., df_orgs, by = c("qname" = "name") ) %>%
#  dplyr::mutate(label = ifelse(label == "CEDHM", "CEDEHM", label),
#                label = ifelse(label == "Colegio de Abogados"|label == "Barra y Colegio de Abogados", 
#                                               "Barra Mexica, Colegio de abogados", label),
#                label = ifelse(label == "Colegio de Abogados", "Barra Mexica, Colegio de abogados", label),
#                label = ifelse(label == "Universidad Autónoma de Ciudad Juárez (UACJ)", "Universidad Autónoma de Ciudad Juárez (UACJ)", label)
#  ) %>%
  dplyr::left_join(., df_frame, by = c("label" = "Organizacion")) %>%
  dplyr::select(Organizacion, Type.x, label, Type.y) %>%
  magrittr::set_names(c("org_resp", "org_resp_type", "org_sel", "org_sel_type")) %>%
  dplyr::mutate(org_sel_type = case_when(# Chihuahua
      org_sel == "FICOSEC" ~ "Sector Privado",
      org_sel == "COPARMEX" ~ "Sector Privado",
      org_sel == "Universidad Autónoma de Ciudad Juárez (UACJ)" ~ "Academia",
      org_sel == "Colegio de Abogados" ~ "OSC",
      #  Nayarit
      org_sel == "METRÓPOLI BAHÍA" ~ "OSC",
      org_sel == "H. CONGRESO DEL ESTADO" ~ "OSC",
      org_sel == "UNIVERSIDAD AUTÓNOMA DE NAYARIT_Escuelaa de Derecho" ~ "Academia",
      org_sel == "CONSEJO DE ONGS NAYARITAS" ~ "OSC",
      org_sel == "COMITÉ DE LATINOAMÉRICA Y EL CARIBE PARA LA DEFENSA DE LOS DERECHOS DE LA MUJER (CLADEM PV-BB)" ~ "OSC",
      TRUE ~ as.character(org_sel_type)),
      org_sel = case_when(org_sel == "CONSEJO DE ONGS NAYARITAS" ~ "CONSEJO DE OSCS NAYARITAS",
                          org_sel == "UNIVERSIDAD AUTÓNOMA DE NAYARIT_Escuelaa de Derecho" ~ "UNIVERSIDAD AUTÓNOMA DE NAYARIT - Escuela de Derecho",
                          org_sel == "Colegio de Abogados" ~ "Barra y Colegio de Abogados",
                          org_sel == "Barra Mexica, Colegio de abogados" ~ "Barra y Colegio de Abogados",
                          org_sel == "Colegio de Abogados" ~ "Barra y Colegio de Abogados",
                          org_sel == "COMITÉ DE LATINOAMÉRICA Y EL CARIBE PARA LA DEFENSA DE LOS DERECHOS DE LA MUJER (CLADEM PV-BB)" ~ "CLADEM PV-BB",
                          TRUE ~ as.character(org_sel)),
      org_resp = case_when(org_resp == "CONSEJO DE ONGS NAYARITAS" ~ "CONSEJO DE OSCS NAYARITAS",
                           org_resp == "UNIVERSIDAD AUTÓNOMA DE NAYARIT_Escuelaa de Derecho" ~ "UNIVERSIDAD AUTÓNOMA DE NAYARIT - Escuela de Derecho",
                           org_resp == "Colegio de Abogados" ~ "Barra y Colegio de Abogados",
                           org_resp == "Barra Mexica, Colegio de abogados" ~ "Barra y Colegio de Abogados",
                           org_resp == "Colegio de Abogados" ~ "Barra y Colegio de Abogados",
                           org_resp == "COMITÉ DE LATINOAMÉRICA Y EL CARIBE PARA LA DEFENSA DE LOS DERECHOS DE LA MUJER (CLADEM PV-BB)" ~ "CLADEM PV-BB",
                           TRUE ~ as.character(org_resp)))
  
#  df_sna_fin <- 
#    df_sna_fin %>%
#    dplyr::mutate(org_sel_type = ifelse(org_sel == "Universidad Autónoma de Ciudad Juárez (UACJ)", "Academico", org_sel_type))
#  
  

  return(df_sna_fin)
})


g_reac <- reactive({
  df_sna_fin1 <- df_sna_reac()
  
  
  df_sna_fin2 <- 
    df_sna_fin1 %>% 
    dplyr::select(org_resp, org_resp_type) %>%
    `colnames<-`(c("values", "Type"))
  
  df_nodes <-
    df_sna_fin1 %>% 
    dplyr::select(org_sel, org_sel_type) %>%
    `colnames<-`(c("values", "Type")) %>%
    bind_rows(df_sna_fin2) %>%
    dplyr::distinct(values, .keep_all = TRUE)
  
  
  
  g <- graph_from_data_frame(df_sna_fin1[, c(1, 3)], directed = T, vertices = df_nodes$values)
  })


output$v1 <- renderValueBox({
  
  g <- g_reac()
  # examining eigenvector centrality
  # g.ec <- eigen_centrality(g)
  # which.max(g.ec$vector)
  
  
  # network density
  # Get density of a graph
  g.gd <- edge_density(g)
  g.gd
  
  shinydashboard::valueBox(value = tags$p(round(g.gd, 3), style = "font-size: 50%;"),
                           subtitle = tags$p("Density", style = "font-size: 50%;"),
                           color = "red",
                           icon = tags$i(class = "fas fa-thin fa-chart-network", style="font-size: 24px; color: white"))
  
})

output$v2 <- renderValueBox({
  
  g <- g_reac()
  
  # Get the average path length of the graph 
  g.apl <- mean_distance(g, directed = T)
  g.apl
  
  shinydashboard::valueBox(value = tags$p(round(g.apl, 3), style = "font-size: 50%;"),
                           subtitle = tags$p("Average Path Length", style = "font-size: 50%;"),
                           color = "red",
                           icon = icon("fa-thin fa-chart-network", lib="font-awesome"))
 
  
})


output$v3 <- renderValueBox({
  
  g <- g_reac()
  
  # Calculate  the global transitivity of the network.
  g.tr <- transitivity(g)
  g.tr
  
  shinydashboard::valueBox(value = tags$p(round(g.tr, 3), style = "font-size: 50%;"),
                           subtitle = tags$p("Transitivity", style = "font-size: 50%;"),
                           # subtitle = "Transitivity",
                           color = "red")
  
})



output$v4 <- renderValueBox({
  
  g <- g_reac()
  
  df_sna_fin1 <- df_sna_reac()
  
  
  df_sna_fin2 <- df_sna_fin1 %>% 
    dplyr::select(org_resp, org_resp_type) %>%
    `colnames<-`(c("values", "Type"))
  
  df_nodes <-
    df_sna_fin1 %>% 
    dplyr::select(org_sel, org_sel_type) %>%
    `colnames<-`(c("values", "Type")) %>%
    bind_rows(df_sna_fin2) %>%
    dplyr::distinct(values, .keep_all = TRUE)
  
  
  
  ### assortativity
  # set org type as attribute to analyze
  g <- set_vertex_attr(g, "org_type", value = df_nodes$Type)
  
  # Convert the org attribute into a numeric value
  values <- as.numeric(factor(V(g)$org_type))
  
  
  # Assortativity measures how likely vertices are to connect to others based on some common attributes. 
  # The assortativity value spans from -1 to +1. An assortativity value of 0 indicates no overall pattern of preference 
  # for individuals of the same category. An assortativity of +1 indicates that individuals only attach to individuals 
  # of the same category, while an assortativity of -1 indicates that individuals do not possess links with individuals 
  # of other categories. 
  # Calculate the assortativity of the network based on the organization type
  g.as <- assortativity(g, values)
  
  shinydashboard::valueBox(value = tags$p(round(g.as, 3), style = "font-size: 50%;"),
                           subtitle = tags$p("Assortativity", style = "font-size: 50%;"),
                           color = "red",
                           icon = icon("fa-thin fa-chart-network", lib="font-awesome"))
           
  
})



output$v5 <- renderValueBox({
  
  g <- g_reac()
  
  df_sna_fin1 <- df_sna_reac()
  
  
  df_sna_fin2 <- df_sna_fin1 %>% 
    dplyr::select(org_resp, org_resp_type) %>%
    `colnames<-`(c("values", "Type"))
  
  df_nodes <-
    df_sna_fin1 %>% 
    dplyr::select(org_sel, org_sel_type) %>%
    `colnames<-`(c("values", "Type")) %>%
    bind_rows(df_sna_fin2) %>%
    dplyr::distinct(values, .keep_all = TRUE)
  
  
  
  ### cluster walktrap - modularity
  # set org type as attribute to analyze
  g <- set_vertex_attr(g, "org_type", value = df_nodes$Type)
  
  # Convert the org attribute into a numeric value
  values <- as.numeric(factor(V(g)$org_type))
  
  g.md <- igraph::cluster_walktrap(g)
  
  g.md <- modularity(g.md)
  
  
  shinydashboard::valueBox(value = tags$p(round(g.md, 3), style = "font-size: 50%;"),
                           subtitle = tags$p("Modularity", style = "font-size: 50%;"),
                           color = "red",
                           icon = icon("fa-thin fa-chart-network", lib="font-awesome"))

  
})

# Dyadicity - is the connectedness between nodes with the same label compared to what is expected in a random configuration
# of the network.
# It is computed by dividing the actual number of same label edges divided by the expected number of same label edges.
# When dyadicity is higher than 1, then  it is said that that community is dyadic, that means that the nodes with that 
# propriety tend to connect with each other. If it is lower than 1, then it is said that the propriety is anti-dyadic 
# and that vertices without that property tend to connect. If the dyadicity is close to 1, 
# then the connection distribution is random.

# Need to calculate for each org type.

# Count the number of nodes for each org type
# Nodes_ONG <- sum(df_nodes$Type == "ONG")
# Nodes_SP  <- sum(df_nodes$Type == "Sect Priv")
# Nodes_Gob <- sum(df_nodes$Type == "Gobierno")
# Nodes_Acd <- sum(df_nodes$Type == "Academico")
# 
# # Export the following_network edges as a dataframe object
# edges<- df_sna_reac()
# 
# # Count the number of edges between nodes belonging to the same org type
# Edges_ONG <- sum(edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "ONG")
# Edges_SP <- sum( edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "Sect Priv")
# Edges_Gob <- sum(edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "Gobierno")
# Edges_Acd <- sum(edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "Academico")
# 
# # Compute expected dyadicity by ORG TYPE
# ExpectedDyad_ONG <- ((Nodes_ONG * (Nodes_ONG - 1))/2) * p
# ExpectedDyad_SP  <- ((Nodes_SP  * (Nodes_SP  - 1))/2) * p
# ExpectedDyad_Gob <- ((Nodes_Gob * (Nodes_Gob - 1))/2) * p
# ExpectedDyad_Acd <- ((Nodes_Acd * (Nodes_Acd - 1))/2) * p
# 
# # Compute dyadicity by ORG TYPE
# Dyad_ONG <- Edges_ONG/ExpectedDyad_ONG
# Dyad_SP  <- Edges_SP /ExpectedDyad_SP 
# Dyad_Gob <- Edges_Gob/ExpectedDyad_Gob
# Dyad_Acd <- Edges_Acd/ExpectedDyad_Acd
# 
# 
# # Dyad_ONG
# # Dyad_SP 
# # Dyad_Gob
# Dyad_Acd
# 


# farthest_vertices(g)



output$sna <- renderVisNetwork({
  
  df_sna_fin1 <- df_sna_reac()
  
  
  df_sna_fin2 <- df_sna_fin1 %>% 
    dplyr::select(org_resp, org_resp_type) %>%
    `colnames<-`(c("values", "Type"))
  
  df_nodes <-
    df_sna_fin1 %>% 
    dplyr::select(org_sel, org_sel_type) %>%
    `colnames<-`(c("values", "Type")) %>%
    bind_rows(df_sna_fin2) %>%
    dplyr::distinct(values, .keep_all = TRUE)
  
  
  g <- g_reac()
  

 
  
  # It is also possible to determine the number of triangles a single vertex is part of a.k.a. their local transitivity. 
  # It is computed by dividing the actual number of closed triangles the node is a part of by the total possible triangles 
  # it could be a part of.
  # Show all triangles in the network.
  
  
  # count_triangles(g, vids='FICOSEC')
  # count_triangles(g, vids='CEDEHM')
  

  # fast-greedy community detection
  # Perform edge-betweenness community detection on network graph
  # gc = edge.betweenness.community(g)
  
  # Determine sizes of each community
  # sizes(gc)
  
  # individual metrics - indegree, eigenvector centrality, betweenness
  df_nodes$indegree <- igraph::degree(g, mode = "in")
  
  df_nodes$eigen <- igraph::eigen_centrality(g, directed = TRUE)$vector
  
  df_nodes$betweenness<-betweenness(g, directed = TRUE, normalized = TRUE)
  
  g1 <- toVisNetworkData(g)
  
  g1$nodes$group <- df_nodes$Type
  g1$nodes$indegree <- df_nodes$indegree
  g1$nodes$eigen <- df_nodes$eigen
  g1$nodes$betweenness <- df_nodes$betweenness
  g1$nodes$value <- g1$nodes$indegree
  
  g1$nodes <-
    g1$nodes %>%
    dplyr::mutate(color = case_when(group == "OSC" ~ "#e41a1c",
                                    group == "Gobierno" ~ "#377eb8",
                                    group == "Academia" ~ "#4daf4a",
                                    group == "Sector Privado" ~ "#984ea3"),
                  title = paste0(label, "<br>", 
                                 "Type:", group, "<br>",
                                 "Eigenvector Centrality: ", round(eigen, 3), "<br>", 
                                 "Betweenness: ", round(betweenness, 3), "<br>",
                                 "In-Degree: ", round(indegree, 3))
    )
  
  visNetwork(g1$nodes, g1$edges) %>%
    visPhysics(enabled = F) %>%
    visLayout(improvedLayout = T) %>%
    visNodes(color = g1$indegree) %>%
    visEdges(smooth = F, arrows =list(to = list(enabled = TRUE, scaleFactor = .5)),
           color = list(color = "lightblue", highlight = "red")) %>%
    visOptions(highlightNearest = list(enabled = TRUE, # "enabled" variable: highlight nearest nodes and edges by clicking on a node
                                     degree = 1)) %>%
    visLegend(useGroups = FALSE)  %>%
    visInteraction(keyboard = T, multiselect = T, tooltipDelay = 0) %>%
    visIgraphLayout(layout = "layout_with_kk")
})
  
#   visEvents(selectNode  = "function(e){
#             var label_info = this.body.data.nodes.get({
#             fields: ['label', 'label_long'],
#             filter: function (item) {
#             return item.id === e.node
#             },
#             returnType :'Array'
#             });
#             this.body.data.nodes.update({id: e.node, label : label_info[0].label_long, label_long : label_info[0].label});
#             }") %>% 
#   visEvents(blurNode  = "function(e){
#             var label_info = this.body.data.nodes.get({
#             fields: ['label', 'label_long'],
#             filter: function (item) {
#             return item.id === e.node
#             },
#             returnType :'Array'
#             });
#             this.body.data.nodes.update({id: e.node, label : label_info[0].label_long, label_long : label_info[0].label});
#   }")
  
  

