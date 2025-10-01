library(dplyr)
library(glue)
library(readxl)
library(purrr)
library(stringr)
library(reactable)
library(readr)
library(tidyr)


unir_tibbles <- function(...) {
  tibbles <- list(...)
  
  if (!all(sapply(tibbles, tibble::is_tibble))) {
    stop("Todos los argumentos deben ser tibbles.")
  }
  
  tibble_unido <- dplyr::bind_rows(tibbles)
  
  return(tibble_unido)
}


agregar_anio <- function(data, anio) {
  data <- data %>%
    dplyr::mutate(Año = anio) %>% 
    dplyr::relocate(Año, .before = dplyr::everything())
  return(data)
}