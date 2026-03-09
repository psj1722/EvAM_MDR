library(ape)
library(BactDating)
library(coda)

# Read tree file and Load initial data
t=read.tree('outfile2.nwk')
load('isolation_date_3.RData')
t$edge.length=t$edge.length*19918
rooted=initRoot(t,d)
res1=bactdate(rooted,d,nbIts=1e7)
mcmc <- as.mcmc.resBactDating(res1)
a <- effectiveSize(mcmc)

# Loop Optimization Process

best_res <- res1
best_a1 <- a
best_tree_file <- 'outfile_best.nwk'
ttip <- t$tip

max_iterations <- 100
iteration <- 1

while (iteration <= max_iterations) {
  rooted <- initRoot(t, d)
  res2 <- bactdate(rooted, d, nbIts = 1e5)
  mcmc <- as.mcmc.resBactDating(res2)
  a1 <- effectiveSize(mcmc)
  iteration <- iteration+1
  if (a1[1] > best_a1[1] && a1[2] >= 100 && a1[3] >= 100){
    best_res <- res2
    best_a1 <- a1
    write.tree(res2$tree, file = best_tree_file)
    t <- read.tree(best_tree_file)
    ttip1 <- t$tip
    index_match <- match(ttip1, ttip)
    d1 <- d[index_match]
    d <- d1
  }
}

save(best_res, file = "BactDating_best_res.RData")
