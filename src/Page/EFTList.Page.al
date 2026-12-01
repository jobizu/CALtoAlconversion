page 57078 "EFT List"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "EFT Header";
    PageType = List;
    CardPageId = "Electronic Funds Transfer";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field(Transferred; Transferred)
                {
                }
                field("Date Transferred"; "Date Transferred")
                {
                }
                field("Time Transferred"; "Time Transferred")
                {
                }
                field("Transferred By"; "Transferred By")
                {
                }
                field("Date Entered"; "Date Entered")
                {
                }
                field("Time Entered"; "Time Entered")
                {
                }
                field("Entered By"; "Entered By")
                {
                }
                field(Remarks; Remarks)
                {
                }
                field("Payee Bank Name"; "Payee Bank Name")
                {
                }
                field("Bank  No"; "Bank  No")
                {
                }
                field("Salary Processing No."; "Salary Processing No.")
                {
                }
                field("Salary Options"; "Salary Options")
                {
                }
                field(Total; Total)
                {
                }
                field("Total Count"; "Total Count")
                {
                }
                field(RTGS; RTGS)
                {
                }
                field("Document No. Filter"; "Document No. Filter")
                {
                }
                field("Date Filter"; "Date Filter")
                {
                }
            }
        }
    }
}
