page 56122 "Escalation Matrix"
{
    SourceTable = "ICT Helpdesk Escalation Matrix";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Officer Name"; "Officer Name")
                {
                }
                field("Reports To Officer Name"; "Reports To Officer Name")
                {
                }
            }
        }
    }
}
