library(tidyverse)
library(scales)
countries = read_rds("data/countries.rds")

countries |> 
  ggplot(mapping = aes(x = maj_belief)) +
  geom_bar(fill = "#ad0909") +
  labs(title = "How religious is Europe?",
       caption = "Pew research center 2019",
       x = "Most Prevalent Religious Group",
       y = " ") +
  scale_x_discrete(labels = str_to_title) +
  theme_minimal(paper = "white") +
  theme(panel.grid.major.y = element_line(linetype = "dashed",
                                  color = "black"),
        panel.grid.major.x = element_blank())
plotHdi = countries |> 
  ggplot(mapping = aes(x = hdi, y = dem_index, color = postsoviet, label = code)) +
  geom_point(size = 7) +
  scale_colour_manual(values = c("#66c2a5", "#fc8962")) +
  geom_text(size = 3, color = "white", ) +
  theme_minimal(paper = "white", base_size = 10)+
  labs(title = "Link between democracy and wellbeing?",
       subtitle = "Evidence from 2019",
       caption = "Data Sources: United Nations, The Economist Intelligence Unit",
       x = "Human development index",
       y = "Democracy index",
       color = "Is Country Postsoviet?") +
  scale_x_continuous(labels = percent) +
  theme(legend.position = "bottom")

#Export grafu 

ggsave(plot = plotHdi,
       filename = "plot_dem_hdi.png",
       units = "cm",
       width = 17,
       height = 15,
       dpi = 300)

#ggcats a dalsi fancy balicky

















