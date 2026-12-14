# S3 - Análisis de componentes principales y análisis factorial
library(tidyverse); library(psych); library(factoextra)

limpio <- read_csv("datos-ejemplo/cafe_productores_limpio.csv")
num <- limpio |> select(where(is.numeric), -id, -acceso_credito, -costo_ha_soles)

# Adecuación
cortest.bartlett(cor(num), n = nrow(num))
KMO(num)

# PCA y verificación algebraica
pca <- prcomp(num, scale. = TRUE)
summary(pca)
eigen(cor(num))$values          # coinciden con pca$sdev^2
pca$sdev^2
fviz_eig(pca, addlabels = TRUE)
fviz_pca_biplot(pca, repel = TRUE)
fviz_pca_var(pca, col.var = "contrib")

# Modelo factorial ortogonal con rotación varimax
fa_res <- fa(num, nfactors = 2, rotate = "varimax", fm = "ml")
print(fa_res$loadings, cutoff = 0.4)
fa_res$communality

# Puntuaciones para la S4
limpio_pc <- bind_cols(limpio, as_tibble(pca$x[, 1:2]))
write_csv(limpio_pc, "datos-ejemplo/cafe_productores_pca.csv")
