library(readxl)

datos <- read_excel("C:\\Users\\anggi\\OneDrive\\Escritorio\\Anshe_ING\\Análisis de datos\\PROYECTO_QUEZADA _ANSHELY\\RRHH.xlsx")

str(datos)

View(datos)

# Mostramos las primeras filas
head(datos)

# Mostramos cantidad de filas y columnas
dim(datos)

# Mostramos nombres de columnas
colnames(datos)

# Resumen general de datos
summary(datos)

# Verificamos valores nulos por columna
colSums(is.na(datos))

# Calculamos porcentaje de nulos
(colSums(is.na(datos)) / nrow(datos)) * 100
