library(tidyverse)

countries = read_rds("data/countries.rds")

#Struktura grafu - ggplot2 zalozeny na grammar graphics
  #Grafy vytvarime po vrstvach
  #Scales - dimenze grafu (osa x, barva, velikost...)
  #Geoms - objekty reprezentujici data (sloupecek v bar plotu)
  #Theme - celkova tematika grafu (font, pozadi atd.)

ggplot(data = countries, 
       mapping = aes(x = hdi, y = life_exp) 
       ) + 
  geom_point() +
  theme(panel.background = element_rect(fill = "#ffb6c1"))

#Vizualizace kategorickych promennych (barplot)

countries |> 
  count(postsoviet) |> 
  ggplot(mapping = aes(x = postsoviet, y = n)) +
    geom_col()

countries |> 
  count(postsoviet) |> 
  mutate(p = n / sum(n)) |> 
  ggplot(mapping = aes(x = postsoviet, y = p)) +
    geom_col()

countries |> 
  count(postsoviet) |> 
  mutate(p = n / sum(n), p_label = round(p*100)) |> 
  ggplot(mapping = aes(x = postsoviet, y = p, label = p_label)) +
  geom_col() +
  geom_text(nudge_y = 0.067)

#Vice kategorickych promennych

countries |> 
  count(postsoviet, eu_member) |> 
  ggplot(mapping = aes(x = postsoviet, y = n, fill = eu_member)) +
  geom_col(position = "dodge") 

countries |> 
  count(postsoviet, eu_member) |> 
  ggplot(mapping = aes(x = postsoviet, y = n, fill = eu_member)) +
  geom_col(position = "fill") 

countries |> 
  count(postsoviet, eu_member) |> 
  ggplot(mapping = aes(x = postsoviet,
                       y = n,
                       fill = eu_member, 
                       label = n)) + 
    geom_col(position = "dodge") +
    geom_text(position = position_dodge(width = 1), vjust = -0.5)

countries |> 
  count(postsoviet, eu_member) |> 
  ggplot(mapping = aes(x = postsoviet, y = n, fill = eu_member, label = n)) +
  geom_col(position = "fill") +
  geom_text(position = position_fill(vjust = 0.5))

#Vizualizace numerickych promennych

countries |> 
  ggplot(mapping = aes(x = life_exp)) +
  geom_histogram()

countries |> 
  ggplot(mapping = aes(x = life_exp)) +
  geom_histogram(binwidth = 1, color = "white")

countries |> 
  ggplot(mapping = aes(y=life_exp)) +
  geom_boxplot()

#Vice numerickych promennych

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE)

#Procvicovani 
 # 1) Vztah mezi promennymi di_cat a postsoviet
 # 2) Popisky cetnosti 
 # 3) Vztah mezi uni_prc a poverty_risk s regresni primkou

countries |> 
  count(di_cat, postsoviet) |> 
  ggplot(mapping = aes(x = postsoviet, y = n, fill = di_cat, label = n)) +
  geom_col(position = "fill") +
  geom_text(positon = position_fill(vjust = 0.5))

countries |> 
  count(uni_prc, poverty_risk) |> 
  ggplot(mapping = aes(x = poverty_risk, y = uni_prc)) +
  geom_point() +
  geom_smooth(method = "lm")

#Vizualizace kombinovanych promennych 

countries |> 
  ggplot(mapping = aes(x = life_exp, y = postsoviet)) +
  geom_boxplot()

countries |> 
  ggplot(mapping = aes(x = life_exp, fill = postsoviet)) +
  geom_density()

countries |> 
  ggplot(mapping = aes(x = hdi, 
                       y = life_exp, 
                       color = postsoviet, 
                       shape = eu_member, 
                       size = dem_index, 
                       alpha = gdp)) +
  geom_point()

# Facety (minigrafy)

countries |> 
  ggplot(mapping = aes(x = hdi, y = life_exp)) +
  geom_point() +
  facet_wrap(~di_cat)



