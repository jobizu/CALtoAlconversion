page 75125 "IFS Tender Document Source"
{
    SourceTable = "IFS Tender Document Source";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No."; "Document No.")
                {
                }
                field("Tender Source ID"; "Tender Source ID")
                {
                }
                field(Description; Description)
                {
                }
                field("Url Link"; "Url Link")
                {
                }
                field("Date Published"; "Date Published")
                {
                }
            }
        }
    }
}
