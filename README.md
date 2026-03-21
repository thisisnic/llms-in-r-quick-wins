# LLMs in R: Quick Wins

![LLMs in R Quick Wins](images/llms-in-r-quick-wins.png)

Code and datasets for the [LLMs in R: Quick Wins](https://www.aifordatapeople.com/courses/llms-in-r) course.

## What You'll Learn 📚

This course teaches you how to use Large Language Models (LLMs) in R using the [ellmer](https://ellmer.tidyverse.org/) package. Through hands-on exercises with real dog adoption data, you'll learn:

- **Getting Started** - Connect to LLMs, create chat objects, and use system prompts
- **Structured Output** - Extract structured data from unstructured text
- **Prompt Engineering** - Write effective prompts for consistent results
- **Tool Calling** - Give LLMs the ability to interact with your data

## Prerequisites

- You should be comfortable working with data frames, writing functions, and using pipes in R
- A GitHub account (for free API access via GitHub Models)
- Knowledge of dplyr helps but isn't essential

## Development environment

If you run the code from this course from a work laptop or restricted environment, you may have issues accessing the APIs are many organisations prevent access to AI APIs for security reasons.

An alternative is to sign up for an account on [Posit Cloud](www.posit.cloud) where you can run the code in RStudio in a web browser.

## Setup 🛠️

Install the required packages:

```r
install.packages(c("ellmer", "dplyr", "readr", "usethis", "shiny"))
```

## The Project 🐕

You'll work with a dataset of dog adoption listings - free-text descriptions written by shelter volunteers about dogs looking for homes. The descriptions are messy and inconsistent, but full of useful information.

Over four chapters, you'll build up to a working chatbot that helps potential adopters find their perfect dog. Along the way, you'll:

- Extract structured attributes (name, breed, age, adoption fee) from unstructured text
- Create consistent summaries using prompt engineering techniques
- Build an interactive assistant that can filter and recommend dogs based on user preferences
