page 70105 "Asset Disposal Quotation"
{
    SourceTable = "Procurement Request";
    SourceTableView = where("Process Type" = const("Low Value"));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field(No; No)
                {
                }
                field(Title; Title)
                {
                }
                field("Return Date"; "Return Date")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
            }
            part(Control1000000019; "Procurement Request Lines")
            {
                SubPageLink = "Requisition No" = field(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000016)
            {
                Caption = 'Asset Disposal';
                action(Action1000000018)
                {
                    RunObject = page "Tender Mandatory Requirements";
                    Caption = 'Mandatory Requirements';
                    RunPageLink = "Tender No" = field(No);
                }
                action(Action1000000017)
                {
                    RunObject = page "Asset Disposal Bidders";
                    Caption = 'Bidders';
                    RunPageLink = "Ref No." = field(No);
                }
                action(Action1000000004)
                {
                    Caption = 'Generate Orders';
                    Visible = false;

                    trigger OnAction()
                    var
                        QuotationLines: Record "Sales Line";
                    begin
                        /*
                        QuotationLines.SETRANGE(QuotationLines."Asset Disposal No","Asset Disposal No");
                        IF QuotationLines.FINDFIRST THEN
                         BEGIN
                           REPEAT
                            QuotationLines.CreateSalesOrder(QuotationLines);
                           UNTIL QuotationLines.NEXT=0;
                          MESSAGE('Orders Created successfully');
                         END;
                        */
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Process Type":="Process Type"::"Low Value";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        "Process Type":="Process Type"::"Low Value";
    end;
}
