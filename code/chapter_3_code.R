library(ellmer)

convo <- chat("github/openai/gpt-4.1")

convo <- chat_github(model = "openai/gpt-4.1")

















## How did we do?


library(dplyr)
dogs_details <- readr::read_csv("dogs_details.csv")
dog_descriptions <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2019/2019-12-17/dog_descriptions.csv') |>
  transmute(id, actual_breed = breed_primary, actual_breed_2 = breed_secondary, actual_age = age, actual_other_dogs = env_dogs)


left_join(dogs_details, dog_descriptions) |>
  select(name, adoption_fee, breed, actual_breed, actual_breed_2,  age, actual_age,  actual_other_dogs, other_dogs) |>
  readr::write_csv("dogs_with_ground_truth.csv")





dogs_with_ground_truth <- readr::read_csv("dogs_with_ground_truth.csv")

View(dogs_with_ground_truth)









library(dplyr)
dogs <- readr::read_csv("dogs.csv")
dogs |> slice(18) |> pull(description)


















dogs |> slice(5) |> pull(description)










dogs |> slice(6) |> pull(description)











## Understanding prompt engineering

library(ellmer)

dogs <- readr::read_csv("dogs_details.csv")

dog_chat <- chat_github()

dog_chat$chat("Briefly describe this dog: ", dogs$description[2])










dog_chat <- chat_github()
dog_chat$chat("Briefly describe this dog: ", dogs$description[2])


dog_chat <- chat_github()
dog_chat$chat("Briefly describe this dog: ", dogs$description[2])





## Add context and a role




dog_chat <- chat_github()

dog_chat$chat("You are a dog adoption assistant helping people find dogs to adopt.  
The data contains a description of a dog available for adoption. 
You need to create a summary to help potential adopters decide if the dog 
is a good fit for them. Briefly describe this dog: ", dogs$description[2])





## Be specific




dog_chat <- chat_github()

dog_chat$chat("You are a dog adoption assistant helping people find dogs to adopt. 
 The data contains a description of a dog available for adoption. You need to create 
 a summary to help potential adopters decide if the dog is a good fit for them. 
 Briefly describe this dog.

Include its name, a description in 35 words or fewer, and its likes and dislikes: ", 
dogs$description[2])





library(ellmer)

dogs <- readr::read_csv("dogs.csv")

dog_chat <- chat_github()

dog_chat$chat("
You are a dog adoption assistant helping people find dogs to adopt. 
 The data contains a description of a dog available for adoption. 
 You need to create a summary to help potential adopters decide if 
 the dog is a good fit for them. Briefly describe this dog.

Include its name, a description in 35 words or fewer, and its likes and dislikes.

Output format: (name) is a (description) who (likes and dislikes)

", dogs$description[2])








dog_chat <- chat_github()

prompt <- "
You are a dog adoption assistant helping people find dogs to adopt.  
The data contains a description of a dog available for adoption. 
You need to create a summary to help potential adopters decide if the dog 
is a good fit for them. Briefly describe this dog.

Include its name, a description in 35 words or fewer, and its likes and dislikes.

Example:

[USER]: \"How sweet! Jasmine is a 6 month old Chihuahua/Dachshund mix (Chiweenie)
who presently weighs 22 pounds and will mature to about 35. Jasmine is a happy girl
who loves to have fun with people but is nervous of loud noises like fireworks. She
loves to be petted for as long as you have the
energy. This girl has a fine temperament and is just waiting for you to take her home.
 How 'bout it? (posted 7/5/19, ME)\"

[ASSISTANT]:
Jasmine is a 6-month-old Chiweenie (Chihuahua/Dachshund mix) who weighs 22 pounds.
She loves petting and human interaction, but dislikes loud noises.

[USER]: \"Meet Doja... Her owners are in their 80s with ailing heath, so we took her in.
  Doja is a 9 mth old Pit/Bulldog Mix. \nShes great with dogs & kids, not sure about cats.
  Loves loves loves toys!  Shes potty trained & crate trained, knows sit & come, walks
  good on leash & good in car. High energy but when she chills she wants to be around you.
  Some separation anxiety when left alone.\"

[ASSISTANT]:
Doja is a 9-month-old Pit/Bulldog Mix, with lots of energy and good with dogs and kids.
She likes toys and dislikes being left alone.
"

dog_chat$chat(prompt, dogs$description[2])















## Interpolation

library(ellmer)

dogs <- readr::read_csv("dogs.csv")

dog_chat <- chat_github()

prompt <- interpolate_file("dog_description_prompt.md", dog_description = dogs$description[2])

prompt

dog_chat$chat(prompt)





## Creating summaries of all of the dogs

prompts <- interpolate_file("dog_description_prompt.md", dog_description = dogs$description)

prompts[20]

dog_summaries <- parallel_chat_text(
  chat = chat_openrouter(model = "openai/gpt-4.1-mini"),
  prompts = as.list(prompts)
)

dog_summaries[2]


dogs






dogs <- dplyr::bind_cols(dogs, summary = dog_summaries)

deets <- readr::read_csv("dogs_details.csv")

deets$summary <- dog_summaries

readr::write_csv(deets, "dogs_extracted.csv")


