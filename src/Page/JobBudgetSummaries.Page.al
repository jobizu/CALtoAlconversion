page 65109 "Job Budget Summaries"
{
    Editable = false;
    Caption = 'Job Budget Summaries';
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
                    ToolTip = 'Specifies the name of the person responsible for the job. You can select a name from the list of resources available in the Resource List window. The name is copied from the No. field in the Resource table. You can choose the field to see a list of resources.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
                field("Project Manager"; "Project Manager")
                {
                    ToolTip = 'Specifies the person assigned as the manager for this job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                }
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
}
