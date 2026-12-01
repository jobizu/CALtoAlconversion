page 75222 "Unsuccessful EOI Responses"
{
    Caption = 'Unsuccessful EOI Responses';
    SourceTable = "RFI Response";
    SourceTableView = where("Document Type" = const("EOI Response"), "Final Evaluation Score" = const(Fail));
    PageType = List;
    CardPageId = "EOI Response Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No."; "Document No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("RFI Document No."; "RFI Document No.")
                {
                }
                field("Vendor Representative Name"; "Vendor Representative Name")
                {
                }
                field("Vendor Repr Designation"; "Vendor Repr Designation")
                {
                }
                field("Vendor Address"; "Vendor Address")
                {
                }
                field("Vendor Address 2"; "Vendor Address 2")
                {
                }
                field(City; City)
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(County; County)
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Special Group Vendor"; "Special Group Vendor")
                {
                }
                field("Special Group Category"; "Special Group Category")
                {
                }
                field("Final Evaluation Score"; "Final Evaluation Score")
                {
                }
                field("Document Status"; "Document Status")
                {
                }
                field("Date Submitted"; "Date Submitted")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
        }
    }
}
