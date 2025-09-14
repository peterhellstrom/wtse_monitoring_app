install.packages("shinylive")
install.packages("httpuv")

pak::pak("posit-dev/r-shinylive")

library(shinylive)
library(httpuv)

shinylive::export(appdir = "../wtse_monitoring_app/", destdir = "docs")

httpuv::runStaticServer("docs")

# httpuv::runStaticServer("docs", port = 8008)

# https://peterhellstrom.github.io/wtse_monitoring_app/