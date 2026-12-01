page 69182 "Training Need Categories"
{
    SourceTable = "Training Need Categories";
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
                field(Blocked; Blocked)
                {
                }
            }
        }
    }
}
