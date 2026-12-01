# Key Findings & Business Recommendations

All findings below are derived from the synthetic dataset used in this portfolio project. They are descriptive observations and should not be interpreted as actual company performance.

## 1. Requirements Management

### Key findings

- **30,000 requirements** were recorded in the dataset, of which approximately **18,000 remain in active lifecycle stages**.
- The overall requirement rework rate is **11.8%**, indicating that approximately one in nine requirements has a recorded rework flag.
- Average requirement cycle time is approximately **8.5 days**.
- Medium-priority requirements account for **48.79%** of the total, followed by High (24.02%), Low (20.12%), and Critical (7.07%).
- Delivered requirements represent the largest individual lifecycle category, with **6,595 records**.
- Average cycle time varies across departments, ranging from **8.27 days in Claims Operations to 8.82 days in Policy Servicing**.
- Rework rates across requirement types range from approximately **11.0% to 12.4%**.

### Business recommendations

1. **Strengthen requirement definition and validation:** Introduce clearer acceptance criteria and stakeholder sign-off before requirements move into implementation. This can help reduce avoidable clarification and rework.
2. **Investigate high-rework requirement categories:** Review the requirement intake and approval process for System Change and Process Automation requests, which have the highest observed rework rates. The differences are relatively small, so these categories should be investigated rather than assumed to be the cause of rework.
3. **Review departmental cycle-time variation:** Examine the workflow stages and handoffs in Policy Servicing, which has the highest observed average cycle time. Compare its process with Claims Operations to identify potentially transferable practices.
4. **Align prioritisation with business impact:** Review whether priority assignments reflect urgency, regulatory importance, dependencies, and expected business value.

## 2. Stakeholder Engagement

### Key findings

- The dataset contains **112,000 stakeholder interactions**.
- Approximately **19.9% of interactions require follow-up**.
- Average interaction duration is approximately **52.6 minutes**.
- **48.17%** of interactions result in requirements being captured.
- **24.95%** result in clarification being required, while **19.91%** have an agreed follow-up.
- Data Analysts account for the largest interaction volume among stakeholder roles, with approximately **16.3K interactions**.
- One-to-One Interviews and Microsoft Teams are the two largest interaction channels, with approximately **22K and 20K interactions**, respectively.

### Business recommendations

1. **Improve stakeholder preparation:** Use structured discussion guides and standardised requirement-capture templates to improve the completeness of information gathered during stakeholder interactions.
2. **Create a follow-up tracking process:** Track agreed follow-ups, responsible stakeholders, and expected completion dates to improve continuity between discussions and requirement documentation.
3. **Evaluate interaction outcomes by channel:** Compare clarification and requirement-capture rates across channels to understand which engagement methods are most effective for different types of discussions.
4. **Improve stakeholder coverage:** Review whether interaction activity is appropriately distributed across business owners, operations teams, process owners, and technical representatives.

## 3. BRD Review Performance

### Key findings

- The dataset contains **7,000 BRD versions**.
- Average BRD review turnaround is approximately **5.5 days**, using the dashboard's definition of completed reviews: Approved and Returned for Changes records with nonblank review durations.
- Departmental average review turnaround ranges from **5.21 days in Claims Operations to 5.88 days in Data Science & Analytics**.
- The difference between the fastest and slowest departmental averages is approximately **0.67 days**.

### Business recommendations

1. **Standardise BRD review criteria:** Use consistent review checklists and documentation standards to reduce avoidable review iterations.
2. **Investigate departmental review variation:** Examine review workflows in departments with higher average turnaround times to identify bottlenecks or differences in approval processes.
3. **Track returned documents:** Monitor the frequency and reasons for BRDs being returned for changes to identify recurring documentation gaps.
4. **Improve review visibility:** Track document ownership, review status, pending approvals, and turnaround time to make delays easier to identify.

## 4. Overall Business Implications

The dashboard brings together three connected operational areas: requirement lifecycle management, stakeholder engagement, and BRD review performance.

The findings suggest several opportunities for process improvement:

- Improve the completeness of requirements during initial stakeholder discussions.
- Reduce avoidable rework through clearer requirement definition and validation.
- Improve visibility into requirement and document review bottlenecks.
- Standardise stakeholder follow-up and BRD review workflows.
- Use consistent operational KPIs to monitor process performance over time.

## Interpretation and limitations

- The dataset is synthetically generated and does not represent an actual organisation.
- Findings are descriptive and do not establish causal relationships.
- Departmental differences are relatively small and should be investigated before drawing conclusions about performance.
- November 2026 is a partial reporting period and should not be directly compared with complete months without accounting for the difference in reporting duration.
- Business recommendations are proposed process-improvement opportunities, not outcomes demonstrated by the dataset.
