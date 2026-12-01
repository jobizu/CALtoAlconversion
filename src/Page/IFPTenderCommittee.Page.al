page 75344 "IFP Tender Committee"
{
    SourceTable = "IFS Tender Committee";
    SourceTableView = where("Document Type" = const(IFP));
    PageType = List;
    CardPageId = "IFP Tender Committee Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Committee Type"; "Committee Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Appointment Effective Date"; "Appointment Effective Date")
                {
                }
                field("Appointing Authority"; "Appointing Authority")
                {
                }
                field("Tender Name"; "Tender Name")
                {
                }
                field("Approval Status"; "Approval Status")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Primary Directorate"; "Primary Directorate")
                {
                }
                field("Primary Department"; "Primary Department")
                {
                }
                field(Blocked; Blocked)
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
                field("IFS Code"; "IFS Code")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
            }
        }
    }
}
