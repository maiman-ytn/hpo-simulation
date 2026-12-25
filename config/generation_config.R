
# =============================================================================
# Data-generation configuration
# HPO Monte Carlo simulation
# =============================================================================

generation_config <- list(

  out_dir = "sim_data",

  # Factorial design: 162 conditions
  relation = c("linear", "interaction", "basis"),
  n_con = c(3, 5, 7),
  n = c(100, 500, 1000),
  prevalence = c(0.50, 0.30, 0.10),
  auc = c(0.70, 0.80),

  # Data-generating parameters
  p_total = 10,
  n_inf = 6,
  rho = 0.30,

  # Replications per factorial condition
  n_round = 100,

  # Checkpoint / execution
  shard_id = 1,
  n_shards = 1,
  max_minutes = Inf
)

# Validate factorial design
expected_cells <- with(
  generation_config,
  length(relation) *
    length(n_con) *
    length(n) *
    length(prevalence) *
    length(auc)
)

stopifnot(expected_cells == 162L)

cat("Expected factorial conditions:", expected_cells, "\n")




