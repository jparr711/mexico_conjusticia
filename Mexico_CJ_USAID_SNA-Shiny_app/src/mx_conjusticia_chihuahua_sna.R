library(readstata13)
library(tidyverse)
library(magrittr)
library(igraph)
library(xlsx)
library(RColorBrewer)
library(ggstatsplot)
library(sjPlot)
library(psych)
library(broom)
library(timeSeries)
library(data.table)
library(ggplot2)
library(sjmisc)
library(expss) 
library(lubridate)
library(scales)
library(corrplot)
library(MASS)
library(reshape2)
library(ggridges)
library(grid)
library(ggrepel)
library(countrycode)
library(WDI)
library(visNetwork)
library(ggthemes)
library(directlabels)
library(fuzzyjoin)
library(vtable)
library(haven)
library(lme4)
library(brms)
library(acled.api)
library(tseries)
library(sf)
library(xts)
library(GGally)
library(MLmetrics)
library(pROC)
library(glmnet)
library(caret)
library(Metrics)
library(yardstick)
library(gbm)
library(nnet)
library(themis)
library(randomForest)
require(tidymodels)
require(tidyposterior)
require(tsibble)  #tsibble for time series based on tidy principles
require(fable)  #for forecasting based on tidy principles
require(ggfortify)  #for plotting timeseries
require(forecast)  #for forecast function
library(fpp2)
require(chron)
require(zoo)
require(lmtest)
require(TTR)  #for smoothing the time series
library(KoboconnectR)


### load SURVEY DATA from Collect ####

get_kobo_token(url="collect.dai.com", uname="jparr", pwd="C1l2e3o4k5i6m7!")
KoboconnectR::kobotools_api(url="collect.dai.com", simplified=T, uname="jparr", pwd="C1l2e3o4k5i6m7!")

# coahuila

coahuila_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", uname="jparr", pwd="C1l2e3o4k5i6m7!",
                                              assetid="aR8xm2iL2oThpiKof7HipS", 
                                              # all="false",
                                              lang = "_default",
                                              hierarchy="false", 
                                              # include_grp="true",
                                              grp_sep="/") # Create export

cols_vector <- c('q_1', 'q_2', 'q_3', 'q_5a', 'q_6a', 'q_7a', 'q_8a', 
                 'q_10d1', 'q_10d2', 'q_10d3', 'q_10d4', 'q_10d5')

# clean accents and characters
for (col in cols_vector){
  Encoding(coahuila_df[[col]]) <- "UTF-8"
  print(col)
}

# chihuahua
chihuahua_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
                                               uname="jparr", 
                                               pwd="C1l2e3o4k5i6m7!",
                                               assetid="aaVKvhpfwdUNuNanTFMSUx", 
                                               all="false", lang="_default",
                                               hierarchy="false", 
                                               include_grp="true",
                                               grp_sep="/",
                                               fsep=";",
                                               multi_sel="both", media_url="true", fields=NULL, 
                                               sub_ids=NULL, sleep=2) # Create export


# clean accents and characters
for (col in cols_vector){
  Encoding(chihuahua_df[[col]]) <- "UTF-8"
  print(col)
}

# hidalgo
hidalgo_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
                                             uname="jparr", 
                                             pwd="C1l2e3o4k5i6m7!",
                                             assetid="aFg6bVMG643SZqqQk9XNav", 
                                             all="false", lang="_default",
                                             hierarchy="false", 
                                             include_grp="true",
                                             grp_sep="/",
                                             fsep=";",
                                             multi_sel="both", media_url="true", fields=NULL, 
                                             sub_ids=NULL, sleep=2) # Create export


# clean accents and characters
for (col in cols_vector){
  Encoding(hidalgo_df[[col]]) <- "UTF-8"
  print(col)
}



# slp
slp_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
                                         uname="jparr", 
                                         pwd="C1l2e3o4k5i6m7!",
                                         assetid="aByZcUQxxpTm5uCgVNDzXw", 
                                         all="false", lang="_default",
                                         hierarchy="false", 
                                         include_grp="true",
                                         grp_sep="/",
                                         fsep=";",
                                         multi_sel="both", media_url="true", fields=NULL, 
                                         sub_ids=NULL, sleep=2) # Create export


# clean accents and characters
for (col in cols_vector){
  Encoding(slp_df[[col]]) <- "UTF-8"
  print(col)
}


# zacatecas
zacatecas_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
                                               uname="jparr", 
                                               pwd="C1l2e3o4k5i6m7!",
                                               assetid="afVFibdp7rSKvN3ZztsjjK", 
                                               all="false", lang="_default",
                                               hierarchy="false", 
                                               include_grp="true",
                                               grp_sep="/",
                                               fsep=";",
                                               multi_sel="both", media_url="true", fields=NULL, 
                                               sub_ids=NULL, sleep=2) # Create export


# clean accents and characters
for (col in cols_vector){
  Encoding(zacatecas_df[[col]]) <- "UTF-8"
  print(col)
}
# sonora
sonora_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
                                            uname="jparr", 
                                            pwd="C1l2e3o4k5i6m7!",
                                            assetid="aQJ9i4kMDVCxiryYkLBueo", 
                                            all="false", lang="_default",
                                            hierarchy="false", 
                                            include_grp="true",
                                            grp_sep="/",
                                            fsep=";",
                                            multi_sel="both", media_url="true", fields=NULL, 
                                            sub_ids=NULL, sleep=2) # Create export


# clean accents and characters
for (col in cols_vector){
  Encoding(sonora_df[[col]]) <- "UTF-8"
  print(col)
}
# nayarit
nayarit_df <- KoboconnectR::kobo_df_download(url="collect.dai.com", 
                                             uname="jparr", 
                                             pwd="C1l2e3o4k5i6m7!",
                                             assetid="aktbVv3pLiqY9nzaf2Bjwa", 
                                             all="false", lang="_default",
                                             hierarchy="false", 
                                             include_grp="true",
                                             grp_sep="/",
                                             fsep=";",
                                             multi_sel="both", media_url="true", fields=NULL, 
                                             sub_ids=NULL, sleep=2) # Create export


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

chihuahua_frame <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 1)
coahuila_frame  <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 2)
hidalgo_frame   <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 3)
nayarit_frame   <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 4)
slp_frame       <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 5)
sonora_frame    <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 6)
zacatecas_frame <- readxl::read_excel("Encuesta_SNA-Seguimiento_Organizaciones REV.xlsx", sheet = 7)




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



chihuahua_orgs <-  readxl::read_excel("aaVKvhpfwdUNuNanTFMSUx.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
coahuila_orgs  <-  readxl::read_excel("aR8xm2iL2oThpiKof7HipS.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
hidalgo_orgs   <-  readxl::read_excel("aFg6bVMG643SZqqQk9XNav.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
nayarit_orgs   <-  readxl::read_excel("aktbVv3pLiqY9nzaf2Bjwa.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
slp_orgs       <-  readxl::read_excel("aByZcUQxxpTm5uCgVNDzXw.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")
sonora_orgs    <-  readxl::read_excel("aQJ9i4kMDVCxiryYkLBueo.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25") 
zacatecas_orgs <-  readxl::read_excel("afVFibdp7rSKvN3ZztsjjK.xlsx", sheet = 2) %>% dplyr::filter(list_name %in% "cy9in25")


#### example - Chihuahua

chihuahua_sna <- appdfs[[1]]

# access to information

Encoding(chihuahua_frame$Organizacion) <- "UTF-8"
Encoding(chihuahua_orgs$`label::Español (es)`) <- "UTF-8"

chihuahua_sna_ati <- 
  chihuahua_sna %>%
  dplyr::select(Organizacion, Type, q_5) %>%
  dplyr::filter(!is.na(q_5)) %>%
  tidyr::separate_rows(q_5, sep = " ") %>%
  left_join(., chihuahua_orgs, by = c("q_5" = "name") ) %>%
  dplyr::mutate(`label::Español (es)` = ifelse(`label::Español (es)` == "CEDHM", "CEDEHM", `label::Español (es)`),
                `label::Español (es)` = ifelse(`label::Español (es)` == "Colegio de Abogados"|`label::Español (es)` == "Barra y Colegio de Abogados", 
                                               "Barra Mexica, Colegio de abogados", `label::Español (es)`),
                `label::Español (es)` = ifelse(`label::Español (es)` == "Colegio de Abogados", "Barra Mexica, Colegio de abogados", `label::Español (es)`),
                `label::Español (es)` = ifelse(`label::Español (es)` == "Universidad Autónoma de Ciudad Juárez (UACJ)", "Universidad Autónoma de Ciudad Juárez (UACJ)", `label::Español (es)`)
  ) %>%
  dplyr::left_join(., chihuahua_frame, by = c("label::Español (es)" = "Organizacion")) %>%
  dplyr::select(Organizacion, Type.x, `label::Español (es)`, Type.y) %>%
  magrittr::set_names(c("org_resp", "org_resp_type", "org_sel", "org_sel_type"))

chihuahua_sna_ati <- 
  chihuahua_sna_ati %>%
  dplyr::mutate(org_sel_type = ifelse(org_sel == "Universidad Autónoma de Ciudad Juárez (UACJ)", "Academico", org_sel_type))

chihuahua_nodes <- 
  chihuahua_sna_ati %>%
  dplyr::select(org_sel, org_resp) %>%
  stack() %>%
  dplyr::left_join(., chihuahua_frame[, c(1,2)], by = c("values" = "Organizacion")) %>%
  dplyr::mutate(Type = ifelse(values == "Universidad Autónoma de Ciudad Juárez (UACJ)", "Academico", Type)) %>%
  dplyr::distinct(values, .keep_all = T) %>%
  dplyr::select(values, Type) %>%
  as.data.frame()


g <- graph_from_data_frame(chihuahua_sna_ati[, c(1, 3)], directed = T, vertices = chihuahua_nodes$values)

g

# eigenvector centrality
g.ec <- eigen_centrality(g)
which.max(g.ec$vector)


# network density
# Get density of a graph
g.gd <- edge_density(g)
g.gd
# Get the diameter of the graph g
diameter(g, directed = T)

# Get the average path length of the graph 
g.apl <- mean_distance(g, directed = T)
g.apl

# It is also possible to determine the number of triangles a single vertex is part of a.k.a. their local transitivity. 
# It is computed by dividing the actual number of closed triangles the node is a part of by the total possible triangles 
# it could be a part of.
# Show all triangles in the network.
matrix(triangles(g), nrow = 3)


count_triangles(g, vids='FICOSEC')
count_triangles(g, vids='CEDEHM')


# Calculate  the global transitivity of the network.
g.tr <- transitivity(g)
g.tr

# Calculate the local transitivity for vertex FICOSEC.
transitivity(g, vids='FICOSEC', type = "local")

### assortativity
# set org type as attribute to analyze
g <- set_vertex_attr(g, "org_type", value = chihuahua_frame$Type)

# Convert the org attribute into a numeric value
values <- as.numeric(factor(V(g)$org_type))


# Assortativity measures how likely vertices are to connect to others based on some common attributes. 
# The assortativity value spans from -1 to +1. An assortativity value of 0 indicates no overall pattern of preference 
# for individuals of the same category. An assortativity of +1 indicates that individuals only attach to individuals 
# of the same category, while an assortativity of -1 indicates that individuals do not possess links with individuals 
# of other categories. 
# Calculate the assortativity of the network based on the organization type
assortativity(g, values)

# Calculate the assortativity degree of the network - do central nodes associate more with other central nodes?
assortativity.degree(g, directed = T)

# fast-greedy community detection
# Perform edge-betweenness community detection on network graph
gc = edge.betweenness.community(g)

# Determine sizes of each community
sizes(gc)

# Homophily - birds of a feather flock together. if nodes with similar characteristics in a graph tend to stick together. Whether a graph is homophilic or not is determined by computing three measures: connectance, dyadicity, and heteroplicity.

# Connectance. It measures the strength of the connections between the elements of a network. 
# In statistical terms, it represents the average probability that two vertices are connected.
p <- (2*gsize(g))/(gorder(g)*(gorder(g) -1))
p
# Dyadicity - is the connectedness between nodes with the same label compared to what is expected in a random configuration
# of the network.
# It is computed by dividing the actual number of same label edges divided by the expected number of same label edges.
# When dyadicity is higher than 1, then  it is said that that community is dyadic, that means that the nodes with that 
# propriety tend to connect with each other. If it is lower than 1, then it is said that the propriety is anti-dyadic 
# and that vertices without that property tend to connect. If the dyadicity is close to 1, 
# then the connection distribution is random.

# Need to calculate for each org type.

# Count the number of nodes for each org type
Nodes_ONG <- sum(chihuahua_nodes$Type == "ONG")
Nodes_SP  <- sum(chihuahua_nodes$Type == "Sect Priv")
Nodes_Gob <- sum(chihuahua_nodes$Type == "Gobierno")
Nodes_Acd <- sum(chihuahua_nodes$Type == "Academico")

# Export the following_network edges as a dataframe object
edges<- chihuahua_sna_ati

# Count the number of edges between nodes belonging to the same org type
Edges_ONG <- sum(edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "ONG")
Edges_SP <- sum( edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "Sect Priv")
Edges_Gob <- sum(edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "Gobierno")
Edges_Acd <- sum(edges$org_resp_type == edges$org_sel_type & edges$org_sel_type == "Academico")

# Compute expected dyadicity by ORG TYPE
ExpectedDyad_ONG <- ((Nodes_ONG * (Nodes_ONG - 1))/2) * p
ExpectedDyad_SP  <- ((Nodes_SP  * (Nodes_SP  - 1))/2) * p
ExpectedDyad_Gob <- ((Nodes_Gob * (Nodes_Gob - 1))/2) * p
ExpectedDyad_Acd <- ((Nodes_Acd * (Nodes_Acd - 1))/2) * p

# Compute dyadicity by ORG TYPE
Dyad_ONG <- Edges_ONG/ExpectedDyad_ONG
Dyad_SP  <- Edges_SP /ExpectedDyad_SP 
Dyad_Gob <- Edges_Gob/ExpectedDyad_Gob
Dyad_Acd <- Edges_Acd/ExpectedDyad_Acd


Dyad_ONG
Dyad_SP 
Dyad_Gob
Dyad_Acd



farthest_vertices(g)

# individual metrics - indegree, eigenvector centrality, betweenness
chihuahua_nodes$indegree <- igraph::degree(g, mode = "in")

chihuahua_nodes$eigen <- igraph::eigen_centrality(g, directed = TRUE)$vector

chihuahua_nodes$betweenness<-betweenness(g, directed = TRUE, normalized = TRUE)

ggplot(data=chihuahua_nodes, aes(x=Type, y=indegree,
                                 color=Type)) +
  geom_boxplot() +
  labs(title="Boxplot of indegree by organization type",
       x="Org Type", y="In-degree")

ggplot(chihuahua_nodes, mapping=aes(x=eigen, y=indegree)) +
  geom_smooth() 

ggplot(chihuahua_nodes, mapping=aes(x=betweenness, y=indegree)) +
  #  geom_point() +
  geom_smooth()

g1 <- toVisNetworkData(g)

g1$nodes$group <- chihuahua_nodes$Type
g1$nodes$indegree <- chihuahua_nodes$indegree
g1$nodes$eigen <- chihuahua_nodes$eigen
g1$nodes$betweenness <- chihuahua_nodes$betweenness
g1$nodes$value <- g1$nodes$indegree

g1$nodes <-
  g1$nodes %>%
  dplyr::mutate(color = case_when(group == "ONG" ~ "#e41a1c",
                                  group == "Gobierno" ~ "#377eb8",
                                  group == "Academico" ~ "#4daf4a",
                                  group == "Sect Priv" ~ "#984ea3"),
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



