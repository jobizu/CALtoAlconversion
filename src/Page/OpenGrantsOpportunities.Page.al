page 65056 "Open Grants Opportunities"
{
    Editable = false;
    Caption = 'Open Grants Opportunities';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Grant Funding Application";
    DelayedInsert = false;
    SourceTableView = where("Application Status" = filter("Not Started" | InProgress));
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Application No"; "Application No")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("FOA ID"; "FOA ID")
                {
                }
                field("External Document No"; "External Document No")
                {
                }
                field(Description; Description)
                {
                }
                field("Opportunity  Title"; "Opportunity  Title")
                {
                }
                field("Call Type"; "Call Type")
                {
                }
                field("Grant Type"; "Grant Type")
                {
                }
                field("Justification for Application"; "Justification for Application")
                {
                }
                field("Research Center"; "Research Center")
                {
                }
                field("Primary Research Program ID"; "Primary Research Program ID")
                {
                }
                field("Primary Research Area"; "Primary Research Area")
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Principal Investigator"; "Principal Investigator")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Requested Grant Amount"; "Requested Grant Amount")
                {
                }
                field("Requested Grant Amount(LCY)"; "Requested Grant Amount(LCY)")
                {
                }
                field("Awarded Grant Amount"; "Awarded Grant Amount")
                {
                }
                field("Awarded Grant Amount (LCY)"; "Awarded Grant Amount (LCY)")
                {
                }
                field("Application Status"; "Application Status")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created On"; "Created On")
                {
                }
                field("Closed Date"; "Closed Date")
                {
                }
                field("Grantor No."; "Grantor No.")
                {
                }
                field("Grantor Name"; "Grantor Name")
                {
                }
                field(Address; Address)
                {
                }
                field(Address2; Address2)
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Phone No"; "Phone No")
                {
                }
                field("Mobile Phone No"; "Mobile Phone No")
                {
                }
                field("Grantor Research Contact ID"; "Grantor Research Contact ID")
                {
                }
                field("Grantor Research Reviewer"; "Grantor Research Reviewer")
                {
                }
                field("Grantor Admin Contact ID"; "Grantor Admin Contact ID")
                {
                }
                field("Grantor Admin Name"; "Grantor Admin Name")
                {
                }
                field("Grantor Finance Contact ID"; "Grantor Finance Contact ID")
                {
                }
                field("Grantor Finance Contact"; "Grantor Finance Contact")
                {
                }
                field("Application Due Date"; "Application Due Date")
                {
                }
                field("Application Submitted Date"; "Application Submitted Date")
                {
                }
                field("Estimated Award Date"; "Estimated Award Date")
                {
                }
                field("Currency Factor"; "Currency Factor")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
            }
        }
    }
}
