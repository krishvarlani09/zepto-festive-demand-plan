TASK 7  
AI-Assisted Drafting and Validation Log


1. Task

Used ChatGPT to draft the Context, Insight, and Recommendation sections of the Zepto Festive Stocking Risk decision memo.


2. Context

The analysis uses verified outputs from Part A and Part C:

Planned weekly units: 33,656

Committed weekly units: 33,170

Focus SKUs needing top-up: 5 of 8

Approximate top-up requirement: 2,117 units

Festive stockout incidence: 22.5%

Regular-week stockout incidence: 6.01%

Category average gaps: Dry Fruits -3.37%, Pooja -2.77%, Snacks -1.15%, Sweets +2.12%.


3. Initial Prompt

"Draft a short business decision memo using the project findings. Explain the stocking situation, identify risks, and recommend actions."


4. Problems Identified in the Initial Draft

The recommendations did not clearly identify the five specific focus SKUs requiring top-ups.

The action deadlines were vague and did not distinguish between a verified calendar date and a relative operational deadline.


5. Prompt Changes

Required the revised draft to identify the at-risk SKUs using the verified SKU results, without calculating new figures.

Required each recommendation to include an owner role and a deadline. Where no calendar date was supplied, the draft had to use a clearly stated operational deadline rather than inventing a date.


6. Revised Prompt

Task: Draft the Context, Insight, and Recommendation sections of a business decision memo.

Context: Use only the verified Part A and Part C results listed above.

Constraints: Do not recalculate or invent figures.

Identify the five top-up-needed focus SKUs from the verified spreadsheet results.

Compare festive stockout incidence with regular-week incidence.

Include category gaps and the three Covered SKUs.

Give each recommendation an owner role and a realistic deadline.

State unknown causes as unknown.

Format: Concise business writing, suitable for a decision memo of no more than 250 words overall.


7. Validation Note

File: decision_memo.md

Sources used: Part A SQL outputs, Part B Python cross-check, Part C Google Sheets workbook.

AI usage: ChatGPT assisted with drafting and improving the wording.

Manual checks to record:

Compared planned and committed totals with Category View.

Checked the eight focus SKUs and their reconciliation results.

Checked the Covered and Top-up needed classifications.

Checked the top-up total and shape flags.

Compared category gaps and stockout incidence with the original analysis outputs.

Changes made: Added clearer business context, category-level findings, owner roles, operational deadlines, and explicit limitations.

Analysis limits: Only eight focus SKUs received individual risk analysis. Historical clean weeks may not represent future festive demand. The normal-distribution assumption may not capture unusual demand spikes. The cause of category-level gaps is unknown.