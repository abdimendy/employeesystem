# Test Cases — Employee Management System

| # | Test | Input | Expected Result |
|---|------|-------|-----------------|
| 1 | Login valid | admin / admin123 | Redirect to employee list |
| 2 | Login invalid | wrong password | Error message on login page |
| 3 | Add employee | Valid form data | Success message, employee in list |
| 4 | Add duplicate email | Existing email | Error: failed to add |
| 5 | Update employee | Edit modal, save | Success message, data updated |
| 6 | Delete employee | Confirm delete | Employee removed from list |
| 7 | Search | Keyword "Ahmed" | Matching rows only |
| 8 | Pagination | Click page 2 | Next 10 employees shown |
| 10 | Change password | Valid old + new | Success message |
| 11 | Dark mode | Toggle button | Theme switches, persists on reload |
| 12 | Validation | Empty name on add | JS blocks submit |
