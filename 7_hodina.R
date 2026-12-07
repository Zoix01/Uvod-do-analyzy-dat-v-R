#7. Hodina R 

# Vzhled Grafu
library(tidyverse)
library(scales)
countries = read_rds("data/countries.rds")

dem_countries = countries |> 
  count(di_cat) |> 
  filter(di_cat != "") |> 
  mutate(p = n / sum(n), 
         di_cat = fct_relevel(di_cat, 
                              "Full democracy",
                              "Flawed democracy",
                              "Hybrid regime")) |> 
  view()

 # ## Barvy
dem_countries |> 
  ggplot(mapping = aes(x = di_cat, y = p)) +
  geom_col(fill = "blue",
           color = "black")

dem_countries |> 
  ggplot(mapping = aes(x = di_cat, y = p)) +
  geom_col(fill = "#003567")

library(RColorBrewer)
display.brewer.all()

dem_countries |> 
  ggplot(mapping = aes(x = di_cat, y = p, fill = di_cat)) +
  geom_col() +
  scale_fill_brewer(palette = "RdYlGn")

dem_countries |> 
  ggplot(mapping = aes(x = di_cat, y = p, fill = di_cat)) +
  geom_col() +
  scale_fill_manual(values = c("blue", "yellow", "red"))

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp, color = poverty_risk)) +
  geom_point() +
  scale_color_gradient2(low = "#000000", high = "#FFFFFF", mid = "yellow", midpoint = 0.3)

# ## Tvar

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp)) +
  geom_point(shape = 5)

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp, shape = di_cat)) +
  geom_point(size = 4, alpha = 0.5)

#Formatovani os

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp)) +
  geom_point() +
  scale_x_continuous(limits = c(0.5, 1),
                     breaks = c(0.5, 0.75, 1),
                     labels = percent_format()) +
  scale_y_continuous(labels = number_format(suffix = " ys"))

dem_countries |> 
  ggplot(mapping = aes(x = di_cat, y = p)) +
  geom_col() +
  scale_x_discrete(labels = str_to_upper)

# Popisky 

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp, color = poverty_risk)) +
  geom_point() +
  labs(title = "Do people live longer in developed countries?",
       subtitle = "HDI vs Life Expectancy",
       caption = "Data source: Eurostat 2018",
       x = "HDI (2018)",
       color = "Poverty risk 2017")

# Celkova tematika

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp)) +
  geom_point() +
  geom_smooth(se = FALSE) +
  theme_minimal(paper = "cornsilk",
                ink = "grey30",
                accent = "tomato") 

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp, color = postsoviet)) +
  geom_point() +
  geom_smooth(se = FALSE) +
  theme_minimal(paper = "cornsilk",
                ink = "grey30",
                accent = "tomato",
                base_family = "calibri") +
  theme(legend.position = c(0.8, 0.2))

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp, color = postsoviet)) +
  geom_point() +
  geom_smooth(se = FALSE) +
  theme_minimal(paper = "cornsilk",
                ink = "grey30",
                accent = "tomato") +
  theme(legend.position = c(0.8, 0.2),
        panel.grid.minor = element_blank(),
        panel.grid.major = element_line(linetype = "dashed",
                                       color = "black"))

install.packages("systemfonts")

