# Aspect-Based Customer Experience Analytics for Multi-Store Quick Service Restaurant Decision Support

## Project overview

Which customer experience strengths and concerns are shared across stores, and which warrant a closer look at individual locations?

For my master’s capstone, I built a Python workflow using aspect-based sentiment analysis (ABSA) to profile customer experience across 23,223 online reviews from 40 US McDonald’s stores. I created an interactive Power BI dashboard to compare overall and store-level feedback and highlight areas for further investigation.

![Aggregate Overview showing aspect prevalence, sentiment and classifications across 40 stores](dashboard/Page%201_Aggregate%20Overview.webp)

## Business problem

Star ratings summarise the overall experience. Written reviews explain what customers praise or complain about, but large volumes of comments are difficult to compare systematically across stores.

Pooling feedback can hide issues concentrated at particular locations. Examining stores individually can miss concerns that recur across locations. Comparing both levels helps regional and store managers decide which concerns warrant broader investigation and which need a closer look at a specific store.

## Data and approach

1. **Prepare the reviews.** Cleaned and standardised the [McDonald’s Store Reviews dataset](https://doi.org/10.34740/KAGGLE/DSV/5968827). The model scored 27,196 eligible reviews. After removing qualifying exact duplicates, 23,223 reviews were retained for analysis.
2. **Define the aspects.** Used prior research and recurring themes in the reviews to define seven customer experience aspects: **Food, Staff Interaction, Ambiance, Speed, Order Accuracy, Price and Location**.
3. **Detect and evaluate sentiment.** Used a pretrained zero-shot BART-NLI model with cue-based rules to detect aspects and their sentiment. The final configuration achieved a combined aspect-and-sentiment F1 score of **0.673** on the 400 manually annotated reviews used for model refinement and evaluation.
4. **Compare results.** Created overall and store-level profiles and assigned **Maintain**, **Monitor** or **Improve** classifications. The dashboard displays **No Data** when there are no detected observations for an aspect at the selected level.

## Key findings

- **Order Accuracy and Staff Interaction** were classified as **Improve** when feedback was pooled across all 40 stores.
- **Store-level results varied.** Among the 36 stores shown in Store Distribution, Order Accuracy was classified as **Improve** at 17 and **Monitor** at 19. Staff Interaction was classified as **Improve** at 9, **Monitor** at 17 and **Maintain** at 10.
- **Some concerns stood out at individual locations.** In the Store Profile example, Food, Speed and Ambiance were classified as **Improve** at store S014 and **Maintain** overall.

## Power BI dashboard

| Page | What it shows |
| --- | --- |
| [Aggregate Overview](dashboard/Page%201_Aggregate%20Overview.webp) | Aspect prevalence, sentiment and classifications across all 40 stores and 23,223 reviews. |
| [Store Distribution](dashboard/Page%202_Store%20Distribution.webp) | How classifications vary across the 36 stores shown, with filters for aspect and classification. |
| [Store Profile](dashboard/Page%203_Store%20Profile.webp) | How a selected store compares with the overall results, with positive sentiment, observation counts and classifications by aspect. |

Four stores had three reviews each. They contributed to the overall results and were excluded from both store-level pages.

## Python notebooks

1. **Data and Aspect Taxonomy Preparation** — Review cleaning, eligibility screening and definition of the seven aspects.
2. **Model Evaluation** — Model refinement and evaluation using manually annotated reviews.
3. **Full-Corpus Scoring and Analysis** — Batch scoring, duplicate removal, and generation of overall and store-level profiles and classifications.

## Limitations

- The model detected at least one aspect in **66.8%** of retained reviews. Missed mentions and low observation counts can affect store-level comparisons.
- The same 400 annotated reviews were used for model refinement and evaluation. An independent post-refinement test would give a stronger estimate of performance on new reviews.
- The findings reflect self-selected online reviews from 40 sampled US stores. The dashboard is an academic prototype, and its usefulness was not evaluated with store managers. The classifications indicate where to investigate further.
