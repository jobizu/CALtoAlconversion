page 57162 "Standing Imp Surrenders Appr"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = Payments;
    SourceTableView = where("Payment Type" = const("Standing Imprest Surrender"), Posted = const(false), Status = filter(Released));
    PageType = List;
    CardPageId = "App Standing Imprest Surrender";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                }
                field("Pay Mode"; "Pay Mode")
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field("Cheque Date"; "Cheque Date")
                {
                }
                field(Payee; Payee)
                {
                }
                field("Paying Bank Account"; "Paying Bank Account")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field(Status; Status)
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
                field(Project; Project)
                {
                }
                field("Project Description"; "Project Description")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Project Name"; "Project Name")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000020)
            {
                Ellipsis = true;
                Caption = '&Print';
                Promoted = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //DocPrint.PrintPurchHeader(Rec);


                    SETRANGE("No.","No.");
                    REPORT.RUN(59098,TRUE,TRUE,Rec)
                end;
            }
        }
    }
}
