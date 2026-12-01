page 75271 "Finance Evaluation Line"
{
    SourceTable = "Finance Evaluation Line";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Bidder No"; "Bidder No")
                {
                }
                field("Bidder Name"; "Bidder Name")
                {
                }
                field("Final Evaluated Bid Price"; "Final Evaluated Bid Price")
                {
                }
                field("Read-out Bid Price (A)"; "Read-out Bid Price (A)")
                {
                }
                field("Weighted Tech Score %"; "Weighted Tech Score %")
                {
                }
                field("Tech Evaluation Ranking"; "Tech Evaluation Ranking")
                {
                }
                field("Financial Evaluation Date"; "Financial Evaluation Date")
                {
                }
                field("Weighted Financial Score %"; "Weighted Financial Score %")
                {
                }
                field("Financial Evaluation Ranking"; "Financial Evaluation Ranking")
                {
                }
                field("Aggregate Weighted Score %"; "Aggregate Weighted Score %")
                {
                }
                field("Arithmetic Corrections (B)"; "Arithmetic Corrections (B)")
                {
                }
                field("Corrected Bid Price"; "Corrected Bid Price")
                {
                }
                field("Evaluation Committee Remarks"; "Evaluation Committee Remarks")
                {
                }
                field("Evaluation Committee Recomm"; "Evaluation Committee Recomm")
                {
                    Visible = false;
                }
            }
        }
    }
}
