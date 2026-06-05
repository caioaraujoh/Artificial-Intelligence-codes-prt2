# Install necessary package if not already installed:
# Install.packages("rgl")
# install.packages("scatterplot3d")

# Load libraries 
if(!require(rgl)) install.packages("rgl")
if(!require(scatterplot3d)) install.packages("scatterplot3d")
library(rgl)
library(scatterplot3d)

# 1. Generate a 3D example dataset 
set.seed(123) # For reproducibility
# Create a matrix of 100 observations with 3 variables (x, y, z)
data <- matrix(rnorm(300), ncol = 3)
colnames(data) <- c("x", "y", "z")
# Introduce some structure to make clusters apparent
data_3d[1:50, ] <- data_3d[1:50, ] + 5
data_3d[51:100, ] <- data_3d[51:100, ] - 5

# Convert to a data frame for easier handling 
df_3d <- as.data.frame(data_3d)

# 2. Perform K-means clustering 
k <- 3 # Define the number of cluesters
kmeans_result <- kmeans(df_3d, centers = k, nstart = 25)

# Add the cluster assigment to the data frame 
df_3d$cluster <- as.factor(kmeans_result$cluster)

# 3. Visualize the clusters in 3D 

# Option A: Interactive 3D plot using rgl (recommended)
# This will open an intecctive window you can rotate and zoom
plot_3d(df_3d$x, df_3d$y, df_3d$z,
        col = df_3d$cluster, # Color points by cluster
        size = 5, 
        type = "s", # 's' for spheres
        xlab = "X-axis", ylab = "Y-axis", zlab = "Z-axis",
        main = "3D K-means Clustering")

# Add cluster centers (centroids) to the plot
centers <- as.data.frame(kmeans_result$centers)
with(centers, spheres3d(x, y, z, radius = 0.5, color = 1:k, alpha = 0.8))

# Option B: Static 3D plot using scatterplot3d
scatterplot3d(df_3d$x, df_3d$y, df_3d$z,
                  color = as.numeric(df_3d$cluster), 
                  main = "3D K-Means Cluestering Results", 
                  xlab = "X-axis", ylab = "Y-axis", zlab = "Z-axis",
                  pch = 19)

# Add centers to the static plot
s3d <- scatterplot3d(df_3d$x, df_3d$y, df_3d$z, type = "n") # Use "n" to just get coordinates system
s3d$points3d(centers$x, centers$y, centers$z, col = 1:k, pch = 8, cex = 2) # phc 8 is a star symbol