page 75178 "Closed Prequalification Notice"
{
    Editable = false;
    Caption = 'Closed Prequalification Notices';
    SourceTable = "Request For Information";
    SourceTableView = where("Document Type" = const("Invitation For Prequalification"), Published = const(true), "RFI Document Status" = const(Closed));
    PageType = List;
    CardPageId = "IFP Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                    ToolTip = 'Link to  No Series on the E-Procurement Setup Table (Different No. Series shall be defined for different Request for Information e.g. IFP,EOI';
                }
                field(Description; Description)
                {
                }
                field("Tender Summary"; "Tender Summary")
                {
                }
                field("Primary Target Vendor Cluster"; "Primary Target Vendor Cluster")
                {
                    ToolTip = 'This is used for categorization of the prequalifications since the different supplier clusters may have different sets of unique requirements. NB: We separate Contractors because of the dedicated Contractors Portal used during Project execution';
                }
                field("Document Date"; "Document Date")
                {
                }
                field("External Document No"; "External Document No")
                {
                    ToolTip = 'For external references such as Memo etc';
                }
                field("Period Start Date"; "Period Start Date")
                {
                    ToolTip = 'Indicate the Prequalification Start Date (To define period of prequalification of the vendor)';
                }
                field("Period End Date"; "Period End Date")
                {
                    ToolTip = 'Indicate the Prequalification End Date (To define period of prequalification of the vendor)';
                }
                field(Status; Status)
                {
                }
                field("Tender Box Location Code"; "Tender Box Location Code")
                {
                }
                field("Prequalification Charge Code"; "Prequalification Charge Code")
                {
                }
                field(Published; Published)
                {
                }
                field(Name; Name)
                {
                }
                field("Name 2"; "Name 2")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Created by"; "Created by")
                {
                }
                field("Submission Start Date"; "Submission Start Date")
                {
                }
                field("Submission Start Time"; "Submission Start Time")
                {
                }
                field("Submission End Date"; "Submission End Date")
                {
                }
                field("Submission End Time"; "Submission End Time")
                {
                }
                field("No. of Submission"; "No. of Submission")
                {
                }
                field("Enforce Mandatory E-Receipt"; "Enforce Mandatory E-Receipt")
                {
                }
                field("Procurement Document Template"; "Procurement Document Template")
                {
                }
                field("Display Scoring Criteria Vendo"; "Display Scoring Criteria Vendo")
                {
                }
                field("RFI Scoring Template"; "RFI Scoring Template")
                {
                }
                field("Created Date/Time"; "Created Date/Time")
                {
                }
                field("Summarized Terms & Conditions"; "Summarized Terms & Conditions")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Global Dimension 3 Code"; "Global Dimension 3 Code")
                {
                }
                field(County; County)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control42; Outlook)
            {
            }
            systempart(Control43; Notes)
            {
            }
            systempart(Control44; MyNotes)
            {
            }
            systempart(Control45; Links)
            {
            }
        }
    }
}
