page 69131 "Overtime Lines"
{
    SourceTable = "Overtime lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Day; Day)
                {
                }
                field("Overtime Type"; "Overtime Type")
                {
                }
                field("Start Time"; "Start Time")
                {
                }
                field("End Time"; "End Time")
                {
                }
                field("Work Done"; "Work Done")
                {
                }
            }
        }
    }

    var
        OvertimD: Record "Overtime lines";
        Overtim: Record "Overtime Header";
}
