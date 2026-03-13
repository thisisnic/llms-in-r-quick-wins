## Introduction to tools

library(ellmer)

chat <- chat_github()

chat$chat("What time is it?")

## Creating tools

get_time <- function() {
  Sys.time()
}

time_tool <- tool(
  get_time,
  description = "Get the current time"
)

chat <- chat_github()

chat$register_tool(time_tool)

chat$chat("what's the time?")

## Creating a tool for our dogs data

library(ellmer)

dogs <- readr::read_csv("dogs_extracted.csv")


sample_dog <- function() {
  dogs |>
    dplyr::slice_sample(n = 1)
}


sample_dog_tool <- tool(
  sample_dog,
  description = "Pick a random dog from the available dogs"
)


sample_dog_tool()


prompt <- "You are a dog adoption assistant; help the user to choose a dog to adopt"

dog_chat <- chat_github(system_prompt = prompt)

dog_chat$register_tool(sample_dog_tool)

live_console(dog_chat)


## Tools with parameters

library(ellmer)
library(dplyr)

dogs <- readr::read_csv("dogs_extracted.csv")

filter_dogs <- function(
  ages = c("Baby", "Young", "Adult", "Senior"),
  max_adoption_fee = Inf,
  other_dogs_ok = NULL
) {
  filtered <- dogs |>
    filter(
      age %in% ages,
      (adoption_fee < max_adoption_fee | is.na(adoption_fee))
    )

  if (!is.null(other_dogs_ok)) {
    filtered <- filtered |>
      filter(other_dogs == other_dogs_ok)
  }

  filtered
}


filter_dogs_tool <- tool(
  filter_dogs,
  description = "Filter list of dogs to create a smaller subset",
  arguments = list(
    ages = type_array(
      type_enum(
        values = c("Baby", "Young", "Adult", "Senior"),
        "Dog age"
      )
    ),
    max_adoption_fee = type_number("Maximum adoption fee"),
    other_dogs_ok = type_boolean("Can it be placed in a home with other dogs?")
  )
)

prompt <- "You are a dog adoption assistant; help the user to choose a dog to adopt"

dog_chat <- chat_github(system_prompt = prompt)

dog_chat$register_tool(filter_dogs_tool)

live_console(dog_chat)


## Improving tool performance

library(ellmer)

dogs <- readr::read_csv("dogs.csv")

filter_dogs <- function(
  ages = c("Baby", "Young", "Adult", "Senior"),
  max_adoption_fee = Inf,
  other_dogs_ok = NULL
) {
  filtered <- dogs |>
    dplyr::filter(age %in% ages, adoption_fee < max_adoption_fee)

  if (!is.null(other_dogs_ok)) {
    filtered <- filtered |>
      dplyr::filter(other_dogs == other_dogs_ok)
  }

  filtered
}

filter_dogs_tool <- tool(
  filter_dogs,
  description = "Filter list of dogs based on specific criteria. Returns a data frame with columns: name, breed, age, adoption_fee, other_dogs. Use this when the user has any preferences. Do not use if the user just wants to browse all dogs.",
  arguments = list(
    ages = type_array(
      type_enum(
        values = c("Baby", "Young", "Adult", "Senior"),
        "Dog age"
      )
    ),
    max_adoption_fee = type_number("Maximum adoption fee"),
    other_dogs_ok = type_boolean("Can it be placed in a home with other dogs?")
  )
)

prompt <- "You are a dog adoption assistant; help the user to choose a dog to adopt.

When presenting dogs to the user, summarise the key information in a friendly way.
If no dogs match the criteria, let the user know and suggest broadening their search."

dog_chat <- chat_github(system_prompt = prompt)
dog_chat$register_tool(filter_dogs_tool)

live_console(dog_chat)


## Running the chatbot with Shiny

library(ellmer)

dogs <- readr::read_csv("dogs_extracted.csv")

filter_dogs <- function(
  ages = c("Baby", "Young", "Adult", "Senior"),
  max_adoption_fee = Inf,
  other_dogs_ok = NULL
) {
  filtered <- dogs |>
    dplyr::filter(age %in% ages, adoption_fee < max_adoption_fee)

  if (!is.null(other_dogs_ok)) {
    filtered <- filtered |>
      dplyr::filter(other_dogs == other_dogs_ok)
  }

  filtered
}

filter_dogs_tool <- tool(
  filter_dogs,
  description = "Filter list of dogs based on specific criteria",
  arguments = list(
    ages = type_array(
      type_enum(
        values = c("Baby", "Young", "Adult", "Senior"),
        "Dog age"
      )
    ),
    max_adoption_fee = type_number("Maximum adoption fee"),
    other_dogs_ok = type_boolean("Can it be placed in a home with other dogs?")
  )
)

prompt <- "You are a dog adoption assistant; help the user to choose a dog to adopt.

You have access to a dog filter tool which you can use to get 
information about dogs which fit the user's criteria.

Before you call the tool, ask the user about their preferences, 
based on the fields you can filter on.

When you retrieve information about multiple dogs, ask the user 
questions to help narrow their choice.

Always present the information from the summary field verbatim to the user for consistent descriptions.
"

dog_chat <- chat_github(system_prompt = prompt)
dog_chat$register_tool(filter_dogs_tool)


live_browser(dog_chat)
