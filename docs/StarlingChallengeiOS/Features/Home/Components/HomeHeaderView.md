### Description
This View is responsible for giving an overview of the selected account. This includes the user's name in question, the name of the account and their effective and cleared balance along with either the pending amount (even if zero) or if there is a round up amount for the selected week.

### Screenshots

![[Screenshot 2026-01-18 at 21.17.23.png]]

The view consists of the following components:
`UILabel` to display the customer greeting
`UILabel` to display the account name
`BalanceView` to display the Available Balance
`BalanceView` to display the Total Balance
[[RoundUpView|RoundUpView]] to display the Round Up amount as well as the Top Up button.
### User name fetching
Fetching the users name requires the following flow:

```mermaid
graph TD
	Start@{shape: circle, label: "App Start"} --> PersistenceStore
	
	PersistenceStore@{shape: cyl, label: "PersistenceStore"} -- RealmAccountHolder Exists --> MapAH
	PersistenceStore -- RealmAccountHolder Does Not Exist --> CheckAT
	
	MapAH@{label: "Map to AccountHolder"} -- Success --> ShowOnCard
	MapAH -- Failure --> ShowFailureDialog
	
	FetchAHdto@{shape: rounded, label: "Fetch AccountHolderDto"} -- Failure --> ShowFailureDialog
	FetchAHdto -- Success --> MapAH
	
	CheckAT@{shape: diamond, label: "Check Access Token"} -- Valid --> FetchAHdto
	CheckAT -- Invalid --> ShowFailureDialog
	
	ShowFailureDialog@{label: "Show Failure Dialog"} --> QuitApp
	
	ShowOnCard@{shape: curv-trap, label: "Show on Card"}
	
	QuitApp@{shape: dbl-circ, label: "Quit App"}
```
### Improvements
Additional improvements to this view could include the following:
1. A button to select the account (if more than one is present) so the user can view that instead.
2. Provide the user with the ability to either see the round up amount (if available) or the pending transaction amount by scrolling either left or right on the "Round Up" area.