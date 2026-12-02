# CALtoAlconversion

A Microsoft Dynamics 365 Business Central extension that runs the back office of a public-sector research and regulatory organisation: finance, procurement, HR and payroll, research grants, fleet, records, ICT support and board affairs.

It was converted from a Dynamics NAV / Business Central 14 C/AL database to AL for Business Central 29. The project **compiles with no errors, but it has not yet been tested at runtime**. Read [Conversion status](#conversion-status) before deploying it.

## Contents

- [How the system works](#how-the-system-works)
- [Business areas](#business-areas)
- [Key processes](#key-processes)
- [Approvals](#approvals)
- [Portals and integrations](#portals-and-integrations)
- [Role centers](#role-centers)
- [Setup](#setup)
- [Project structure](#project-structure)
- [Build and deploy](#build-and-deploy)
- [Conversion status](#conversion-status)

## How the system works

The extension adds its own tables, pages and posting routines, and extends 90+ standard tables (Employee, Vendor, Purchase Header, Job, General Journal Line and others). Standard Business Central still provides the ledgers, dimensions, number series and workflow engine.

```mermaid
flowchart TB
    subgraph Users
        Staff[Staff in the web client]
        Portals[External portals]
    end
    subgraph Extension[This extension]
        Docs[Business documents<br/>requisitions, payments, leave, bids, grants]
        Appr[Custom approval workflows]
        Post[Posting and processing codeunits]
        Own[Own entries<br/>commitments, leave ledger, payroll matrix]
    end
    subgraph Standard[Standard Business Central]
        Ledgers[General, bank, customer and vendor ledgers]
        Master[Employees, vendors, jobs, items, dimensions]
        WF[Workflow engine and approval entries]
    end
    Staff --> Docs
    Portals -->|portal codeunits and queries| Docs
    Docs --> Appr
    Appr <--> WF
    Appr -->|released| Post
    Post --> Own
    Post -->|general journals| Ledgers
    Docs --- Master
```

Most documents follow the same lifecycle:

1. **Open**: a user captures the document, and a number series gives it a number.
2. **Pending Approval**: the user sends it for approval, and approvers are notified.
3. **Released** (or *Approved*, depending on the document): approvers have accepted it. A rejected document becomes *Rejected*.
4. **Processed**: the document is posted, issued or closed, and moves to the posted or history lists.

## Business areas

| Area                                  | What it covers                                                                                                                                         | Main tables                                                                                                                                                            | Main logic                                                                       | Object IDs (approx.)       |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------- | -------------------------- |
| **Finance and cash management** | Payment vouchers, petty cash, imprest (staff advances), standing imprest, warrant vouchers, staff claims, bank transfers, receipts, commitments, taxes | `Payments`, `Imprest Memo`, `Imprest Lines`, `Receipts Header1`, `Committment Entries`                                                                       | `Payments-Post`, `Committment`, `Tax Calculation`                          | 56000–57024               |
| **Procurement**                 | Procurement plans, requisitions, RFQ, RFP, tenders, prequalification, bid opening and evaluation, awards, contracts, inspection, disposal              | `Procurement Plan`, `Procurement Request`, `Standard Purchase Code` (extended), `Bid Opening Register`, `Bid Evaluation Register`, `Bid Tabulation Header` | `Procurement Processing`, `Purchase Requisition MGT`, `eprocurement`       | 70000–75345               |
| **Supplier management**         | Vendor registration, prequalification, special groups, performance, debarment and reinstatement                                                        | `Vendor Registration`, `Request For Information`, `RFI Response`, `Vendor Debarment Voucher`                                                                   | `Procurement Processing`                                                       | 70063–70190               |
| **Human resources**             | Employee records, positions, recruitment, leave, training, appraisal, discipline, medical, overtime                                                    | `HR Leave Application`, `HR Leave Ledger Entries`, `Training Requests`, `Company Positions`, `Annual Appraisal`                                              | `HR Leave Jnl.-Post`, `Leave Jnl.-Post Line`, `HR Dates`, `eRecruitment` | 56201–56214, 69100–69735 |
| **Payroll**                     | Earnings, deductions, PAYE, loans, payslips, P9/P10, NSSF and NHIF reports, director payroll                                                           | `Payroll PeriodX`, `EarningsX`, `DeductionsX`, `Assignment Matrix-X`, `Loan Application`                                                                     | `Payroll1`, `Payroll3`, `Director Payroll`, `LoansManagement`            | 69000–69054               |
| **Research and grants**         | Funding opportunities, grant applications, project contracts, budgets, research centres, programmes and outputs                                        | `Funding Opportunity`, `Grant Funding Application`, `Project Contract Header`, `Research Program`, `Job` (extended)                                          | Page and table logic                                                             | 65000–65137               |
| **Strategy, planning and M&E**  | Strategic plans, themes, objectives, annual workplans, situational analysis, risk matrices                                                             | `Corporate Strategic Plans`, `Annual Strategy Workplan`, `Risk Categories`                                                                                       | Page and table logic                                                             | 59051–59061, 80000–80036 |
| **Copyright and compliance**    | Copyright registration, collective management organisations, authentication devices, complaints, case files and court attendance                       | `Copyright Registration Table`, `Complaints Table`, `Case File`, `CMO Registration`                                                                            | Page and table logic                                                             | 56019–56065               |
| **Board affairs**               | Boards, committees, meetings, agendas, voting, resolutions                                                                                             | `Board Meetings`, `Meeting Agenda`, `Board Resolutions Header`                                                                                                   | `portal`                                                                       | 55000–55023               |
| **Fleet**                       | Vehicles, drivers, transport requisitions, fuel cards, maintenance, work tickets                                                                       | `Fleet Vehicles.`, `Transport Requisition`, `Fuel & Maintenance Requisition`                                                                                     | `Requisition Management`                                                       | 59000–59057               |
| **Registry and records**        | File creation, requisition, issue, return, transfer and disposal                                                                                       | `File Movement Header`, `Registry File  Entry`, `File Disposal Voucher`                                                                                          | Page and table logic                                                             | 59070–59138               |
| **ICT services**                | Helpdesk with escalation, equipment inventory, issuance and movement                                                                                   | `ICT Helpdesk`, `ICT Inventory`, `ICT Issuance Voucher`                                                                                                          | Page and table logic                                                             | 56048–56245               |
| **CRM and customer service**    | Enquiries, leads, cases, trainings, customer feedback                                                                                                  | `General Equiries.`, `Cases Management`, `Lead Management`                                                                                                       | Page and table logic                                                             | 69500–69518, 56200, 58200 |
| **Stores**                      | Store requisitions, stock returns, IEC materials, goods inspection                                                                                     | `Purchase Header` (document type *Store Requisition*), `Goods & Services Inspection`                                                                             | Page and table logic                                                             | 50050–50090               |

> Object names are kept as they were in the original system, including misspellings such as `Committment`. Other objects refer to them by those names.

## Key processes

### Imprest (staff advances)

```mermaid
flowchart LR
    A[Imprest memo<br/>trip, team, costs] --> B[Approval]
    B --> C[Imprest requisition<br/>or warrant voucher]
    C --> D[Approval]
    D --> E[Posted to the ledgers]
    E --> F[Imprest surrender<br/>actual spend]
    F --> G[Approval and posting]
```

`Payments` holds most finance documents. Its *Payment Type* separates payment vouchers, imprests, staff claims, petty cash, bank transfers, warrant vouchers and surrenders. `Payments-Post` creates general journal lines and posts them.

### Procurement

```mermaid
flowchart LR
    P[Procurement plan] --> R[Purchase requisition]
    R --> M{Method}
    M --> T[Tender, RFP]
    M --> Q[RFQ, direct,<br/>low value]
    T --> O[Bid opening]
    Q --> O
    O --> E1[Preliminary<br/>evaluation]
    E1 --> E2[Technical<br/>evaluation]
    E2 --> E3[Financial<br/>evaluation]
    E3 --> ER[Evaluation report]
    ER --> PO[Professional<br/>opinion]
    PO --> N[Notice of award]
    N --> C[Contract or order]
    C --> I[Inspection]
```



The diagram shows the full tender route; simpler methods skip steps. The evaluation register also supports a due diligence stage. Tenders are published as *invitations for supply*, which are stored in `Standard Purchase Code`. Bids arrive as purchase quotes, and orders create commitment entries.

### Prequalification of suppliers

Publish the invitation for prequalification (IFP) → suppliers respond → open the responses → score them → suppliers become prequalified per category.

### Payroll

1. Create the payroll period (`Create Payroll Period`).
2. Maintain earnings and deductions per employee in `Assignment Matrix-X`.
3. Run `Payroll Run`, which calculates taxable pay and PAYE.
4. Review reports such as the master roll, reconciliation and negative pay.
5. Approve the period or salary voucher.
6. Transfer it to the general journal (`Post Payroll`, `Transfer to Journal`).
7. Send payslips, then close the period (`Close Pay period`).

Directors have a parallel payroll with their own period, earnings and deductions.

### Leave

Leave is accrued (`Accrue Leave`) and held in `HR Leave Ledger Entries`. Staff apply in the client or on the HR portal. Applications go through approval.

### Grants

Funding opportunity → grant funding application (*Not Started*, *In Progress*, *Won* or *Lost*) → project contract → project budget and billing, tracked on Business Central jobs.

## Approvals

The extension plugs into the standard workflow engine:

| Codeunit                                                       | Role                                                                 |
| -------------------------------------------------------------- | -------------------------------------------------------------------- |
| `Custom Approvals Mgmt.`                                     | Checks that a workflow is enabled; raises the send and cancel events |
| `Custom Workflow Event Handling`                             | Registers those events with the workflow engine                      |
| `Custom Workflow Resp. Handling`                             | Releases and reopens custom documents                                |
| `Dynasoft Workflow Events` / `Dynasoft Workflow Responses` | Older handlers kept from the original system                         |

Documents covered include payments, imprest memos, payroll periods and salary vouchers, leave, training, overtime, transport requisitions, file movements, grant applications, project contracts, and procurement documents from plan to bid evaluation.

Workflows are configuration. They must be created and enabled in each environment.

## Portals and integrations

The portals are separate web applications and are not in this repository. They need the following objects to be published as web services.

| Component                                 | Purpose                                                                                  |
| ----------------------------------------- | ---------------------------------------------------------------------------------------- |
| `eprocurement`, `eprocurementQueries` | Supplier registration, bids, RFQ responses and prequalification                          |
| `eRecruitment`                          | Applicant profiles and job applications                                                  |
| `HRPortal`                              | Staff self-service: leave, imprest, requisitions, claims, payslips                       |
| `portal`                                | Board members: meetings, agendas, comments, payslips                                     |
| Queries (154)                             | Read access to the system's data for the portals                                         |
| `RIMSPaymentsPosting`                   | Receives payments from an external system called RIMS and creates receipts               |
| `DMS Management`                        | Copies documents to a file location and links them to SharePoint addresses held in setup |
| `Email Notifications`, `Email Helper` | Email through Business Central email accounts                                            |
| XMLports (17)                             | Imports of items, employees, payroll lines, plans and bids, and workplan exports         |

## Role centers

| Group                | Role centers                                                                   |
| -------------------- | ------------------------------------------------------------------------------ |
| Finance and audit    | Finance, Audit, Auditor                                                        |
| Procurement          | Procurement, Purchasing Agent                                                  |
| HR and payroll       | HR Manager, HR Admin, HR SO, Payroll Admin                                     |
| Grants and planning  | Grants, M&E                                                                    |
| Management and staff | Manager (two versions), Corporate Affairs, Employee Self-Service, Self Service |

## Setup

Complete these before entering transactions:

- Standard: General Ledger, Purchases & Payables, Sales & Receivables, Human Resources and Jobs setups, user setup, dimensions and number series
- Cash Management Setup
- Procurement Setup
- Grants Setup
- Strategy General Setup and Planning Setup
- Fleet (Operation Setups), File Management Setup, Copyright Setup, ICT Helpdesk Setup
- Payroll: periods, earnings, deductions, tax brackets, posting groups, salary scales
- Email accounts and scenarios
- Approval workflows

## Project structure

| Path                                         | Contents                                                         |
| -------------------------------------------- | ---------------------------------------------------------------- |
| `src/Table`, `src/TableExt`              | 678 tables and 94 table extensions                               |
| `src/Page`                                 | 1,374 pages                                                      |
| `src/Report`                               | 215 reports; RDLC layouts are in `src/Report/Layouts`          |
| `src/Query`, `src/XMLport`               | 154 queries and 17 XMLports                                      |
| `src/Codeunit`                             | 43 codeunits                                                     |
| `src/EnumExt`, `src/DotNet`              | 3 enum extensions and the .NET declarations                      |
| `cal-custom`                               | Original C/AL objects, one text file each, for reference         |
| `unresolved`                               | 18 objects left out of the build                                 |
| `ConversionFixLog.csv`                     | Code commented out, replaced or added, with the reason           |
| `FieldIdRemap.csv`, `EnumValueRemap.csv` | Old and new field IDs and enum values, needed for data migration |

## Build and deploy

**Requirements**

- Business Central 29 **on-premises**. The app uses .NET and targets `OnPrem`, so it cannot run in Business Central online.
- Visual Studio Code with the AL Language extension (runtime 18)

**Steps**

1. Adjust `.vscode/launch.json`. It points to server instance `BC290` on `http://localhost` with Windows authentication.
2. Run **AL: Download Symbols**.
3. Press `Ctrl+Shift+B` to build.
4. Press `F5` to publish to a **test** database.

The AL compiler can rewrite the RDLC layouts during a build, so expect layout changes in Git.

## Conversion status

| Check                                | Status                                |
| ------------------------------------ | ------------------------------------- |
| Compiles against Business Central 29 | Yes, no errors (about 3,500 warnings) |
| Runtime testing                      | Not done                              |
| Data migration                       | Not done; remap files provided        |
| Web services and workflows           | Must be configured                    |

**Known gaps**

- **Objects left out:** 18, in `unresolved`. They include ECommerce, the Fixed Asset Transfer pages and the medical expenditure reports.
- **Road numbering:** road inventory, road section and inspection documents have no automatic numbers, because their setup tables are missing.
- **Vendor Registration:** no longer syncs contacts or logs VAT checks.
- **Exchequer payroll report:** no longer fills Job No. from "NSSF Amount" or filters on the `Exchequer` field. Check its journals carefully.
- **Training needs:** the end date is not calculated.
- **My Tasks:** not filtered by user.
- **Unavailable actions:** IFP/RFI posting and unsealing, *Unseal Bid* on the bid opening register, and sending or cancelling copyright approval show an error. Their procedures were missing from the source.
- **Added fields:** 10 fields on User Setup, Approval Entry, Human Resources Setup and Sales & Receivables Setup were used by the code but missing from the export. Their types are assumptions.
- **Password page:** a failed ID check does not stop the user. The page must not be relied on as access control.
- **Local file handling:** document upload uses local paths such as `C:\DocumentsPath`, and needs testing in the web client.

**Suggested test order:** setup and number series → approvals → payments and imprest → procurement → payroll on a copied period → portals.
