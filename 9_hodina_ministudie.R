library(tidyverse)
library(scales)
rawData = read_csv("data/covid.csv")

rawData |> 
  select(c("total_cases_per_million", "continent")) |> 
  filter(!is.na(total_cases_per_million), !is.na(continent)) |> 
  mutate(total_cases_per_million = total_cases_per_million/1000000) |> 
  ggplot(mapping = aes(x = continent, y = total_cases_per_million)) +
  geom_col(fill = "#64C4FF") +
  theme_minimal(paper = "white") +
  theme(panel.grid.major.y = element_line(linetype = "dashed",
                                          color = "black"),
        panel.grid.major.x = element_blank()) +
  labs(title = "Covid cases per million by continent",
       x = "Continent",
       y = "Cases in millions")

rawData |> 
  select(c("iso_code", "continent", "population_density", "total_cases_per_million", "total_deaths_per_million", "gdp_per_capita", "human_development_index")) |> 
  filter(continent == "Europe" | continent == "North America", !is.na(population_density)) |>
  ggplot(mapping = aes(x = total_cases_per_million, y = gdp_per_capita)) +
  geom_point()

rawData |> 
  select(c("iso_code", "total_deaths_per_million", "stringency_index", "people_vaccinated_per_hundred", "continent", "population_density", "total_cases_per_million", "total_deaths_per_million", "gdp_per_capita", "human_development_index")) |> 
  filter(continent == "Europe" | continent == "North America" | continent == "Asia", !is.na(population_density)) |>
  ggplot(mapping = aes(x = people_vaccinated_per_hundred, y = total_deaths_per_million)) +
  geom_point()

rawData |> 
  ggplot(mapping = aes(x = human_development_index, y = people_vaccinated_per_hundred)) +
  geom_point() +
  geom_smooth(se = FALSE)

rawData |> 
  filter(location %in% c("Europe", "North America", "Asia", "Africa", "South America", "Oceania")) |> 
  ggplot(mapping = aes(x = location, y = people_vaccinated_per_hundred)) +
  geom_col()



