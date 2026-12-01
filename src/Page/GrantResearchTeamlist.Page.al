page 65038 "Grant Research Team list"
{
    Editable = false;
    SourceTable = "Grant Research Team";
    PageType = List;
    CardPageId = "Grant Research Team Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Grant Opportunity ID"; "Grant Opportunity ID")
                {
                }
                field("Researcher ID"; "Researcher ID")
                {
                }
                field(Name; Name)
                {
                }
                field("Primary Role"; "Primary Role")
                {
                }
                field("Role Description"; "Role Description")
                {
                }
                field("Grant Name"; "Grant Name")
                {
                }
                field(Grantor; Grantor)
                {
                }
                field("Funding Decision"; "Funding Decision")
                {
                }
                field("Requested Amount(LCY)"; "Requested Amount(LCY)")
                {
                }
                field("Awarded Amount(LCY)"; "Awarded Amount(LCY)")
                {
                }
            }
        }
    }
}
