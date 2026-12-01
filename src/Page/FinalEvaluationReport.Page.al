page 75274 "Final Evaluation  Report"
{
    Editable = false;
    SourceTable = "Bid Tabulation Header";
    SourceTableView = where("Document Type" = const("Evaluation Report"));
    PageType = List;
    CardPageId = "Final Evaluation Report Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("IFS Code"; "IFS Code")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Final Evaluation Report ID"; "Final Evaluation Report ID")
                {
                }
                field(Description; Description)
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Raised By"; "Raised By")
                {
                }
                field(Name; Name)
                {
                }
                field("Tender Committee Role"; "Tender Committee Role")
                {
                }
                field("Designation/Title"; "Designation/Title")
                {
                }
                field("Annual Procurement Plan ID"; "Annual Procurement Plan ID")
                {
                }
                field("Procurement Plan Date"; "Procurement Plan Date")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Procurement Plan Line No."; "Procurement Plan Line No.")
                {
                }
                field("Procurement Plan Entry No"; "Procurement Plan Entry No")
                {
                }
                field("Available Procurement Budget"; "Available Procurement Budget")
                {
                }
                field("Budget Narration"; "Budget Narration")
                {
                }
                field("Bid Opening Date"; "Bid Opening Date")
                {
                }
                field("Evaluation Completion Date"; "Evaluation Completion Date")
                {
                }
                field("Appointed Bid Opening Comm"; "Appointed Bid Opening Comm")
                {
                }
                field("Appointed Bid Evaluation Com"; "Appointed Bid Evaluation Com")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Professional Opinion ID"; "Professional Opinion ID")
                {
                }
                field("Awarded Bid No"; "Awarded Bid No")
                {
                }
                field("Awarded Bidder No."; "Awarded Bidder No.")
                {
                }
                field("Awarded Bidder Name"; "Awarded Bidder Name")
                {
                }
                field("Award Tender Sum Inc Taxes"; "Award Tender Sum Inc Taxes")
                {
                }
                field("Award Acceptance Deadline"; "Award Acceptance Deadline")
                {
                }
                field("Award Acceptance Response"; "Award Acceptance Response")
                {
                }
                field("Min. Contract Holding"; "Min. Contract Holding")
                {
                }
                field("Earliest Contract Issuance Dt"; "Earliest Contract Issuance Dt")
                {
                }
                field("Bidder NoA Response Type"; "Bidder NoA Response Type")
                {
                }
                field("Bidder NoA Response Date"; "Bidder NoA Response Date")
                {
                }
                field("No. of Post-Award Disputes"; "No. of Post-Award Disputes")
                {
                }
                field("Document Status"; "Document Status")
                {
                }
            }
        }
    }
}
