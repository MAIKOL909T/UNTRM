
# excel -------------------------------------------------------------------
library(readxl)
BD <- read_excel("git/UNTRM/LA MOLINA 2014 POTATO WUE (FB).xlsx", 
                 sheet = "fb")
View(BD)

# Google sheets -----------------------------------------------------------
library(googlesheets4)

url <- ("https://docs.google.com/spreadsheets/d/15r7ZwcZZHbEgltlF6gSFvCTFA-CFzVBWwg3mFlRyKPs/edit?gid=1263018298#gid=1263018298")
gs <- url %>% as_sheets_id()


datos <- gs %>% range_read(sheet = "fb")
str(datos)

#> tubdw = u + R + G + R*G + B + e

modelo <- aov(lfa ~ riego + geno + riego*geno + bloque, data = datos)
anova(modelo)

# convertir factor 
library(tidyverse)
library(googlesheets4)

# Leer los datos desde la hoja de Google
datos_gs <- url %>%
  as_sheets_id() %>%
  range_read(sheet = "fb") %>%
  mutate(
    across(c(riego, geno, bloque), as.factor)  # Convertir columnas a factor
  )
str(datos)

