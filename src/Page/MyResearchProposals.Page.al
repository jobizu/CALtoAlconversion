page 65089 "My Research Proposals"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Grant Funding Application";
    SourceTableView = where("Application Status" = const("Not Started"), "Approval Status" = filter(Open | "Pending Approval"));
    PageType = List;
    CardPageId = "Grant Funding Application Card";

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
                field("Requested Grant Amount(LCY)"; "Requested Grant Amount(LCY)")
                {
                }
                field("Awarded Grant Amount (LCY)"; "Awarded Grant Amount (LCY)")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Grant Admin Team Code"; "Grant Admin Team Code")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SETRANGE("Created By",USERID);
    end;
}
