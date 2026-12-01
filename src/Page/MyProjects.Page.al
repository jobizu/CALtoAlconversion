page 65133 "My Projects"
{
    Editable = false;
    Caption = 'Projects';
    ApplicationArea = Jobs;
    SourceTable = Job;
    PageType = List;
    UsageCategory = Lists;
    CardPageId = "Project Card";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("No."; "No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    ApplicationArea = Jobs;
                }
                field("Project Funding Contract No"; "Project Funding Contract No")
                {
                }
                field("Country Entry Code"; "Country Entry Code")
                {
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a short description of the job.';
                    ApplicationArea = Jobs;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the number of the customer who pays for the job.';
                    ApplicationArea = Jobs;
                }
                field(Status; Status)
                {
                    ToolTip = 'Specifies a status for the current job. You can change the status for the job as it progresses. Final calculations can be made on completed jobs.';
                    ApplicationArea = Jobs;
                }
                field("Person Responsible"; "Person Responsible")
                {
                    Caption = 'Principle Investigator(PI)';
                    ToolTip = 'Specifies the name of the person responsible for the job. You can select a name from the list of resources available in the Resource List window. The name is copied from the No. field in the Resource table. You can choose the field to see a list of resources.';
                    ApplicationArea = Jobs;
                }
                field("Principle Investigator Name"; "Principle Investigator Name")
                {
                }
                field("Next Invoice Date"; "Next Invoice Date")
                {
                    ToolTip = 'Specifies the next invoice date for the job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Job Posting Group"; "Job Posting Group")
                {
                    ToolTip = 'Specifies a job posting group code for a job. To see the available codes, choose the field.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Search Description"; "Search Description")
                {
                    ToolTip = 'Specifies the additional name for the job. The field is used for searching purposes.';
                    ApplicationArea = Jobs;
                }
                field("% of Overdue Planning Lines"; PercentOverdue)
                {
                    Caption = '% of Overdue Planning Lines';
                    ToolTip = 'Specifies the percent of planning lines that are overdue for this job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("% Completed"; PercentCompleted)
                {
                    Caption = '% Completed';
                    ToolTip = 'Specifies the completion percentage for this job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("% Invoiced"; PercentInvoiced)
                {
                    Caption = '% Invoiced';
                    ToolTip = 'Specifies the invoiced percentage for this job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Editable = false;
                }
                field("Project Budget"; "Project Budget")
                {
                }
                field("Actual Project Costs"; "Actual Project Costs")
                {
                }
                field("WIP Method"; "WIP Method")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Project Manager"; "Project Manager")
                {
                    ToolTip = 'Specifies the person assigned as the manager for this job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1907234507; "Sales Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No.");
                ApplicationArea = Jobs;
                Visible = false;
            }
            part(Control1902018507; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("Bill-to Customer No.");
                ApplicationArea = Jobs;
                Visible = false;
            }
            part(Control1905650007; "Job WIP/Recognition FactBox")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = Jobs;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action30)
            {
                Caption = '&Job';
                Image = Job;
                action(Action37)
                {
                    RunObject = page "Job Task Lines";
                    ShortcutKey = 'Shift+Ctrl+T';
                    Caption = 'Job Task &Lines';
                    ToolTip = 'Plan how you want to set up your planning information. In this window you can specify the tasks involved in a job. To start planning a job or to post usage for a job, you must set up at least one job task.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("No.");
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = TaskList;
                    PromotedCategory = Process;
                }
                group(Action13)
                {
                    Caption = '&Dimensions';
                    Image = Dimensions;
                    action(Action84)
                    {
                        RunObject = page "Default Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-&Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Table ID" = const(167), "No." = field("No.");
                        Image = Dimensions;
                    }
                    action(Action12)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Job: Record Job;
                            DefaultDimensionsMultiple: Page "Default Dimensions-Multiple";
                        begin
                            /*CurrPage.SETSELECTIONFILTER(Job);
                            DefaultDimensionsMultiple.SetMultiJob(Job);
                            DefaultDimensionsMultiple.RUNMODAL;*/
                        end;
                    }
                }
                action(Action33)
                {
                    RunObject = page "Job Statistics";
                    ShortcutKey = 'F7';
                    Caption = '&Statistics';
                    ToolTip = 'View this job''s statistics.';
                    ApplicationArea = Jobs;
                    RunPageLink = "No." = field("No.");
                    Promoted = true;
                    Image = Statistics;
                    PromotedCategory = Process;
                }
                action(SalesInvoicesCreditMemos)
                {
                    Caption = 'Sales &Invoices/Credit Memos';
                    ToolTip = 'View sales invoices or sales credit memos that are related to the selected job.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = GetSourceDoc;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        JobInvoices: Page "Job Invoices";
                    begin
                        JobInvoices.SetPrJob(Rec);
                        JobInvoices.RUNMODAL;
                    end;
                }
                action(Action34)
                {
                    RunObject = page "Comment Sheet";
                    Caption = 'Co&mments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Comments;
                    RunPageLink = "Table Name" = const(Job), "No." = field("No.");
                    Image = ViewComments;
                }
            }
            group(Action150)
            {
                Caption = 'W&IP';
                Image = WIP;
                action(Action153)
                {
                    RunObject = page "Job WIP Entries";
                    Caption = '&WIP Entries';
                    ToolTip = 'View entries for the job that are posted as work in process.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Job No.", "Job Posting Group", "WIP Posting Date") order(descending);
                    RunPageLink = "Job No." = field("No.");
                    Image = WIPEntries;
                }
                action(Action154)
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
            group(Action29)
            {
                Caption = '&Prices';
                Image = Price;
                action(Action38)
                {
                    RunObject = page "Job Resource Prices";
                    Caption = '&Resource';
                    ToolTip = 'View this job''s resource prices.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("No.");
                    Image = Resource;
                }
                action(Action39)
                {
                    RunObject = page "Job Item Prices";
                    Caption = '&Item';
                    ToolTip = 'View this job''s item prices.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("No.");
                    Image = Item;
                }
                action(Action40)
                {
                    RunObject = page "Job G/L Account Prices";
                    Caption = '&G/L Account';
                    ToolTip = 'View this job''s G/L account prices.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("No.");
                    Image = JobPrice;
                }
            }
            group(Action21)
            {
                Caption = 'Plan&ning';
                Image = Planning;
                action(Action24)
                {
                    RunObject = page "Resource Allocated per Job";
                    Caption = 'Resource &Allocated per Job';
                    ToolTip = 'View this job''s resource allocation.';
                    ApplicationArea = Jobs;
                    Image = ViewJob;
                }
                action(Action27)
                {
                    RunObject = page "Res. Gr. Allocated per Job";
                    Caption = 'Res. Group All&ocated per Job';
                    ToolTip = 'View the job''s resource group allocation.';
                    ApplicationArea = Jobs;
                    Image = ViewJob;
                }
            }
            group(Action11)
            {
                Caption = 'History';
                Image = History;
                action(Action32)
                {
                    RunObject = page "Job Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Ledger E&ntries';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Job No.", "Job Task No.", "Entry Type", "Posting Date") order(descending);
                    RunPageLink = "Job No." = field("No.");
                    Promoted = true;
                    Image = CustomerLedger;
                    PromotedCategory = Process;
                }
            }
        }
        area(Processing)
        {
            group("<Action9>")
            {
                Caption = 'F&unctions';
                // TODO: C/AL property not converted: ActionContainerType=NewDocumentItems
                Image = Action;
                action(CopyJob)
                {
                    Ellipsis = true;
                    Caption = '&Copy Job';
                    ToolTip = 'Copy a job and its job tasks, planning lines, and prices.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = CopyFromTask;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CopyJob: Page "Copy Job";
                    begin
                        CopyJob.SetFromJob(Rec);
                        CopyJob.RUNMODAL;
                    end;
                }
                action(Action1903691404)
                {
                    RunObject = report "Job Create Sales Invoice";
                    Caption = 'Create Job &Sales Invoice';
                    ToolTip = 'Use a batch job to help you create job sales invoices for the involved job planning lines.';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    Image = JobSalesInvoice;
                    PromotedCategory = Process;
                }
                group(Action7)
                {
                    Caption = 'W&IP';
                    Image = WIP;
                    action("<Action151>")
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
                    action("<Action152>")
                    {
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
        }
        area(Reporting)
        {
            action(Action1903776506)
            {
                RunObject = report "Job Actual To Budget";
                Caption = 'Job Actual to Budget';
                ToolTip = 'Compare budgeted and usage amounts for selected jobs. All lines of the selected job show quantity, total cost, and line amount.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1901542506)
            {
                RunObject = report "Job Analysis";
                Caption = 'Job Analysis';
                ToolTip = 'Analyze the job, such as the budgeted prices, usage prices, and contract prices, and then compares the three sets of prices.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1902943106)
            {
                RunObject = report "Job - Planning Lines";
                Caption = 'Job - Planning Lines';
                ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (budget) or you can specify what you actually agreed with your customer that he should pay for the job (billable).';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1903186006)
            {
                RunObject = report "Job Suggested Billing";
                Caption = 'Job - Suggested Billing';
                ToolTip = 'View a list of all jobs, grouped by customer, how much the customer has already been invoiced, and how much remains to be invoiced, that is, the suggested billing.';
                ApplicationArea = Jobs;
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1900510006)
            {
                RunObject = report "Jobs per Customer";
                Caption = 'Jobs per Customer';
                ToolTip = 'Run the Jobs per Customer report.';
                ApplicationArea = Jobs;
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1905887906)
            {
                RunObject = report "Items per Job";
                Caption = 'Items per Job';
                ToolTip = 'View which items are used for a specific job.';
                ApplicationArea = Jobs;
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action(Action1906922906)
            {
                RunObject = report "Jobs per Item";
                Caption = 'Jobs per Item';
                ToolTip = 'Run the Jobs per item report.';
                ApplicationArea = Jobs;
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action("Report Job Quote")
            {
                Caption = 'Preview Job Quote';
                ToolTip = 'Open the Job Quote report.';
                ApplicationArea = Jobs;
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
                ApplicationArea = Jobs;
                Image = SendTo;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    CODEUNIT.RUN(CODEUNIT::"Jobs-Send",Rec);
                end;
            }
            group(Action20)
            {
                Caption = 'Financial Management';
                Image = Report;
                action(Action1907574906)
                {
                    RunObject = report "Job WIP To G/L";
                    Caption = 'Job WIP to G/L';
                    ToolTip = 'View the value of work in process on the jobs that you select compared to the amount that has been posted in the general ledger.';
                    ApplicationArea = Jobs;
                    Promoted = false;
                    Image = Report;
                    PromotedCategory = Report;
                }
            }
            group(Action23)
            {
                Caption = 'History';
                Image = Report;
                action(Action1905285006)
                {
                    RunObject = report "Job - Transaction Detail";
                    Caption = 'Jobs - Transaction Detail';
                    ToolTip = 'View all postings with entries for a selected job for a selected period, which have been charged to a certain job. At the end of each job list, the amounts are totaled separately for the Sales and Usage entry types.';
                    ApplicationArea = Jobs;
                    Promoted = false;
                    Image = Report;
                    PromotedCategory = Report;
                }
                action(Action1901294206)
                {
                    RunObject = report "Job Register";
                    Caption = 'Job Register';
                    ToolTip = 'View one or more selected job registers. By using a filter, you can select only those register entries that you want to see. If you do not set a filter, the report can be impractical because it can contain a large amount of information. On the job journal template, you can indicate that you want the report to print when you post.';
                    ApplicationArea = Jobs;
                    Promoted = false;
                    Image = Report;
                    PromotedCategory = Report;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SETRANGE("Project Manager",USERID);
    end;
}
