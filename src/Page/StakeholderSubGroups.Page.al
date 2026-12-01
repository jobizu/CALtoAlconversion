page 80007 "Stakeholder Sub-Groups"
{
    SourceTable = "Stakeholder Sub-Group";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Stakeholder Group"; "Stakeholder Group")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Stakeholders"; "No. of Stakeholders")
                {
                }
            }
        }
    }
}
