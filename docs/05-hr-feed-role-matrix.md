# Task 5 – HR feed and role matrix

**Status:** Done
**Method:** Design (no script)

## What I did

- Added a fictional HR feed of 250 employees across 5 departments and 2 sites, plus a 10-row test file.
- Designed a role matrix that maps each Department + Title to its role groups.
- All files are in [data/](../data).

| File | Contents |
| --- | --- |
| `hr_feed.csv` | 250 employees (180 Cairo, 70 Alexandria) |
| `hr_feed_test.csv` | The first 10 employees, for testing |
| `role_matrix.csv` | 12 job titles mapped to 13 groups |

## Role matrix

| Department | Title | Groups |
| --- | --- | --- |
| Sales | Sales Manager | GG_Sales_Staff, GG_Sales_Managers |
| Sales | Sales Representative | GG_Sales_Staff |
| Finance | Finance Manager | GG_Finance_Staff, GG_Finance_Managers |
| Finance | Accountant | GG_Finance_Staff |
| HR | HR Manager | GG_HR_Staff, GG_HR_Managers |
| HR | HR Specialist | GG_HR_Staff |
| Operations | Operations Manager | GG_Operations_Staff, GG_Operations_Managers |
| Operations | Operations Supervisor | GG_Operations_Staff, GG_Operations_Supervisors |
| Operations | Logistics Coordinator | GG_Operations_Staff |
| IT | IT Manager | GG_IT_Staff, GG_IT_Managers |
| IT | Systems Administrator | GG_IT_Staff, GG_IT_SysAdmins |
| IT | Helpdesk Technician | GG_IT_Staff, GG_IT_Helpdesk |

## Notes

- **What the role matrix is:** it defines which groups each job title should get, so access follows the role and not the person. It helps enforce the principle of least privilege. The Joiner and Mover scripts (Tasks 6 and 7) will read it.
- **How I decided the groups:** based on what each role needs. For example, the IT Manager and the Helpdesk need different permissions, so each one has its own group.
- **Why managers get two groups:** a manager is not only a manager, they're also part of the team. So they get the department's Staff group plus the Managers group.
