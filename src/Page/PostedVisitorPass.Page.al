page 56069 "Posted Visitor Pass"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Visitors Pass";
    SourceTableView = where(Status = filter(Released));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Date of visit"; "Date of visit")
                {
                }
                field("Time of visit"; "Time of visit")
                {
                }
                field("Visitor Name"; "Visitor Name")
                {
                }
                field("ID No"; "ID No")
                {
                }
                field("Mobile No."; "Mobile No.")
                {
                }
                field(From; From)
                {
                }
                field("Officer to see No"; "Officer to see No")
                {
                }
                field("Officer to see Name"; "Officer to see Name")
                {
                }
                field(Reason; Reason)
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(Print)
            {
                Promoted = true;
                Image = PrintReport;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SETRANGE(No,No);
                    REPORT.RUN(56236,TRUE,TRUE,Rec);
                end;
            }
        }
    }
}
