AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with the code, documentation and reflection drafts. The R scripts were executed and cross-checked against independent calculations; the Shiny interface was exercised in Chromium. Prompts and validation evidence are included in the appendix and execution files. The submitter is responsible for reviewing the work and its accuracy.

# Reflection

The supplied brief does not list the three question texts. The following responses address its reflection objectives.

## 1. How does a README help someone use an R project?

A README should answer practical questions before a reader opens the code: what the project does, what it needs, and how to run it. The most useful parts of this example are the file map and the short command sequence. Naming the output columns also helps a reader decide whether the script meets their needs. Documentation becomes less useful when it lists features without explaining the inputs or paths.

## 2. What are the strengths and limitations of AI-assisted documentation?

AI can organise a rough description into clear sections and suggest examples quickly. Its weakness is that convincing wording can describe steps that were never completed. A statement that a document was knitted or uploaded must be supported by an actual run or repository. This package keeps those checks separate from static source review, so a polished draft does not become false evidence.

## 3. What would improve this workflow?

A stronger workflow would render the R Markdown in RStudio, run its assertions, and compare the displayed results against an independent calculation. I would then check the README links and code blocks in GitHub preview. The automated R execution and published preview support that review; personal checking still matters. The key lesson is that clear documentation should describe what the project demonstrably does and make any remaining verification visible.
