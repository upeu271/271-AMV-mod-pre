# S4 - Clustering jerárquico y k-means
library(tidyverse); library(factoextra); library(cluster)

dat <- read_csv("datos-ejemplo/cafe_productores_pca.csv")
scores <- dat |> select(PC1, PC2)

# Jerárquico
d  <- dist(scores)
hw <- hclust(d, method = "ward.D2")
hc <- hclust(d, method = "complete")
fviz_dend(hw, k = 3, rect = TRUE, show_labels = FALSE)
cor(d, cophenetic(hw)); cor(d, cophenetic(hc))
grupo_h <- cutree(hw, k = 3)

# k-means: elección de k
fviz_nbclust(scores, kmeans, method = "wss")
fviz_nbclust(scores, kmeans, method = "silhouette")
set.seed(123)
km <- kmeans(scores, centers = 3, nstart = 25)
mean(silhouette(km$cluster, d)[, 3])
table(km$cluster, grupo_h)

# Perfil de grupos
dat$grupo <- factor(km$cluster)
dat |> group_by(grupo) |>
  summarise(n = n(), across(where(is.numeric), \(x) mean(x)), .groups = "drop") |>
  print(width = Inf)
fviz_cluster(km, data = scores)
