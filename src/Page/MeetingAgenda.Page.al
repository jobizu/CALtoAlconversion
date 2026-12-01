page 55005 "Meeting Agenda"
{
    SourceTable = Agenda;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Meeting Code"; "Meeting Code")
                {
                    Visible = false;
                }
                field("Agenda No"; "Agenda No")
                {
                }
                field(Description; Description)
                {
                }
                field(Comments; Comments)
                {
                }
            }
        }
    }
}
