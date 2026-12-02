page 59044 "FA Transfer List"
{
    Editable = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Missing Table 39004377";
    SourceTableView = where(Posted = const(No));
    PageType = List;
    CardPageId = "Fixed Asset Transfer";

    layout
    {
        area(Content)
        {
            group("Group")
            {
                field("No."; "No.")
                {
                }
                field(Date; Date)
                {
                }
                field(Reason; Reason)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Status; Status)
                {
                }
                field("Time Posted"; "Time Posted")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Posted By"; "Posted By")
                {
                }
                field("Document No"; "Document No")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Transfer Type"; "Transfer Type")
                {
                }
                field("Transfer Code"; "Transfer Code")
                {
                }
                field(Description; Description)
                {
                }
                field(Transcode; Transcode)
                {
                }
                field(Transferred; Transferred)
                {
                }
            }
        }
    }
}
