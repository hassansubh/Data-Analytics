install.packages("ggplot2")

library(ggplot2)

install.packages("palmerpenguins")

library(palmerpenguins)

View(penguins)

#Aesthetic function

ggplot(data=penguins) +geom_point(mapping = aes(x=flipper_len, y=body_mass,shape = species, colour = species, size = species))

ggplot(data=penguins) +geom_point(mapping = aes(x=flipper_len, y=body_mass, alpha = species))

ggplot(data=penguins) +geom_point(mapping = aes(x=flipper_len, y=body_mass),colour= "purple")


#Geometry Functions

ggplot(data=penguins) +geom_line(mapping = aes(x=flipper_len, y=body_mass))

ggplot(data=penguins) +geom_bar(mapping = aes(x=flipper_len))

ggplot(data=penguins) +geom_smooth(mapping = aes(x=flipper_len, y=body_mass))

ggplot(data=penguins) +geom_smooth(mapping = aes(x=flipper_len, y=body_mass, linetype = species))

ggplot(data=diamonds)+
  geom_bar(mapping = aes(x=cut))


ggplot(data=diamonds)+
  geom_bar(mapping = aes(x=cut, color = cut))


ggplot(data=diamonds)+
  geom_bar(mapping = aes(x=cut, fill = cut))

ggplot(data=diamonds)+
  geom_bar(mapping = aes(x=cut, fill = clarity))

# Facet Function

ggplot(data=penguins) +geom_point(mapping = aes(x=flipper_len, y=body_mass)) + facet_wrap(~species)

ggplot(data=penguins) +geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species)) + facet_wrap(~species)

ggplot(data=diamonds)+
  geom_bar(mapping = aes(x=color, fill = cut))+
  facet_wrap(~cut)

ggplot(data=penguins)+ geom_point(mapping = aes(x=flipper_len, y=body_mass))+ facet_grid(sex~species)

ggplot(data=penguins)+ geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species))+ facet_grid(sex~species)


# Practice with hotel_bookings

ggplot(data = hotel_bookings) +
  geom_bar(mapping = aes(x = distribution_channel))


ggplot(data = hotel_bookings) +
  geom_bar(mapping = aes(x = distribution_channel)) +
  facet_wrap(~deposit_type )

ggplot(data = hotel_bookings) +
  geom_bar(mapping = aes(x = distribution_channel)) +
  facet_wrap(~deposit_type) +
  theme(axis.text.x = element_text(angle = 45))

#

onlineta_city_hotels <- filter(hotel_bookings, 
                               (hotel=="City Hotel" & 
                                  hotel_bookings$market_segment=="Online TA"))

onlineta_city_hotels_v2 <- hotel_bookings %>%
  filter(hotel=="City Hotel") %>%
  filter(market_segment=="Online TA")



View(onlineta_city_hotels)

View(onlineta_city_hotels_v2)

library(tidyverse)

ggplot(data = onlineta_city_hotels) +
  geom_point(mapping = aes(x = lead_time, y = children))

# Labels ~ outside grid

ggplot(data=penguins)+
  geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species)) +
  labs(title = "Palmer Penguins: Flipper Mength vs. Body Mass")

ggplot(data=penguins)+
  geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species)) +
  labs(title = "Palmer Penguins: Flipper Length vs. Body Mass", subtitle = "Sample of Three Penguin Species",
    caption= "The palmer penguins data was collected  by Dr.Kristen Gorman")

# Annotation ~ inside grid

ggplot(data=penguins)+
  geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species)) +
  labs(title = "Palmer Penguins: Flipper Length vs. Body Mass", subtitle = "Sample of Three Penguin Species",
       caption= "The palmer penguins data was collected  by Dr.Kristen Gorman")+
  annotate("text", x=220,y=3500, label= "The Gentoos are the largest")

ggplot(data=penguins)+
  geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species)) +
  labs(title = "Palmer Penguins: Flipper Length vs. Body Mass", subtitle = "Sample of Three Penguin Species",
       caption= "The palmer penguins data was collected  by Dr.Kristen Gorman")+
  annotate("text", x=220,y=3500, label= "The Gentoos are the largest", colour= "purple", fontface="bold" , size=4.5, angle= 25)

# Variable

p <- ggplot(data=penguins)+
  geom_point(mapping = aes(x=flipper_len, y=body_mass, colour = species)) +
  labs(title = "Palmer Penguins: Flipper Length vs. Body Mass", subtitle = "Sample of Three Penguin Species",
       caption= "The palmer penguins data was collected  by Dr.Kristen Gorman")

p+annotate("text", x=220,y=3500, label= "The Gentoos are the largest", colour= "red", fontface="bold" , size=4.5, angle= 25)

ggsave("Three Penguins Speceis.png")