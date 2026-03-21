# Chat funcntions

library(ellmer)

convo <- chat("github/openai/gpt-4.1")

convo <- chat_github(model = "openai/gpt-4.1")


# Meet the dogs

library(dplyr)

dogs <- readr::read_csv("dogs.csv")

dogs |>
  slice(2) |>
  pull(description)


# Extracting a name

dog_description <- "You can fill out an adoption application online on our 
official website.Harmony (formerly known as Hannah) is thought to be an Australian 
Shepard blend who comes to rescue with her siblings from Alabama. She is 6 weeks old
 on intake and approximately 5 pounds. Harmony is up to date on vaccinations and will 
 be spayed prior to placement in her forever home. She is great with people of all 
 ages and with other dogs. Playful and exuberantly happy, Harmony would make the 
 perfect companion for an active family. Running and playing are her favorite things 
 to do! If you would like to adopt Harmony, please put your application in 
 here: http://www.rescuedogsrocknyc.org"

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

# Extracting other attributes

dog_chat <- chat_github()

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


# Extracting multiple attributes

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

# Learning about multiple dogs

?parallel_chat_structured

descriptions <- dogs$description[1:5]

result <- parallel_chat_structured(
  chat = chat_github(model = "openai/gpt-4o-mini"),
  prompts = as.list(descriptions),
  type = dog_spec
)

result


result <- parallel_chat_structured(
  chat = chat_github(model = "openai/gpt-4.1-mini"),
  prompts = as.list(descriptions),
  type = dog_spec,
  max_active = 1,
  rpm = 5
)

dogs_details <- dplyr::bind_cols(dogs, result)

