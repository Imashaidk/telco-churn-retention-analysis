# Business Requirements Document

Project: Customer Retention Plan for a Telecom Provider
Document ID: BRD-CHURN-001

## Standards Followed
- BABOK Guide v3 (IIBA) for requirement types and classification
- ISO/IEC/IEEE 29148 for requirement statements, unique IDs and traceability
- ISO/IEC 25010 for the grouping of non functional requirements
- MoSCoW for priority
- Given, When, Then for acceptance criteria

## Document Control
| Item | Detail |
|---|---|
| Author | Imasha Karunathilaka |
| Version | 2.0 |
| Status | Draft for review |
| Last updated | December 2026 |

## Version History
| Version | Change | Author |
|---|---|---|
| 1.0 | First draft | Imasha Karunathilaka |
| 2.0 | Rewritten to follow BABOK and ISO 29148 | Imasha Karunathilaka |

## Approval
| Role | Name | Decision | Date |
|---|---|---|---|
| Project Owner and Analyst | Imasha Karunathilaka | Pending | |
| Academic Reviewer | To be added | Pending | |

---

## 1. Introduction

### 1.1 Purpose
This document states what the business needs from the churn and retention project. It lists business, stakeholder, functional, non functional, data and transition requirements. It says what must be done. It does not say how to build it.

### 1.2 Intended Audience
- Project owner and analyst
- Academic reviewers
- Interviewers and employers who read the portfolio

### 1.3 Reading Guide
- Section 2 explains the business problem.
- Sections 6 to 12 hold the requirements.
- Section 14 holds the user stories.
- Section 17 links every requirement to its source and its test.

### 1.4 Requirement Writing Rules
- Every requirement has a unique ID.
- Every requirement uses the word "shall".
- Every requirement can be checked by test, inspection, demonstration or analysis.
- Every requirement has a priority.
- Every requirement links back to a business need.

### 1.5 Priority Scale (MoSCoW)
| Code | Meaning |
|---|---|
| M | Must have. The project fails without it. |
| S | Should have. Important, but a workaround exists. |
| C | Could have. Nice to have if time allows. |
| W | Won't have this time. Agreed as out of scope. |

### 1.6 Verification Methods
| Code | Meaning |
|---|---|
| T | Test: run it and compare with the expected result |
| I | Inspection: read or review the document or file |
| D | Demonstration: show that it works |
| A | Analysis: check using calculation or logic |

### 1.7 Glossary
| Term | Meaning |
|---|---|
| Churn | A customer stops using the service |
| Churn rate | Share of customers who churned in a period |
| ChurnFlag | A column with 1 if the customer churned and 0 if not |
| Tenure | Number of months a customer has stayed |
| CLV | Customer lifetime value: total income expected from a customer |
| ARPU | Average revenue per user |
| Retention offer | A benefit given to a customer to stop them from leaving |
| ROI | Return on investment: gain compared with cost |
| Recall | Share of real churners that the model finds |
| Precision | Share of predicted churners who really churn |
| ROC AUC | A score from 0 to 1 that shows how well the model separates churners from stayers |
| Segment | A group of customers with similar traits |
| KPI | Key performance indicator |
| BRD | Business requirements document |

### 1.8 References
- BABOK Guide v3, IIBA
- ISO/IEC/IEEE 29148:2018, Requirements engineering
- ISO/IEC 25010:2011, Systems and software quality models
- Telco Customer Churn dataset (public, IBM sample data)
- docs/01_problem_statement.md

---

## 2. Business Context

### 2.1 Background
A telecom provider sells mobile and internet plans on monthly billing. Customers can leave at any time. Each customer who leaves takes future income away.

### 2.2 Problem Statement
The company loses customers every year. It does not know who is likely to leave or why. It treats all customers the same. It cannot tell which retention offer is worth its cost.

### 2.3 Opportunity
Finding at risk customers early lets the company act before they leave. Keeping a customer usually costs less than winning a new one.

### 2.4 Business Objectives (SMART)
| ID | Objective | Measure |
|---|---|---|
| BO1 | Measure the current size of the churn problem | Churn rate and monthly revenue lost are calculated from the data |
| BO2 | Find the main churn drivers and the groups most at risk | At least 5 drivers ranked and at least 3 segments described |
| BO3 | Predict churn risk for every customer | ROC AUC of at least 0.80 and recall on churners of at least 0.70 on test data |
| BO4 | Show that a targeted retention plan pays for itself | Net saving shown for three success rate cases, with break even point |
| BO5 | Give managers a clear way to see and act on the results | One dashboard and one 5 slide summary delivered |

### 2.5 Business Case Summary
The project costs only analyst time. The expected value is the revenue saved from customers who are kept. The ROI model in FR-12 tests this value.

---

## 3. Stakeholders

### 3.1 Stakeholder Register
| ID | Stakeholder | Role | Interest | Influence |
|---|---|---|---|---|
| SH1 | Senior Management | Decision maker | Clear summary and a decision | High |
| SH2 | Retention Manager | Primary user | List of at risk customers | High |
| SH3 | Marketing Manager | Primary user | Segments and offers | High |
| SH4 | Finance Manager | Approver of spend | Proof of positive ROI | High |
| SH5 | Data Analyst | Builder | Clean data and clear questions | Medium |
| SH6 | Customers | Affected party | Fair treatment and privacy | Low |

### 3.2 Stakeholder Requirements
| ID | Stakeholder | Requirement | Priority |
|---|---|---|---|
| STR-01 | SH1 | Senior Management shall be able to see the size of the churn problem in one view. | M |
| STR-02 | SH2 | The Retention Manager shall be able to get a ranked list of at risk customers. | M |
| STR-03 | SH3 | The Marketing Manager shall be able to see customer segments with their churn rates. | M |
| STR-04 | SH4 | The Finance Manager shall be able to see the cost, saving and break even point of a retention offer. | M |
| STR-05 | SH1 | Senior Management shall receive a short summary with one clear recommendation. | M |
| STR-06 | SH6 | Customer data shall be handled in a fair and private way. | M |

---

## 4. Scope

### 4.1 In Scope
- Data checking and cleaning
- Churn analysis and customer segmentation
- A churn prediction model
- A manager dashboard
- An ROI estimate of the retention plan
- A short summary presentation
- Project documentation

### 4.2 Out of Scope
- Running real offers with real customers
- Collecting real live results
- Live connection to a company database
- Deployment of the model into a production system

### 4.3 Solution Boundary
The solution is an analysis package. It has documents, notebooks, SQL queries, a dashboard and a summary deck. It is not a live software system.

---

## 5. Assumptions, Constraints and Dependencies

### 5.1 Assumptions
| ID | Assumption |
|---|---|
| A1 | The dataset is a fair sample of the customer base. |
| A2 | A retention offer saves only part of the customers who receive it. Success rates of 20, 30 and 40 percent are tested. |
| A3 | The offer costs a fixed amount per customer. |
| A4 | A customer who leaves does not return. |
| A5 | Monthly charges stay the same during the period studied. |

### 5.2 Constraints
| ID | Constraint |
|---|---|
| C1 | Only one public dataset is available. |
| C2 | No real company data or customers are available. |
| C3 | Offer cost and success rate are estimates. |
| C4 | The work is done by one analyst on a personal laptop. |
| C5 | Only free tools or student licences are used. |

### 5.3 Dependencies
| ID | Dependency |
|---|---|
| D1 | Access to the Kaggle dataset |
| D2 | Python, SQL tool and Power BI installed |
| D3 | A GitHub account for version control |

---

## 6. Business Requirements
| ID | Requirement | Objective | Priority | Verify |
|---|---|---|---|---|
| BR-01 | The business shall know its overall churn rate and the revenue lost to churn. | BO1 | M | A |
| BR-02 | The business shall know which customer groups churn the most. | BO2 | M | A |
| BR-03 | The business shall know which factors are linked to churn. | BO2 | M | A |
| BR-04 | The business shall be able to identify customers at high risk of churning. | BO3 | M | T |
| BR-05 | The business shall know the cost and benefit of a retention offer before it spends money. | BO4 | M | A |
| BR-06 | The business shall be able to view the results in a simple dashboard. | BO5 | S | D |
| BR-07 | The business shall receive a short summary with a clear recommendation. | BO5 | S | I |

---

## 7. Business Rules
| ID | Rule |
|---|---|
| BRU-01 | A customer is counted as churned only if the Churn field is Yes. |
| BRU-02 | Churn rate equals churned customers divided by all customers, shown as a percentage. |
| BRU-03 | Customer lifetime value equals average monthly charge multiplied by expected months of stay. |
| BRU-04 | A customer is high risk if the model score is at or above the chosen threshold. |
| BRU-05 | A retention offer is worth running only if net saving is above zero. |
| BRU-06 | Net saving equals revenue saved minus total offer cost. |
| BRU-07 | Gender and senior citizen status shall not be used to decide who receives an offer. |

---

## 8. Solution Requirements: Functional
| ID | Requirement | Source | Priority | Verify |
|---|---|---|---|---|
| FR-01 | The solution shall load the raw dataset without changing the raw file. | BR-01 | M | T |
| FR-02 | The solution shall check for missing values, duplicate rows and wrong data types and report the result. | BR-01 | M | T |
| FR-03 | The solution shall clean the data and save a separate cleaned copy. | BR-01 | M | T |
| FR-04 | The solution shall calculate the overall churn rate. | BR-01 | M | T |
| FR-05 | The solution shall calculate monthly revenue lost to churn. | BR-01 | M | T |
| FR-06 | The solution shall calculate churn rate by contract type, tenure band, internet service, payment method and monthly charge band. | BR-02 | M | T |
| FR-07 | The solution shall group customers into at least three segments and describe each segment. | BR-02 | M | I |
| FR-08 | The solution shall rank the factors linked to churn and give a plain English note for each. | BR-03 | M | I |
| FR-09 | The solution shall train a model that gives each customer a churn risk score from 0 to 1. | BR-04 | M | T |
| FR-10 | The solution shall report accuracy, precision, recall, F1 score and ROC AUC on data the model has not seen. | BR-04 | M | T |
| FR-11 | The solution shall place customers into low, medium and high risk bands. | BR-04 | M | T |
| FR-12 | The solution shall calculate net saving, ROI and break even point for a retention offer. | BR-05 | M | T |
| FR-13 | The solution shall allow offer cost per customer and success rate to be changed as inputs. | BR-05 | S | D |
| FR-14 | The solution shall test success rates of 20, 30 and 40 percent. | BR-05 | M | T |
| FR-15 | The solution shall provide a dashboard with 4 to 5 KPIs and filters for contract type and tenure. | BR-06 | S | D |
| FR-16 | The solution shall provide a sortable list of high risk customers. | BR-04, BR-06 | S | D |
| FR-17 | The solution shall provide a summary of no more than 5 slides with one clear recommendation. | BR-07 | S | I |
| FR-18 | The solution shall provide SQL queries that reproduce the main churn figures. | BR-01, BR-02 | S | T |

---

## 9. Solution Requirements: Non Functional
Grouped by ISO/IEC 25010.

### 9.1 Functional Suitability and Accuracy
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-01 | Churn figures in the notebook, SQL and dashboard shall match each other. | M | T |
| NFR-02 | The model shall reach a ROC AUC of at least 0.80 on test data. | S | T |
| NFR-03 | The model shall reach a recall on churners of at least 0.70 on test data. | S | T |

### 9.2 Performance Efficiency
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-04 | The full notebook set shall run from start to finish in under 10 minutes on a standard laptop. | S | T |
| NFR-05 | Each dashboard page shall load in under 5 seconds. | S | D |

### 9.3 Compatibility
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-06 | The project shall run on Windows with Python 3.12 or later. | M | T |
| NFR-07 | Data shall be stored in open formats such as CSV. | S | I |

### 9.4 Usability
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-08 | Results shall be written in plain business language. | M | I |
| NFR-09 | Every chart shall have a title, axis labels and a one line takeaway. | M | I |
| NFR-10 | A manager with no technical background shall be able to read the dashboard without help. | S | D |

### 9.5 Reliability and Repeatability
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-11 | Running the notebooks again with the same data shall give the same results. | M | T |
| NFR-12 | Random steps shall use a fixed random seed. | M | I |
| NFR-13 | The project shall list its package versions in requirements.txt. | M | I |

### 9.6 Security and Privacy
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-14 | The project shall use only public or anonymised data. | M | I |
| NFR-15 | No passwords, keys or personal data shall be stored in the repository. | M | I |
| NFR-16 | Secret files shall be listed in .gitignore. | M | I |

### 9.7 Maintainability
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-17 | Each notebook shall explain every step in a short plain English note. | M | I |
| NFR-18 | Files shall follow a clear folder structure and number order. | S | I |
| NFR-19 | All work shall be saved in Git with clear commit messages. | S | I |

### 9.8 Portability
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-20 | A new person shall be able to set up and run the project by following the README. | S | D |

### 9.9 Data Quality
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-21 | The cleaned data shall have no missing values in the fields used for analysis. | M | T |
| NFR-22 | Each customer shall appear only once in the cleaned data. | M | T |
| NFR-23 | Every data cleaning step shall be recorded with its reason. | M | I |

### 9.10 Ethics and Fairness
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| NFR-24 | The model shall be checked for different results across gender and senior citizen groups. | S | A |
| NFR-25 | Findings shall state the limits of the data and the model. | M | I |
| NFR-26 | Simulated or estimated values shall be clearly labelled as such. | M | I |

---

## 10. Data Requirements
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| DR-01 | The data shall include customer details, services, contract type, payment method, tenure, monthly charges, total charges and churn status. | M | I |
| DR-02 | The raw data shall be kept in data/raw and never edited. | M | I |
| DR-03 | The cleaned data shall be kept in data/processed. | M | I |
| DR-04 | A data dictionary shall describe every column, its type and its meaning. | S | I |
| DR-05 | Source, download date and licence of the dataset shall be recorded. | S | I |

---

## 11. Transition Requirements
| ID | Requirement | Priority | Verify |
|---|---|---|---|
| TR-01 | The project shall include a README that explains the goal, structure and how to run it. | M | I |
| TR-02 | The project shall include a handover note that explains the findings and the next steps for a company. | S | I |
| TR-03 | The project shall include a short guide on how to read the dashboard. | C | I |
| TR-04 | The project shall list what a real company would need to do to run the plan: real data, real offers and live measurement. | S | I |

---

## 12. Key Performance Indicators
| KPI | Definition | Baseline | Target |
|---|---|---|---|
| Churn rate | Churned customers divided by all customers | Calculated from data | Reported |
| Monthly revenue lost | Sum of monthly charges of churned customers | Calculated from data | Reported |
| Average CLV | Average income per customer over their stay | Calculated from data | Reported |
| Model ROC AUC | Separation score on test data | Not applicable | At least 0.80 |
| Recall on churners | Churners found divided by all real churners | Not applicable | At least 0.70 |
| Net saving of plan | Revenue saved minus offer cost | Not applicable | Above zero in the base case |

---

## 13. Risks
| ID | Risk | Likelihood | Impact | Response |
|---|---|---|---|---|
| R1 | Data has missing or odd values | Medium | High | Check and clean first. Record every step. |
| R2 | Far fewer churners than stayers | High | Medium | Focus on recall. Use class weights or resampling. |
| R3 | Offer success rate is unknown | High | High | Test low, medium and high cases. |
| R4 | Model is hard to explain | Medium | Medium | Start with a simple model. Explain results in plain words. |
| R5 | Model targets groups unfairly | Low | High | Run fairness checks. Do not use sensitive traits for offers. |
| R6 | Results look too good because of data leakage | Medium | High | Split the data before any model step. Check the fields used. |
| R7 | Time runs short | Medium | Medium | Deliver Must items first. |

---

## 14. User Stories
Each story follows this pattern: As a (role), I want (goal), so that (benefit). Acceptance criteria use Given, When, Then.

### US-01 Overall churn view
As a Senior Manager, I want to see the overall churn rate and revenue lost, so that I understand the size of the problem.
Linked to: STR-01, BR-01, FR-04, FR-05, FR-15
Priority: M

- Given the cleaned data, when the dashboard opens, then the churn rate is shown as a percentage.
- Given the cleaned data, when the dashboard opens, then monthly revenue lost is shown in money.
- Given the first dashboard page, when it loads, then both numbers appear without any click.

### US-02 Churn by customer group
As a Marketing Manager, I want to see churn by contract type, tenure and services, so that I know which groups need attention.
Linked to: STR-03, BR-02, FR-06
Priority: M

- Given the cleaned data, when churn is grouped by contract type, then a rate is shown for each type.
- Given tenure bands, when churn is grouped by tenure, then a rate is shown for each band.
- Given any grouped chart, when it is shown, then groups are sorted from highest to lowest churn.

### US-03 Reasons for churn
As a Retention Manager, I want to know which factors are linked to churn, so that I can fix the main causes.
Linked to: STR-02, BR-03, FR-08
Priority: M

- Given the analysis, when factors are ranked, then at least 5 factors are listed in order.
- Given each factor, when it is listed, then it has a plain English note and a supporting chart.

### US-04 Risk list
As a Retention Manager, I want a list of customers with a high churn risk, so that my team can contact them first.
Linked to: STR-02, BR-04, FR-09, FR-11, FR-16
Priority: M

- Given the trained model, when it scores a customer, then the score is between 0 and 1.
- Given the scores, when bands are made, then each customer is low, medium or high risk.
- Given the dashboard, when the high risk list is opened, then it can be sorted and filtered.

### US-05 Customer segments
As a Marketing Manager, I want customers grouped into segments, so that I can design a different offer for each group.
Linked to: STR-03, BR-02, FR-07
Priority: M

- Given the cleaned data, when segments are built, then at least three segments exist.
- Given each segment, when it is shown, then it has a name, a short description, a size and a churn rate.

### US-06 Model trust
As a Data Analyst, I want to check how well the model finds churners, so that managers can trust the risk list.
Linked to: BR-04, FR-10, NFR-02, NFR-03
Priority: M

- Given test data, when the model is checked, then accuracy, precision, recall, F1 and ROC AUC are reported.
- Given the test results, when they are shown, then a confusion matrix is included.
- Given the metrics, when they are explained, then the notes use plain English.

### US-07 Offer ROI
As a Finance Manager, I want to see the cost and benefit of a retention offer, so that I can decide whether to approve it.
Linked to: STR-04, BR-05, FR-12, FR-13, FR-14
Priority: M

- Given an offer cost per customer, when ROI is calculated, then net saving is shown.
- Given success rates of 20, 30 and 40 percent, when ROI is calculated, then a result is shown for each.
- Given the ROI model, when it runs, then a break even point is shown.

### US-08 Manager dashboard
As a Senior Manager, I want one simple dashboard, so that I can see the main results without reading code.
Linked to: BR-06, FR-15, NFR-10
Priority: S

- Given the dashboard, when it opens, then it shows 4 to 5 KPIs.
- Given the dashboard, when filters are used, then contract type and tenure can be selected.
- Given the dashboard, when it is complete, then it fits on two or three pages.

### US-09 Final recommendation
As a Senior Manager, I want a short summary with a clear recommendation, so that I can decide quickly.
Linked to: STR-05, BR-07, FR-17
Priority: S

- Given the final deck, when it is opened, then it has no more than 5 slides.
- Given the deck, when it is read, then it states the problem, findings, plan and expected saving.
- Given the last slide, when it is read, then it holds one clear recommended action.

---

## 15. Acceptance and Validation
| Step | What is checked | How |
|---|---|---|
| 1 | Every Must requirement is met | Walk through the traceability matrix |
| 2 | Numbers match across notebook, SQL and dashboard | Compare the churn rate and revenue figures |
| 3 | Model meets the targets | Read the model results on test data |
| 4 | A non technical person can read the dashboard | Ask one classmate to explain it back |
| 5 | The project runs from the README | Follow the README on a clean folder |

The work is accepted when all Must requirements pass and at least 80 percent of Should requirements pass.

---

## 16. Open Issues
| ID | Issue | Owner | Status |
|---|---|---|---|
| OI-1 | Choose the offer cost per customer for the base case | Analyst | Closed. Set to 30 per customer as an estimate and tested up to 150 |
| OI-2 | Confirm the final model choice after testing | Analyst | Closed. Weighted logistic regression chosen |
| OI-3 | Add the academic reviewer to the approval table | Analyst | Open |

---

## 17. Traceability Matrix
| Objective | Business Req | Stakeholder Req | Functional Req | Non Functional and Data Req | User Story |
|---|---|---|---|---|---|
| BO1 | BR-01 | STR-01 | FR-01 to FR-05, FR-18 | NFR-01, NFR-21 to NFR-23, DR-01 to DR-05 | US-01 |
| BO2 | BR-02, BR-03 | STR-03 | FR-06, FR-07, FR-08 | NFR-09 | US-02, US-03, US-05 |
| BO3 | BR-04 | STR-02 | FR-09, FR-10, FR-11, FR-16 | NFR-02, NFR-03, NFR-11, NFR-12, NFR-24 | US-04, US-06 |
| BO4 | BR-05 | STR-04 | FR-12, FR-13, FR-14 | NFR-26 | US-07 |
| BO5 | BR-06, BR-07 | STR-01, STR-05 | FR-15, FR-17 | NFR-04, NFR-05, NFR-08, NFR-10, TR-01 to TR-04 | US-08, US-09 |
| All | All | STR-06 | All | NFR-14 to NFR-20, NFR-25 | All |