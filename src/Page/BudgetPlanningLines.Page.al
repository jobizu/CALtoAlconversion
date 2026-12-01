page 65112 "Budget Planning Lines"
{
    Caption = 'Budget Planning Lines';
    SourceTable = "Project Budget Planning Line";
    DataCaptionExpression = Caption;
    PageType = ListPart;
    PromotedActionCategories = 'New,Process,Report,Outlook';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Project Budget ID"; "Project Budget ID")
                {
                    Editable = false;
                }
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field("Job Task No."; "Job Task No.")
                {
                    ToolTip = 'Specifies the number of the related job task.';
                    ApplicationArea = All;
                }
                field("Line Type"; "Line Type")
                {
                    ToolTip = 'Specifies the type of planning line.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Specifies the number of units of the resource, item, or general ledger account that should be specified on the planning line. If you later change the No., the quantity you have entered remains on the line.';
                    ApplicationArea = Jobs;
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Budget Type"; "Budget Type")
                {
                }
                field("Job Budget Templates"; "Job Budget Templates")
                {
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    Editable = true;
                }
                field("Total Cost"; "Total Cost")
                {
                    Visible = false;
                    Editable = true;
                }
                field("Total Cost (LCY)"; "Total Cost (LCY)")
                {
                    ToolTip = 'Specifies the total cost for the planning line. The amount is in the local currency.';
                    ApplicationArea = Jobs;
                    Editable = false;
                }
            }
        }
    }

    trigger OnInit()
    var
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        MailManagement: Codeunit "Mail Management";
    begin
    end;

    trigger OnOpenPage()
    var
        Job: Record Job;
    begin
        Type:=Type::"G/L Account";
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type:=Type::"G/L Account";
    end;
}
