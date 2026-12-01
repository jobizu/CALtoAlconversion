page 59040 "Department Vehicle Allocation"
{
    SourceTable = "Department Vehicle Allocation";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Department; Department)
                {
                }
                field("Department Name"; "Department Name")
                {
                }
            }
        }
    }
}
