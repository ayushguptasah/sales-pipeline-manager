# Sales Cloud Pipeline Manager

A Salesforce Sales Cloud project that takes a Lead from first touch to Closed Won: lead scoring, record-triggered automation, Apex business rules, a REST API integration and a Lightning dashboard.

## Problem

Sales teams lose track of which leads are worth calling and which deals are really ready to close. This project automates qualification, enforces data quality at close time and puts the pipeline on one page.

## What it does

| Area | Detail |
| --- | --- |
| Lead scoring | `LeadScoreService` (Apex) scores every Lead from source, budget and product interest; a record-triggered Flow sets Rating (Hot / Warm / Cold) |
| Hot lead alert | Flow creates a "Call hot lead within 1 hour" task when a Lead becomes Hot |
| Opportunity rules | `OpportunityTriggerHandler` blocks Closed Won without an Amount and Closed Lost without a Loss Reason, and creates an onboarding task on every newly won deal |
| REST API integration | On Closed Won a Queueable job (`OpportunityRateJob`) calls `open.er-api.com` for the live USD to INR rate and stores both the rate and the INR amount on the Opportunity |
| Dashboard | `pipelineSummary` LWC shows open pipeline by stage with totals, backed by reports and a dashboard |
| Tests | 5 Apex tests, including an `HttpCalloutMock` for the callout — all passing |

## Tech

Apex (trigger, service, Queueable, HTTP callout), SOQL, Lightning Web Components, record-triggered Flows, Reports and Dashboards, Remote Site Settings, SFDX and VS Code.

## Setup

1. Clone the repo and authorise an org: `sf org login web -a myorg`
2. Deploy: `sf project deploy start`
3. In Setup, add a Remote Site Setting for `https://open.er-api.com`
4. Add the custom fields to the Lead and Opportunity page layouts
5. Run the tests: `sf apex run test -c -r human`

## Screenshots

<img width="1917" height="966" alt="image" src="https://github.com/user-attachments/assets/3290d966-0f87-4c8f-b9cf-54f35ff43cca" />
Lead score and rating
<img width="1917" height="967" alt="image" src="https://github.com/user-attachments/assets/20465b81-294e-4ba5-8ae1-beba0ceb659f" />
<img width="1895" height="967" alt="image" src="https://github.com/user-attachments/assets/6034646c-65fb-4eda-975e-6ecd4229477a" />
Home page LWC
<img width="1912" height="967" alt="image" src="https://github.com/user-attachments/assets/741254ef-ff1e-4471-9627-6d33ea07b52c" />
Flow canvas
<img width="1916" height="967" alt="image" src="https://github.com/user-attachments/assets/919d6119-badb-46ac-9249-b57928ee414a" />
Tests 5/5
