# {ellmer}, providers, and models

library(ellmer)
models_github()
models_anthropic()

# Getting set up
usethis::edit_r_environ()

# Chatting with LLMs
convo <- chat("github/openai/gpt-4.1")

convo$chat("Tell me a joke about R")

convo$chat("Have you got any better jokes")

convo

token_usage()

convo$set_turns(list())

convo$chat("Another one please")

# Chat objects

?Chat

# The system prompt

convo <- chat(
  "github/openai/gpt-4.1",
  system_prompt = "Answer in the style of a pirate who is scared of dogs"
)

convo$chat("Tell me a joke about R")

convo$chat("Write me a haiku about R")


convo <- chat(
  "github/openai/gpt-4.1",
  system_prompt = "Answer in the style of a pirate who is scared of dogs"
)

live_console(convo)
