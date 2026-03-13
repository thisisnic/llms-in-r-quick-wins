# Dog adoption data

library(dplyr)
library(ellmer)

dogs <- readr::read_csv("dogs_extracted.csv")

# Show an example description
dogs |>
    slice(2) |>
    pull(description)






# What is structured output?



dog_chat <- chat_github()

dog_chat$chat("what is the name, age and breed of this dog?", dog_description)

dog_chat <- chat_github()
dog_chat$chat("what is the name, age and breed of this dog?", dog_description)









dog_chat <- chat_github()

dog_name <- type_string("The name of the dog")

dog_chat$chat_structured(dog_description, type = dog_name)








dog_chat <- chat_github()

dog_name <- type_string("The surname of the dog's previous owner", required = FALSE)

dog_chat$chat_structured(dog_description, type = dog_name)





dog_chat <- chat_github()

dog_name <- type_string("The surname of the dog's previous owner", required = FALSE)

dog_chat$chat_structured(dog_description, type = dog_name)






# Extracting other data types

# Setup for this lesson
library(ellmer)

dog_description <- "You can fill out an adoption application online on our official 
website.Harmony (formerly known as Hannah) is thought to be an Australian 
Shepard blend who comes to rescue with her siblings from Alabama.
 She is 6 weeks old on intake and approximately 5 pounds. Harmony is up to 
 date on vaccinations and will be spayed prior to placement in her forever home. 
 She is great with people of all ages and with other dogs. Playful and exuberantly 
 happy, Harmony would make the perfect companion for an active family. Running and 
 playing are her favorite things to do! If you would like to adopt Harmony, please 
 put your application in here: http://www.rescuedogsrocknyc.org"

dog_chat <- chat_github()

# Type specifications
dog_name <- type_string("The name of the dog", required = FALSE)
dog_breed <- type_string("Breed of the dog", required = FALSE)

adoption_fee <- type_number("Adoption fee", required = FALSE)
other_dogs <- type_boolean("If animal is recommended for a home with other dogs.", required = FALSE)
dog_age <- type_enum(values = c("Baby", "Young", "Adult", "Senior"), "Age of the dog", required = FALSE)

dog_chat$chat_structured(dog_description, type = dog_name)

dog_chat$chat_structured(dog_description, type = dog_breed)

dog_chat$chat_structured(dog_description, type = adoption_fee)

dog_chat$chat_structured(dog_description, type = other_dogs)

dog_chat$chat_structured(dog_description, type = dog_age)










# Extracting multiple attributes at once

library(ellmer)

dog_description <- "You can fill out an adoption application online on our official 
website.Harmony (formerly known as Hannah) is thought to be an Australian 
Shepard blend who comes to rescue with her siblings from Alabama.
 She is 6 weeks old on intake and approximately 5 pounds. Harmony is up to 
 date on vaccinations and will be spayed prior to placement in her forever home. 
 She is great with people of all ages and with other dogs. Playful and exuberantly 
 happy, Harmony would make the perfect companion for an active family. Running and 
 playing are her favorite things to do! If you would like to adopt Harmony, please 
 put your application in here: http://www.rescuedogsrocknyc.org"

# Type specifications
dog_name <- type_string("The name of the dog", required = FALSE)
dog_breed <- type_string("Breed of the dog", required = FALSE)
adoption_fee <- type_number("Adoption fee", required = FALSE)
other_dogs <- type_boolean("If animal is recommended for a home with other dogs.", required = FALSE)
dog_age <- type_enum(values = c("Baby", "Young", "Adult", "Senior"), "Age of the dog", required = FALSE)

dog_spec <- type_object(
  name = dog_name,
  breed = dog_breed,
  adoption_fee = adoption_fee,
  other_dogs = other_dogs,
  age = dog_age
)

dog_chat <- chat_github()
result <- dog_chat$chat_structured(dog_description, type = dog_spec)

result









# Extracting structured output from multiple inputs

?parallel_chat_structured


#







# Setup for this lesson
library(ellmer)

dogs <- readr::read_csv("dogs.csv")

# Type specifications
dog_name <- type_string("The name of the dog", required = FALSE)
dog_breed <- type_string("Breed of the dog", required = FALSE)
adoption_fee <- type_number("Adoption fee", required = FALSE)
other_dogs <- type_boolean("If animal is recommended for a home with other dogs.", required = FALSE)
dog_age <- type_enum(values = c("Baby", "Young", "Adult", "Senior"), "Age of the dog", required = FALSE)

dog_spec <- type_object(
  name = dog_name,
  breed = dog_breed,
  adoption_fee = adoption_fee,
  other_dogs = other_dogs,
  age = dog_age
)

# Extract from all rows
descriptions <- dogs$description[1:20]

result <- parallel_chat_structured(
  chat = chat_github(),
  prompts = as.list(descriptions),
  type = dog_spec
)

result

descriptions <- dogs$description










result <- parallel_chat_structured(
  chat = chat_openrouter("openai/gpt-4o"),
  prompts = as.list(dogs$description),
  type = dog_spec
)

result







