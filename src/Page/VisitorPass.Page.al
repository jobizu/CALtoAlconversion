page 56064 "Visitor Pass"
{
    SourceTable = "Visitors Pass";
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
                field("Officers Comment"; "Officers Comment")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control18; Notes)
            {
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
            action(Post)
            {
                Promoted = true;
                Image = PostedMemo;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                      //Visitor.TESTFIELD(Visitor."Created By",USERID);
                       TESTFIELD(Reason);
                       TESTFIELD("Visitor Name");
                       TESTFIELD("ID No");
                       TESTFIELD("Officer to see Name");
                       TESTFIELD("Officers Comment");

                       MODIFY;

                    MESSAGE('Posted successfully');
                end;
            }
        }
    }

    var
        text001: Label 'Status must be Released to allow posting';
        Visitor: Record "Visitors Pass";
}
