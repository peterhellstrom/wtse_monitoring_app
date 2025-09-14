install.packages("shinylive")
install.packages("httpuv")

pak::pak("posit-dev/r-shinylive")

library(shinylive)
library(httpuv)
library(devtools)

shinylive::export(appdir = "../wtse_monitoring_app/", destdir = "docs")

httpuv::runStaticServer("docs")

# httpuv::runStaticServer("docs", port = 8008)

use_git_config(
  user.name = "peterhellstrom",
  user.email = "peter.hellstrom@nrm.se"
)

usethis::use_git()
usethis::use_github()

usethis::create_github_token()

# https://peterhellstrom.github.io/wtse_monitoring_app/