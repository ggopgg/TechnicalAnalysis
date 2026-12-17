AI Assistance Declaration: ChatGPT (GPT-6), 18 December 2026, assisted with drafting, code, documentation, and automated checks. Prompts: "make this assignment", "this one too", "all of them", and "just write by yourself". Verification methods and limitations are recorded in VALIDATION.md. Student verification and responsibility remain with the submitter; no claim of personally completed calculations is made.

# Reflection

The function design became more precise when the task moved from simply removing outliers to defining how the result should be checked. The initial version expressed the IQR rule clearly, but it did not state what should happen with missing observations or invalid input. The revised design adds those decisions and returns the original positions of retained, removed and missing values. That makes the output easier to audit than an unexplained shortened vector.

The main debugging lesson is that a normal example is only one part of verification. Empty input, constant values, missing data and an invalid multiplier can reveal problems that a typical sample hides. Comparisons with another R function also require matching definitions: boxplot hinges can differ from the type-7 quartiles used here.

AI can help identify these cases and explain code, but a plausible explanation is not execution evidence. The supplied tests must still be run in RStudio, and the results checked against the reference values. I would improve future prompts by specifying input types, missing-value behaviour, return structure and expected edge cases before requesting code.
