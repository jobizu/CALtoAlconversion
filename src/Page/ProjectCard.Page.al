page 65060 "Project Card"
{
    Caption = 'Project Card';
    SourceTable = Job;
    PageType = Document;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Prices';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Caption = 'Project No.';
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = All;
                    Importance = Additional;
                    Visible = true;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field("Project Funding Contract No"; "Project Funding Contract No")
                {
                }
                field("Country Entry Code"; "Country Entry Code")
                {
                }
                field(Description; Description)
                {
                    Caption = 'Project Title Description';
                    ToolTip = 'Specifies a short description of the job.';
                    ApplicationArea = Jobs;
                }
                field("Research Center"; "Research Center")
                {
                }
                field("Research Program"; "Research Program")
                {
                }
                field("Research Project Area"; "Research Project Area")
                {
                }
                field("Grant Type"; "Grant Type")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    Caption = 'Bill-to Grantor No';
                    ToolTip = 'Specifies the number of the customer who pays for the job.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        BilltoCustomerNoOnAfterValidat;
                    end;
                }
                field("Job Posting Group"; "Job Posting Group")
                {
                    ToolTip = 'Specifies the posting group that links transactions made for the job with the appropriate general ledger accounts according to the general posting setup.';
                    ApplicationArea = Jobs;
                }
                field("WIP Method"; "WIP Method")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                    ToolTip = 'Specifies the date on which the job actually starts.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field("Ending Date"; "Ending Date")
                {
                    ToolTip = 'Specifies the date on which the job is expected to be completed.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field(Status; Status)
                {
                    ToolTip = 'Specifies a current status of the job. You can change the status for the job as it progresses. Final calculations can be made on completed jobs.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        IF (Status = Status::Completed) AND Complete THEN BEGIN
                          RecalculateJobWIP;
                          CurrPage.UPDATE(FALSE);
                        END;
                    end;
                }
                field("Invoice Currency Code"; "Invoice Currency Code")
                {
                    ToolTip = 'Specifies the currency code you want to apply when creating invoices for a job. By default, the invoice currency code for a job is based on what currency code is defined on the customer card.';
                    ApplicationArea = Suite;
                }
                field("Person Responsible"; "Person Responsible")
                {
                    Caption = 'Project Accountant';
                    ToolTip = 'Specifies the person at your company who is responsible for the job.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field("Project Manager"; "Project Manager")
                {
                    Caption = 'Principal Investigator';
                    ToolTip = 'Specifies the person who is assigned to manage the job.';
                    ApplicationArea = Jobs;
                    Visible = JobSimplificationAvailable;
                }
                field(Blocked; Blocked)
                {
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                    ApplicationArea = Jobs;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    ToolTip = 'Specifies when the job card was last modified.';
                    ApplicationArea = Jobs;
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
            }
            group("Award Setup")
            {
                field("Project Type"; "Project Type")
                {
                }
                field("Assistance Type"; "Assistance Type")
                {
                }
                field("Award Type"; "Award Type")
                {
                }
                field("Notice of Award No."; "Notice of Award No.")
                {
                }
                field("CFDA No."; "CFDA No.")
                {
                }
                field("Award Date"; "Award Date")
                {
                }
                field("Budget Start Date"; "Budget Start Date")
                {
                }
                field("Budget End Date"; "Budget End Date")
                {
                }
                field("Contract Start Date"; "Project Start Date")
                {
                }
                field("Contract End Date"; "Project End Date")
                {
                }
                field("Primary Funding Sponsor ID"; "Primary Funding Sponsor ID")
                {
                }
                field("Primary Sponsor Name"; "Primary Sponsor Name")
                {
                }
            }
            group("Grantor Details")
            {
                field("Bill-to Name"; "Bill-to Name")
                {
                    Caption = 'Grantor Name';
                    ToolTip = 'Specifies the name of the customer who pays for the job.';
                    ApplicationArea = Jobs;
                    Importance = Promoted;
                }
                field("Bill-to Contact No."; "Bill-to Contact No.")
                {
                    Caption = 'Grantor Contacts';
                    ToolTip = 'Specifies the number of the contact person at the customer''s billing address.';
                    ApplicationArea = Jobs;
                }
                field("Bill-to Address"; "Bill-to Address")
                {
                    Caption = 'Grantor Address';
                    ToolTip = 'Specifies the address of the customer to whom you will send the invoice.';
                    ApplicationArea = Jobs;
                    Importance = Additional;
                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                }
                field("Bill-to Country/Region Code"; "Bill-to Country/Region Code")
                {
                }
                field("Bill-to City"; "Bill-to City")
                {
                }
                field("Bill-to Contact"; "Bill-to Contact")
                {
                }
                field("Grantor Admin Contact ID"; "Grantor Admin Contact ID")
                {
                }
                field("Grantor Admin Name"; "Grantor Admin Name")
                {
                }
                field("Grantor Financial Contact ID"; "Grantor Financial Contact ID")
                {
                }
                field("Grantor Financial Contact Name"; "Grantor Financial Contact Name")
                {
                }
                field("Grantor Authorized Official ID"; "Grantor Authorized Official ID")
                {
                }
                field("Grantor Authorized Official"; "Grantor Authorized Official")
                {
                }
            }
            group("Grantee Details")
            {
                field("Grantee Name"; "Grantee Name")
                {
                }
                field("Grantee Address"; "Grantee Address")
                {
                }
                field("Grantee Address 2"; "Grantee Address 2")
                {
                }
                field("Grantee Post Code"; "Grantee Post Code")
                {
                }
                field("Grantee City"; "Grantee City")
                {
                }
                field("Grantee Country/Region"; "Grantee Country/Region")
                {
                }
                field("Grantee Admin Contact ID"; "Grantee Admin Contact ID")
                {
                }
                field("Grantee Admin Contact Name"; "Grantee Admin Contact Name")
                {
                }
                field("Grantee Financial Contact ID"; "Grantee Financial Contact ID")
                {
                }
                field("Grantee Financial Contact Name"; "Grantee Financial Contact Name")
                {
                }
                field("Grantee Authorized Official ID"; "Grantee Authorized Official ID")
                {
                }
                field("Grantee Authorized Official"; "Grantee Authorized Official")
                {
                }
            }
            group("Finance Metrics")
            {
                field("Total Approved Direct Costs"; "Total Approved Direct Costs")
                {
                }
                field("Total Approved Indirect Costs"; "Total Approved Indirect Costs")
                {
                }
                field("Indirect Cost (%)"; "Indirect Cost (%)")
                {
                }
                field("Total Approved Budget"; "Total Approved Budget")
                {
                }
                field("Total Actual Costs"; "Total Actual Costs")
                {
                }
                field("Total Billable Amount"; "Total Billable Amount")
                {
                }
                field("Total Invoiced Amount"; "Total Invoiced Amount")
                {
                }
                field("Completed (%)"; "Completed (%)")
                {
                }
                field("Invoiced (%)"; "Invoiced (%)")
                {
                }
            }
            part(JobTaskLines; "Job Task Lines Subform")
            {
                SubPageLink = "Job No." = field("No.");
                SubPageView = sorting("Job Task No.") order(ascending);
                Caption = 'Tasks';
                ApplicationArea = Jobs;
            }
            group(Control1905734501)
            {
                Caption = 'WIP and Recognition';
                Visible = false;
                group(Control7)
                {
                    Caption = 'To Post';
                    field("WIP Posting Date"; "WIP Posting Date")
                    {
                        ToolTip = 'Specifies the posting date that was entered when the Job Calculate WIP batch job was last run.';
                        ApplicationArea = Jobs;
                    }
                    field("Total WIP Sales Amount"; "Total WIP Sales Amount")
                    {
                        ToolTip = 'Specifies the total WIP sales amount that was last calculated for the job. The WIP sales amount is the value in the WIP Sales Job WIP Entries window minus the value of the Recognized Sales Job WIP Entries window. For jobs with the Cost Value or Cost of Sales WIP methods, the WIP sales amount is normally 0.';
                        ApplicationArea = Jobs;
                    }
                    field("Applied Sales G/L Amount"; "Applied Sales G/L Amount")
                    {
                        ToolTip = 'Specifies the sum of all applied sales in the general ledger that are related to the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                    field("Total WIP Cost Amount"; "Total WIP Cost Amount")
                    {
                        ToolTip = 'Specifies the total WIP cost amount that was last calculated for the job. The WIP cost amount is the value in the WIP Cost Job WIP Entries window minus the value of the Recognized Cost Job WIP Entries window. For jobs with Sales Value or Percentage of Completion WIP methods, the WIP cost amount is normally 0.';
                        ApplicationArea = Jobs;
                    }
                    field("Applied Costs G/L Amount"; "Applied Costs G/L Amount")
                    {
                        ToolTip = 'Specifies the sum of all applied costs that is based on to the selected job in the general ledger.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                    field("Recog. Sales Amount"; "Recog. Sales Amount")
                    {
                        ToolTip = 'Specifies the recognized sales amount that was last calculated for the job, which is the sum of the Recognized Sales Job WIP Entries.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Costs Amount"; "Recog. Costs Amount")
                    {
                        ToolTip = 'Specifies the recognized cost amount that was last calculated for the job. The value is the sum of the entries in the Recognized Cost Job WIP Entries window.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Profit Amount"; CalcRecognizedProfitAmount)
                    {
                        Caption = 'Recog. Profit Amount';
                        ToolTip = 'Specifies the recognized profit amount for the job.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Profit %"; CalcRecognizedProfitPercentage)
                    {
                        Caption = 'Recog. Profit %';
                        ToolTip = 'Specifies the recognized profit percentage for the job.';
                        ApplicationArea = Jobs;
                    }
                    field("Acc. WIP Costs Amount"; CalcAccWIPCostsAmount)
                    {
                        Caption = 'Acc. WIP Costs Amount';
                        ToolTip = 'Specifies the total WIP costs for the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                    field("Acc. WIP Sales Amount"; CalcAccWIPSalesAmount)
                    {
                        Caption = 'Acc. WIP Sales Amount';
                        ToolTip = 'Specifies the total WIP sales for the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                    field("Calc. Recog. Sales Amount"; "Calc. Recog. Sales Amount")
                    {
                        ToolTip = 'Specifies the sum of the recognized sales amount that is associated with job tasks for the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                    field("Calc. Recog. Costs Amount"; "Calc. Recog. Costs Amount")
                    {
                        ToolTip = 'Specifies the sum of the recognized costs amount that is associated with job tasks for the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                }
                group(Control5)
                {
                    Caption = 'Posted';
                    field("WIP G/L Posting Date"; "WIP G/L Posting Date")
                    {
                        ToolTip = 'Specifies the posting date that was entered when the Job Post WIP to General Ledger batch job was last run.';
                        ApplicationArea = Jobs;
                    }
                    field("Total WIP Sales G/L Amount"; "Total WIP Sales G/L Amount")
                    {
                        ToolTip = 'Specifies the total WIP sales amount that was last posted to the general ledger for the job. The WIP sales amount is the value in the WIP Sales Job WIP G/L Entries window minus the value in the Recognized Sales Job WIP G/L Entries window. For jobs with the Cost Value or Cost of Sales WIP methods, the WIP sales amount is normally 0.';
                        ApplicationArea = Jobs;
                    }
                    field("Total WIP Cost G/L Amount"; "Total WIP Cost G/L Amount")
                    {
                        ToolTip = 'Specifies the total WIP Cost amount that was last posted to the G/L for the job. The WIP Cost Amount for the job is the value WIP Cost Job WIP G/L Entries less the value of the Recognized Cost Job WIP G/L Entries. For jobs with WIP Methods of Sales Value or Percentage of Completion, the WIP Cost Amount is normally 0.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Sales G/L Amount"; "Recog. Sales G/L Amount")
                    {
                        ToolTip = 'Specifies the total recognized sales amount that was last posted to the general ledger for the job. The recognized sales G/L amount for the job is the sum of the entries in the Recognized Sales Job WIP G/L Entries window.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Costs G/L Amount"; "Recog. Costs G/L Amount")
                    {
                        ToolTip = 'Specifies the total Recognized Cost amount that was last posted to the general ledger for the job. The Recognized Cost G/L amount for the job is the sum of the Recognized Cost Job WIP G/L Entries.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Profit G/L Amount"; CalcRecognizedProfitGLAmount)
                    {
                        Caption = 'Recog. Profit G/L Amount';
                        ToolTip = 'Specifies the profit amount that is recognized with the general ledger for the job.';
                        ApplicationArea = Jobs;
                    }
                    field("Recog. Profit G/L %"; CalcRecognProfitGLPercentage)
                    {
                        Caption = 'Recog. Profit G/L %';
                        ToolTip = 'Specifies the profit percentage that is recognized with the general ledger for the job.';
                        ApplicationArea = Jobs;
                    }
                    field("Calc. Recog. Sales G/L Amount"; "Calc. Recog. Sales G/L Amount")
                    {
                        ToolTip = 'Specifies the sum of the recognized sales general ledger amount that is associated with job tasks for the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                    field("Calc. Recog. Costs G/L Amount"; "Calc. Recog. Costs G/L Amount")
                    {
                        ToolTip = 'Specifies the sum of the recognized costs general ledger amount that is associated with job tasks for the job.';
                        ApplicationArea = Jobs;
                        Visible = false;
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1902018507; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No.");
                ApplicationArea = Jobs;
                Visible = false;
            }
            part("Attached Documents"; "Document Attachment Factbox")
            {
                SubPageLink = "Table ID" = const(167), "No." = field("No.");
                Caption = 'Attachments';
                ApplicationArea = All;
            }
            part(Control1902136407; "Job No. of Prices FactBox")
            {
                SubPageLink = "No." = field("No."), "Resource Filter" = field("Resource Filter"), "Posting Date Filter" = field("Posting Date Filter"), "Resource Gr. Filter" = field("Resource Gr. Filter"), "Planning Date Filter" = field("Planning Date Filter");
                ApplicationArea = Suite;
                Visible = true;
            }
            part(Control1905650007; "Job WIP/Recognition FactBox")
            {
                SubPageLink = "No." = field("No."), "Resource Filter" = field("Resource Filter"), "Posting Date Filter" = field("Posting Date Filter"), "Resource Gr. Filter" = field("Resource Gr. Filter"), "Planning Date Filter" = field("Planning Date Filter");
                ApplicationArea = Jobs;
                Visible = false;
            }
            part(Control44; "Job Cost Factbox")
            {
                SubPageLink = "No." = field("No.");
                Caption = 'Job Details';
                ApplicationArea = Jobs;
                Visible = JobSimplificationAvailable;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action58)
            {
                Caption = '&Job';
                Image = Job;
                action(JobPlanningLines)
                {
                    ShortcutKey = 'Shift+Ctrl+P';
                    Caption = 'Project &Planning Lines';
                    ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (Budget) or you can specify what you actually agreed with your customer that he should pay for the job (Billable).';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = JobLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ProjectPlanningLine: Record "Job Planning Line";
                        ProjectPlanningLines: Page "Project Contract Lines";
                    begin
                        TESTFIELD("No.");
                        ProjectPlanningLine.FILTERGROUP(2);
                        ProjectPlanningLine.SETRANGE("Job No.","No.");
                        ProjectPlanningLine.FILTERGROUP(0);
                        ProjectPlanningLines.SetJobTaskNoVisible(TRUE);
                        ProjectPlanningLines.SETTABLEVIEW(ProjectPlanningLine);
                        ProjectPlanningLines.EDITABLE := TRUE;
                        ProjectPlanningLines.RUN;
                    end;
                }
                action(Action84)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = '&Dimensions';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to journal lines to distribute costs and analyze transaction history.';
                    ApplicationArea = Dimensions;
                    RunPageLink = "Table ID" = const(167), "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action61)
                {
                    RunObject = page "Job Statistics";
                    ShortcutKey = 'F7';
                    Caption = '&Statistics';
                    ToolTip = 'View this Project Contract''s statistics.';
                    ApplicationArea = Jobs;
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
                separator(Action64)
                {
                }
                action(Action62)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Job), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Action66)
                {
                    Caption = '&Online Map';
                    ToolTip = 'View online map for addresses assigned to this job.';
                    ApplicationArea = Jobs;
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
                action(Attachments)
                {
                    Caption = 'Attachments';
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';
                    ApplicationArea = All;
                    Promoted = true;
                    Image = Attach;
                    PromotedCategory = Process;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GETTABLE(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RUNMODAL;
                    end;
                }
            }
            group(Action81)
            {
                Caption = 'W&IP';
                Image = WIP;
                action(Action85)
                {
                    RunObject = page "Job WIP Entries";
                    Caption = '&WIP Entries';
                    ToolTip = 'View entries for the job that are posted as work in process.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Job No.", "Job Posting Group", "WIP Posting Date") order(descending);
                    RunPageLink = "Job No." = field("No.");
                    Image = WIPEntries;
                }
                action(Action86)
                {
                    RunObject = page "Job WIP G/L Entries";
                    Caption = 'WIP &G/L Entries';
                    ToolTip = 'View the job''s WIP G/L entries.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Job No.") order(descending);
                    RunPageLink = "Job No." = field("No.");
                    Image = WIPLedger;
                }
            }
            group(Action54)
            {
                Caption = '&Prices';
                Image = Price;
                action(Action93)
                {
                    RunObject = page "Job Resource Prices";
                    Caption = '&Resource';
                    ToolTip = 'View this job''s resource prices.';
                    ApplicationArea = Suite;
                    RunPageLink = "Job No." = field("No.");
                    Promoted = true;
                    Image = Resource;
                    PromotedCategory = Category4;
                }
                action(Action94)
                {
                    RunObject = page "Job Item Prices";
                    Caption = '&Item';
                    ToolTip = 'View this job''s item prices.';
                    ApplicationArea = Suite;
                    RunPageLink = "Job No." = field("No.");
                    Promoted = true;
                    Image = Item;
                    PromotedCategory = Category4;
                }
                action(Action95)
                {
                    RunObject = page "Job G/L Account Prices";
                    Caption = '&G/L Account';
                    ToolTip = 'View this job''s G/L account prices.';
                    ApplicationArea = Suite;
                    RunPageLink = "Job No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = JobPrice;
                    PromotedCategory = Category4;
                }
            }
            group(Action53)
            {
                Caption = 'Plan&ning';
                Image = Planning;
                action(Action65)
                {
                    RunObject = page "Resource Allocated per Job";
                    Caption = 'Resource &Allocated per Job';
                    ToolTip = 'View this job''s resource allocation.';
                    ApplicationArea = Jobs;
                    Image = ViewJob;
                }
                action(Action69)
                {
                    RunObject = page "Res. Gr. Allocated per Job";
                    Caption = 'Res. Gr. All&ocated per Job';
                    ToolTip = 'View the job''s resource group allocation.';
                    ApplicationArea = Jobs;
                    Image = ResourceGroup;
                }
            }
            group(Action40)
            {
                Caption = 'History';
                Image = History;
                action(Action60)
                {
                    RunObject = page "Job Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Job No.", "Job Task No.", "Entry Type", "Posting Date") order(descending);
                    RunPageLink = "Job No." = field("No.");
                    Promoted = true;
                    Image = JobLedger;
                    PromotedCategory = Process;
                }
            }
            group("Research Project")
            {
                action("Notify Award")
                {
                    Caption = 'Notify Award';
                    Promoted = true;
                    Image = Email;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        MESSAGE('Nofity Team');
                    end;
                }
                action("Project Research Team List")
                {
                    RunObject = page "Project Research Team List";
                    Caption = 'Project Research Team';
                    RunPageLink = "Job No" = field("No.");
                    Promoted = true;
                    Image = Group;
                    PromotedCategory = Process;
                }
                action("Project Research Objectives")
                {
                    RunObject = page "Project Research Objectives";
                    RunPageLink = "Project No" = field("No.");
                    Promoted = true;
                    Image = Questionaire;
                    PromotedCategory = Process;
                }
                action("Effort & Payroll Matrix list")
                {
                    RunObject = page "Effort & Payroll Matrix list";
                    Caption = 'Effort & Payroll Matrix';
                    RunPageLink = "Project No" = field("No.");
                    Promoted = true;
                    Image = PayrollStatistics;
                    PromotedCategory = Process;
                }
                action(MilestonesLines)
                {
                    ShortcutKey = 'Shift+Ctrl+P';
                    Caption = 'Milestone Lines';
                    ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (Budget) or you can specify what you actually agreed with your customer that he should pay for the job (Billable).';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = JobLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        MilestoneLine: Record "Milestones Lines";
                        MilestoneLines: Page "Milestones Lines";
                    begin
                        TESTFIELD("No.");
                        MilestoneLine.FILTERGROUP(2);
                        MilestoneLine.SETRANGE("Project No","No.");
                        MilestoneLine.FILTERGROUP(0);
                        //MilestoneLines.SetJobTaskNoVisible(TRUE);
                        MilestoneLines.SETTABLEVIEW(MilestoneLine);
                        MilestoneLines.EDITABLE := TRUE;
                        MilestoneLines.RUN;
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Action33)
            {
                Caption = '&Copy';
                // TODO: C/AL property not converted: ActionContainerType=NewDocumentItems
                Image = Copy;
                action(Action31)
                {
                    Ellipsis = true;
                    Caption = 'Copy Job Tasks &from...';
                    ToolTip = 'Open the Copy Job Tasks page.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CopyToTask;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CopyJobTasks: Page "Copy Job Tasks";
                    begin
                        CopyJobTasks.SetToJob(Rec);
                        CopyJobTasks.RUNMODAL;
                    end;
                }
                action(Action27)
                {
                    Ellipsis = true;
                    Caption = 'Copy Job Tasks &to...';
                    ToolTip = 'Open the Copy Jobs To page.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CopyFromTask;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CopyJobTasks: Page "Copy Job Tasks";
                    begin
                        CopyJobTasks.SetFromJob(Rec);
                        CopyJobTasks.RUNMODAL;
                    end;
                }
            }
            group(Action26)
            {
                Caption = 'W&IP';
                Image = WIP;
                action("<Action82>")
                {
                    Ellipsis = true;
                    Caption = '&Calculate WIP';
                    ToolTip = 'Run the Job Calculate WIP batch job.';
                    ApplicationArea = Jobs;
                    Image = CalculateWIP;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        TESTFIELD("No.");
                        Job.COPY(Rec);
                        Job.SETRANGE("No.","No.");
                        REPORT.RUNMODAL(REPORT::"Job Calculate WIP",TRUE,FALSE,Job);
                    end;
                }
                action("<Action83>")
                {
                    ShortcutKey = 'F9';
                    Ellipsis = true;
                    Caption = '&Post WIP to G/L';
                    ToolTip = 'Run the Job Post WIP to G/L batch job.';
                    ApplicationArea = Jobs;
                    Image = PostOrder;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        TESTFIELD("No.");
                        Job.COPY(Rec);
                        Job.SETRANGE("No.","No.");
                        REPORT.RUNMODAL(REPORT::"Job Post WIP to G/L",TRUE,FALSE,Job);
                    end;
                }
            }
        }
        area(Reporting)
        {
            action(Action1903776506)
            {
                RunObject = report "Job Actual To Budget";
                Caption = 'Job Actual to Budget';
                ToolTip = 'Compare budgeted and usage amounts for selected jobs. All lines of the selected job show quantity, total cost, and line amount.';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901542506)
            {
                RunObject = report "Job Analysis";
                Caption = 'Job Analysis';
                ToolTip = 'Analyze the job, such as the budgeted prices, usage prices, and billable prices, and then compares the three sets of prices.';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1902943106)
            {
                RunObject = report "Job - Planning Lines";
                Caption = 'Job - Planning Lines';
                ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (budget) or you can specify what you actually agreed with your customer that he should pay for the job (billable).';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903186006)
            {
                RunObject = report "Job Suggested Billing";
                Caption = 'Job - Suggested Billing';
                ToolTip = 'View a list of all jobs, grouped by customer, how much the customer has already been invoiced, and how much remains to be invoiced, that is, the suggested billing.';
                ApplicationArea = Suite;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action("Report Job Quote")
            {
                Caption = 'Preview Job Quote';
                ToolTip = 'Open the Job Quote report.';
                ApplicationArea = Suite;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                var
                    Job: Record Job;
                begin
                    Job.SETCURRENTKEY("No.");
                    Job.SETFILTER("No.","No.");
                    REPORT.RUN(REPORT::"Job Quote",TRUE,FALSE,Job);
                end;
            }
            action("Send Job Quote")
            {
                Caption = 'Send Job Quote';
                ToolTip = 'Send the job quote to the customer. You can change the way that the document is sent in the window that appears.';
                ApplicationArea = Suite;
                Image = SendTo;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    CODEUNIT.RUN(CODEUNIT::"Jobs-Send",Rec);
                end;
            }
        }
    }

    var
        FormatAddress: Codeunit "Format Address";
        JobSimplificationAvailable: Boolean;
        TotalBudgetCommitments: Decimal;
        AvailableFunds: Decimal;
        NoFieldVisible: Boolean;
        IsCountyVisible: Boolean;

    local procedure BilltoCustomerNoOnAfterValidat()
    begin
        CurrPage.UPDATE;
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.JobNoIsVisible;
    end;

    trigger OnInit()
    begin
        JobSimplificationAvailable := IsJobSimplificationAvailable;
    end;

    trigger OnOpenPage()
    begin
        FnMetricsComputation();
        //Ushindi
        CALCFIELDS("Project Budget","Actual Project Costs","PO Commitments","PRN Commitments","Store Requisition Commitments","Imprest Application Commitment");
        TotalBudgetCommitments:="PO Commitments"+"PRN Commitments"+"Store Requisition Commitments"+"Imprest Application Commitment";
        AvailableFunds:="Project Budget"-"Actual Project Costs"-TotalBudgetCommitments;
        //Ushindi

        SetNoFieldVisible;
        IsCountyVisible := FormatAddress.UseCounty("Bill-to Country/Region Code");

        "Document Type":="Document Type"::Project;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Document Type":="Document Type"::Project;
    end;
}
