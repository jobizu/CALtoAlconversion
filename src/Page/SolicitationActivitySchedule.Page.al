page 75027 "Solicitation Activity Schedule"
{
    Caption = 'Procurement Activity Schedule';
    SourceTable = "Solicitation Activity Schedule";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Activity Code"; "Activity Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Default Planned Duration"; "Default Planned Duration")
                {
                }
                field("Solicitation Type ID"; "Solicitation Type ID")
                {
                }
            }
        }
    }
}
