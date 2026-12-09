# deposit_withdraw_6m.sql
1. Database Environment & Final SQL Query
Executed against the kjbase schema on nana_ro@mysql-retention.cleverdolphin.se:3306:

2. Task Breakdown (Metadata & Table Relationships)
Transaction Details (acc_hist): Transaction amounts are retrieved from the changev column and filtered to the last 6 months using the time column.   

Site Mapping (player): Because acc_hist does not store the site ID directly, it is joined with the player table via player_id to retrieve each player's franchise_id (site).   

Action Types (acc_action):

22 (DEPOSIT_FROM_PROVIDER) = Player Deposits

23 (WITHDRAW_FROM_PROVIDER) = Player Withdrawals

Successful Statuses (acc_status):

10 (CONFIRMED_MANUAL) = Manually approved transactions

11 (CONFIRMED_AUTO) = Automatically confirmed transactions

3. Explanation of the Output
Running the query returns a summary table with one row per site (site_id) and three columns:

site_id: The unique identifier for each site (franchise_id).

total_deposit: The total amount of all confirmed player deposits for that site over the last 6 months.

total_withdraw: The total amount of all confirmed player withdrawals for that site over the last 6 months (returned as a positive value using ABS()).
