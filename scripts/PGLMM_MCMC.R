library(MCMCglmm)
library(ape)
model <- MCMCglmm(
  y ~ method + env,
  random   = ~ animal + species + trait_id + pub,
  ginverse = list(animal = Ainv),
  data = dat,
  prior = prior,
  nitt = 13000,
  burnin = 3000,
  thin = 10,
  pr = TRUE   # ← ★★★ 就是这一行
)

sp <- "sp1"
EXi_post <- 
  model$Sol[, "(Intercept)"] +
  model$Sol[, paste0("animal.", sp)] +
  model$Sol[, paste0("species.", sp)]
