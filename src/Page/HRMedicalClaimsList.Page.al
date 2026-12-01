page 69264 "HR Medical Claims List"
{
    SourceTable = "HR Medical Claims";
    SourceTableView = where(Posted = filter(false));
    PageType = List;
    CardPageId = "HR Medical Claim Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Claim No"; "Claim No")
                {
                }
                field("Member No"; "Member No")
                {
                }
                field("Claim Type"; "Claim Type")
                {
                }
                field("Claim Date"; "Claim Date")
                {
                }
                field(Dependants; Dependants)
                {
                }
                field("Patient Name"; "Patient Name")
                {
                }
                field("Document Ref"; "Document Ref")
                {
                }
                field("Date of Service"; "Date of Service")
                {
                }
                field("Attended By"; "Attended By")
                {
                }
                field("Amount Charged"; "Amount Charged")
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }

    var
        Dependants: Record "HR Medical Schemes";
}
