page 75290 "Individual Preliminary Evaluat"
{
    Editable = false;
    DeleteAllowed = true;
    SourceTable = "Bid Evaluation Register";
    SourceTableView = where("Evaluation Type" = filter("Preliminary Evaluation"), "Evaluator Category" = const("Individual Evaluator"));
    PageType = List;
    CardPageId = "Indivual Preliminary Eval";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Evaluation Type"; "Evaluation Type")
                {
                }
                field("Evaluator Category"; "Evaluator Category")
                {
                }
                field("Evaluation Lead"; "Evaluation Lead")
                {
                }
                field("Evaluation Lead Name"; "Evaluation Lead Name")
                {
                }
                field("Bid No."; "Bid No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Bidder Name"; "Bidder Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Evaluation Date"; "Evaluation Date")
                {
                }
                field("Evaluation Venue"; "Evaluation Venue")
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Bid Scoring Document No."; "Bid Scoring Document No.")
                {
                }
                field("Bid Scoring Document Type"; "Bid Scoring Document Type")
                {
                }
                field("Bid Opening Register No."; "Bid Opening Register No.")
                {
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                }
                field("Tender Evaluation Deadline"; "Tender Evaluation Deadline")
                {
                }
                field("Appointed Bid Evaluation Commi"; "Appointed Bid Evaluation Commi")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Bid Envelop Type"; "Bid Envelop Type")
                {
                }
                field("Final Opening Done"; "Final Opening Done")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Preliminary Evaluation Score"; "Preliminary Evaluation Score")
                {
                }
                field("Weighted Technical Eval Score"; "Weighted Technical Eval Score")
                {
                }
                field("Technical Evaluation  Decision"; "Technical Evaluation  Decision")
                {
                }
                field("Weighted Financial Eval Score"; "Weighted Financial Eval Score")
                {
                }
                field("Award Decision"; "Award Decision")
                {
                }
                field("Tender Evaluation Comm Remarks"; "Tender Evaluation Comm Remarks")
                {
                }
            }
        }
    }
}
