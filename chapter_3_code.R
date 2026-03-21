# Checking our results

dogs_with_ground_truth <- readr::read_csv("dogs_with_ground_truth.csv")

View(dogs_with_ground_truth)

# Introduction to prompt engineering

library(ellmer)

dogs <- readr::read_csv("dogs_details.csv")

dog_chat <- chat_github()

dog_chat$chat("Briefly describe this dog: ", dogs$description[2])

dog_chat <- chat_github()
dog_chat$chat("Briefly describe this dog: ", dogs$description[2])

dog_chat <- chat_github()
dog_chat$chat("Briefly describe this dog: ", dogs$description[2])

# Adding role and context

dog_chat <- chat_github()

dog_chat$chat(
  "You are a dog adoption assistant helping people find dogs to adopt.  
The data contains a description of a dog available for adoption. 
You need to create a summary to help potential adopters decide if the dog 
is a good fit for them. Briefly describe this dog: ",
  dogs$description[2]
)

# Getting more specific

dog_chat <- chat_github()

dog_chat$chat(
  "You are a dog adoption assistant helping people find dogs to adopt. 
 The data contains a description of a dog available for adoption. You need to create 
 a summary to help potential adopters decide if the dog is a good fit for them. 
 Briefly describe this dog.

Include its name, a description in 35 words or fewer, and its likes and dislikes: ",
  dogs$description[2]
)


# Adding examples

dog_chat <- chat_github()

dog_chat$chat(
  "
You are a dog adoption assistant helping people find dogs to adopt. 
 The data contains a description of a dog available for adoption. 
 You need to create a summary to help potential adopters decide if 
 the dog is a good fit for them. Briefly describe this dog.

Include its name, a description in 35 words or fewer, and its likes and dislikes.

Output format: (name) is a (description) who (likes and dislikes)",
  dogs$description[2]
)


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
She likes toys and dislikes being left alone."

dog_chat$chat(prompt, dogs$description[2])

# Interpolation

dog_chat <- chat_github()

prompt <- interpolate_file(
  "dog_description_prompt.md",
  dog_description = dogs$description[2]
)

prompt

dog_chat$chat(prompt)

# Extracting multiple descriptions

prompts <- interpolate_file(
  "dog_description_prompt.md",
  dog_description = dogs$description
)

prompts[20]

dog_summaries <- parallel_chat_text(
  chat = chat_github(model = "openai/gpt-4o-mini"),
  prompts = as.list(prompts),
  rpm = 9,
  max_active = 1
)

dog_summaries[2]
