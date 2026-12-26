# Campus interview preparation

1. **Why a star schema?** A Sales fact table at order-line grain stores transactions. Product and Calendar dimensions simplify slicing and avoid ambiguous relationships. Each dimension has a unique key and one-to-many filter propagation.
2. **Why COUNT DISTINCT?** An order can have multiple items. Counting rows would inflate order count; the project has 1,599 lines and 1,028 distinct orders.
3. **How is profit margin calculated?** Sum gross profit divided by sum net sales using DIVIDE. Averaging percentages per line would overweight small transactions.
4. **How would you analyze discounts?** Compare weighted margins and loss lines by band, control for product mix and channel, then test a promotion policy experimentally rather than labeling discount as causal.
5. **What are your primary findings?** 2025 revenue was 20.7% higher, South led revenue, and the 25–30% band was loss-making on aggregate. These are synthetic findings, not real company outcomes.
6. **How did you validate the project?** Checked unique keys, foreign keys, arithmetic, order consistency, SQL result shapes, report JSON bindings and embedded source parity. Still validate Power BI refresh and MySQL on their own runtime.
7. **What would you change for production?** Load incremental transactions into a warehouse, add return/shipping/overhead data, implement refresh monitoring, access controls and stakeholder-validated KPIs.
8. **How would you explain business impact?** Propose a controlled trial to cap promotions for selected low-margin products, track margin and conversion, and compare results against a baseline; do not promise savings without measured evidence.

Practice explaining each SQL query and DAX measure without notes. Do not claim to have independently designed or validated anything you haven't actually reviewed and understood.
