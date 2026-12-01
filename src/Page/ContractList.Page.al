page 75283 "Contract List"
{
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = const("Blanket Order"), "Contract Status" = const(Signed));
    PageType = List;
    CardPageId = "Contract Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                }
                field("Buy-from Address"; "Buy-from Address")
                {
                }
                field("Buy-from Address 2"; "Buy-from Address 2")
                {
                }
                field("Buy-from City"; "Buy-from City")
                {
                }
                field("Buy-from Contact"; "Buy-from Contact")
                {
                }
                field("Buy-from Country/Region Code"; "Buy-from Country/Region Code")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Contract Description"; "Contract Description")
                {
                }
                field("Contract Start Date"; "Contract Start Date")
                {
                }
                field("Contract End Date"; "Contract End Date")
                {
                }
                field("Notice of Award No."; "Notice of Award No.")
                {
                }
                field("Awarded Bid No"; "Awarded Bid No")
                {
                }
                field("Award Tender Sum Inc Taxes"; "Award Tender Sum Inc Taxes")
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Contract Type"; "Contract Type")
                {
                }
                field("Governing Laws"; "Governing Laws")
                {
                }
                field("Contract Status"; "Contract Status")
                {
                }
                field("Procuring Entity (PE) Name"; "Procuring Entity (PE) Name")
                {
                }
                field("PE Representative"; "PE Representative")
                {
                }
                field("Your Reference"; "Your Reference")
                {
                }
            }
        }
    }
}
