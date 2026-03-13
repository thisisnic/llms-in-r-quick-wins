# LLMs in R: Quick Wins

![LLMs in R Quick Wins](images/llms-in-r-quick-wins.png)

Code and datasets for the [LLMs in R: Quick Wins](https://www.aifordatapeople.com/courses/llms-in-r) course.

## What You'll Learn

This course teaches you how to use Large Language Models (LLMs) in R using the [ellmer](https://ellmer.tidyverse.org/) package. Through hands-on exercises with real dog adoption data, you'll learn:

- **Structured Output** - Extract structured data from unstructured text
- **Prompt Engineering** - Write effective prompts for consistent results
- **Tool Calling** - Give LLMs the ability to interact with your data

## Repository Structure

```
├── code/
│   ├── chapter_2_code.R          # Structured output examples
│   ├── chapter_3_code.R          # Prompt engineering examples
│   ├── chapter_4_code.R          # Tool calling examples
│   └── dog_description_prompt.md # Example prompt template
│
├── data/
│   ├── dogs.csv                  # Raw dog adoption descriptions
│   ├── dogs_details.csv          # Extracted structured data
│   ├── dogs_extracted.csv        # Full extracted dataset with summaries
│   └── dogs_with_ground_truth.csv # Validation dataset
│
└── images/
    └── llms-in-r-quick-wins.png  # Course banner
```

## The Dataset

The course uses dog adoption descriptions. Each record contains a free-text description of a dog available for adoption, which we use to practice:

- Extracting structured attributes (name, breed, age, adoption fee)
- Creating consistent summaries with prompt engineering
- Building an interactive chatbot with tool calling
