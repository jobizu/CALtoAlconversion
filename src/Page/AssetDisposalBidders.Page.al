page 70106 "Asset Disposal Bidders"
{
    SourceTable = Bidders;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field(Response; Response)
                {
                }
                field(Name; Name)
                {
                }
                field("No. of Copies Submitted"; "No. of Copies Submitted")
                {
                }
                field("Physical Address"; "Physical Address")
                {
                }
                field("Postal Address"; "Postal Address")
                {
                }
                field(City; City)
                {
                }
                field("E-mail"; "E-mail")
                {
                }
                field("Telephone No"; "Telephone No")
                {
                }
                field("Mobile No"; "Mobile No")
                {
                }
                field("Contact Person"; "Contact Person")
                {
                }
                field("Fixed Asset No"; "Fixed Asset No")
                {
                }
                field("KBA Bank Code"; "KBA Bank Code")
                {
                }
                field("KBA Branch Code"; "KBA Branch Code")
                {
                }
                field("Bank account No"; "Bank account No")
                {
                }
                field("Bid Expiry Date"; "Bid Expiry Date")
                {
                }
                field("Proceed to Tech Evaluation"; "Proceed to Tech Evaluation")
                {
                }
                field("Tender Doc Receipt Date"; "Tender Doc Receipt Date")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000028)
            {
                Caption = 'Bidders';
                group(Action1000000012)
                {
                    Caption = 'Customer';
                    action(Action1000000014)
                    {
                        Caption = 'Create Customer';

                        trigger OnAction()
                        begin
                            // BiddersRec.SETRANGE(BiddersRec."Ref No.","Ref No.");
                            // BiddersRec.SETRANGE(BiddersRec."Proceed to Tech Evaluation",TRUE);
                            // IF BiddersRec.FIND('-') THEN
                            //  REPEAT
                            //   //CreateCustomer(BiddersRec);
                            //
                            //  UNTIL BiddersRec.NEXT=0;
                        end;
                    }
                }
            }
        }
    }
}
