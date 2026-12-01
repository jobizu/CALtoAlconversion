page 70067 "Financial Evaluation"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Quotations Evaluation";
    SourceTableView = where("Passes Technical?" = const(true), "Item Description" = filter(<> ''), created = const(true));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Ref No."; "Ref No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Financial Amount"; "Financial Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Proceed to Award?")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = WorkCenterLoad;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    rec5: Record "Procurement Request";
                begin
                       rec5.RESET;
                       rec5.GET("Ref No.");
                      IF rec5."In Award?"=TRUE THEN BEGIN
                        ERROR('The Quotation is already in award stage!');
                      END;

                    Rec.SETFILTER("Financial Amount",'<>%1',0);
                    IF Rec.FINDSET THEN BEGIN
                       rec5.RESET;
                       rec5.GET("Ref No.");
                       rec5."In Award?":=TRUE;
                       rec5.MODIFY;
                       MESSAGE('Please Proceed in a separate Window');
                       CurrPage.CLOSE;
                    END;
                    IF NOT Rec.FINDSET THEN BEGIN
                       ERROR('Please Fill in the Financial Amount(s).!!!');
                    END;
                end;
            }
        }
    }
}
