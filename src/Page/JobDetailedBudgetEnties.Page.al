page 65110 "Job Detailed Budget Enties"
{
    Editable = false;
    Caption = 'Job Detailed Budget Enties';
    SaveValues = true;
    SourceTable = "Job Task";
    DataCaptionFields = "Job No.";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = ControlDescription;
                field("Job No."; "Job No.")
                {
                    ToolTip = 'Specifies the number of the related job.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    Style = Strong;
                    StyleExpr = StyleIsStrong;
                }
                field("Job Task No."; "Job Task No.")
                {
                    ToolTip = 'Specifies the number of the related job task.';
                    ApplicationArea = Jobs;
                    Style = Strong;
                    StyleExpr = StyleIsStrong;
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description of the job task. You can enter anything that is meaningful in describing the task. The description is copied and used in descriptions on the job planning line.';
                    ApplicationArea = Jobs;
                    Style = Strong;
                    StyleExpr = StyleIsStrong;
                }
                field("Schedule (Total Cost)"; "Schedule (Total Cost)")
                {
                    ToolTip = 'Specifies, in the local currency, the total budgeted cost for the job task during the time period in the Planning Date Filter field.';
                    ApplicationArea = Jobs;
                }
                field("Usage (Total Cost)"; "Usage (Total Cost)")
                {
                    Caption = 'Actual (Total Cost)';
                    ToolTip = 'Specifies, in local currency, the total cost of the usage of items, resources and general ledger expenses posted on the job task during the time period in the Posting Date Filter field.';
                    ApplicationArea = Jobs;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action56)
            {
                Caption = '&Job Task';
                Image = Task;
                action(JobPlanningLines)
                {
                    ShortcutKey = 'Shift+Ctrl+P';
                    Caption = 'Job &Planning Lines';
                    ToolTip = 'View all planning lines for the job. You use this window to plan what items, resources, and general ledger expenses that you expect to use on a job (budget) or you can specify what you actually agreed with your customer that they should pay for the job (billable).';
                    ApplicationArea = Jobs;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = JobLines;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        JobPlanningLine: Record "Job Planning Line";
                        JobPlanningLines: Page "Job Planning Lines";
                    begin
                        TESTFIELD("Job Task Type","Job Task Type"::Posting);
                        TESTFIELD("Job No.");
                        TESTFIELD("Job Task No.");
                        JobPlanningLine.FILTERGROUP(2);
                        JobPlanningLine.SETRANGE("Job No.","Job No.");
                        JobPlanningLine.SETRANGE("Job Task No.","Job Task No.");
                        JobPlanningLine.FILTERGROUP(0);
                        JobPlanningLines.SetJobTaskNoVisible(FALSE);
                        JobPlanningLines.SETTABLEVIEW(JobPlanningLine);
                        JobPlanningLines.RUN;
                    end;
                }
                action(JobTaskStatistics)
                {
                    RunObject = page "Job Task Statistics";
                    ShortcutKey = 'F7';
                    Caption = 'Job Task &Statistics';
                    ToolTip = 'View statistics for the job task.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("Job No."), "Job Task No." = field("Job Task No.");
                    Image = StatisticsDocument;
                }
                action(Action18)
                {
                    RunObject = page "Job Task Card";
                    ShortcutKey = 'Shift+F7';
                    Caption = 'Job &Task Card';
                    ToolTip = 'View detailed information about a job task, such as the description of the task and the type, which can be either a heading, a posting, a begin-total, an end-total, or a total.';
                    ApplicationArea = Jobs;
                    RunPageLink = "Job No." = field("Job No."), "Job Task No." = field("Job Task No.");
                    Image = Task;
                }
                separator(Action65)
                {
                    Caption = '-';
                }
                group(Action19)
                {
                    Caption = '&Dimensions';
                    Image = Dimensions;
                    action(Action66)
                    {
                        RunObject = page "Job Task Dimensions";
                        ShortcutKey = 'Shift+Ctrl+D';
                        Caption = 'Dimensions-&Single';
                        ToolTip = 'View or edit the single set of dimensions that are set up for the selected record.';
                        ApplicationArea = Dimensions;
                        RunPageLink = "Job No." = field("Job No."), "Job Task No." = field("Job Task No.");
                        Image = Dimensions;
                    }
                    action(Action21)
                    {
                        AccessByPermission = tabledata Dimension = R;
                        Caption = 'Dimensions-&Multiple';
                        ToolTip = 'View or edit dimensions for a group of records. You can assign dimension codes to transactions to distribute costs and analyze historical information.';
                        ApplicationArea = Dimensions;
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            JobTask: Record "Job Task";
                            JobTaskDimensionsMultiple: Page "Job Task Dimensions Multiple";
                        begin
                            CurrPage.SETSELECTIONFILTER(JobTask);
                            JobTaskDimensionsMultiple.SetMultiJobTask(JobTask);
                            JobTaskDimensionsMultiple.RUNMODAL;
                        end;
                    }
                }
            }
            group(Action35)
            {
                Caption = 'History';
                Image = History;
                action(Action6)
                {
                    RunObject = page "Job Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Job Ledger E&ntries';
                    ToolTip = 'View the job ledger entries.';
                    ApplicationArea = Jobs;
                    RunPageView = sorting("Job No.", "Job Task No.");
                    RunPageLink = "Job No." = field("Job No."), "Job Task No." = field("Job Task No.");
                    Image = JobLedger;
                }
            }
        }
    }

    var
        DescriptionIndent: Integer;
        StyleIsStrong: Boolean;

    procedure SetPurchLineFilters(var PurchLine: Record "Purchase Line"; JobNo: Code[20]; JobTaskNo: Code[20])
    begin
        ApplyPurchaseLineFilters(PurchLine,JobNo,JobTaskNo);
    end;

    trigger OnAfterGetRecord()
    begin
        DescriptionIndent := Indentation;
        StyleIsStrong := "Job Task Type" <> "Job Task Type"::Posting;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        ClearTempDim;
    end;
}
