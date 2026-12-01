page 75241 "PRN Personnel Qualification"
{
    SourceTable = "PRN Personnel Qualification";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Staff Role Code"; "Staff Role Code")
                {
                }
                field("Entry No"; "Entry No")
                {
                }
                field("Qualification Category"; "Qualification Category")
                {
                }
                field("Minimum Qualification Req"; "Minimum Qualification Req")
                {
                }
            }
        }
    }
}
