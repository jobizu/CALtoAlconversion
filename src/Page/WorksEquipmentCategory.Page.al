page 75100 "Works Equipment Category"
{
    SourceTable = "Works Equipment Category";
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
                field(Description; Description)
                {
                }
                field("No. of Equipment Types"; "No. of Equipment Types")
                {
                }
                field("No. of Equipment (Ongoing)"; "No. of Equipment (Ongoing)")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
