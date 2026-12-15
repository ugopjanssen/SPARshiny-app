# Hosted version of the SPARshiny app (https://github.com/ugopjanssen/SPARshiny)

# torch needs its own files the first time it runs on a new server.
# Install them in a separate R process, so torch finds them when it loads below.
callr::r(function() {
  if (!torch::torch_is_installed()) torch::install_torch()
})

library(SPARshiny)
options(SPARshiny.max_mb = 3000)   # stay under the server's 4 GB memory limit

run_app(launch.browser = FALSE)