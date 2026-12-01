page 75252 "Tender Addendum Bidder"
{
    SourceTable = "Tender Addendum Bidder";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Addendum Notice No."; "Addendum Notice No.")
                {
                }
                field("IFS No."; "IFS No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Primary Email"; "Primary Email")
                {
                }
                field("Addendum e-Notice Sent"; "Addendum e-Notice Sent")
                {
                }
                field("e-Notice Sent Date/Time"; "e-Notice Sent Date/Time")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action11)
            {
                action("Suggest Intention-To-Bid Vendors")
                {

                    trigger OnAction()
                    begin
                        TenderAddendum.RESET;
                        TenderAddendum.SETRANGE("Addendum Notice No.","Addendum Notice No.");
                        IF TenderAddendum.FINDSET THEN
                        Procurement.suggestIntentionToBidVends(TenderAddendum);
                    end;
                }
                action("Send Addendum e-Notice")
                {

                    trigger OnAction()
                    begin
                        TenderAddendum.RESET;
                        TenderAddendum.SETRANGE("Addendum Notice No.","Addendum Notice No.");
                        IF TenderAddendum.FINDSET THEN
                        Procurement.SendAddendumNotice(TenderAddendum);
                    end;
                }
            }
        }
    }

    var
        Procurement: Codeunit "Procurement Processing";
        TenderAddendum: Record "Tender Addendum Notice";
}
