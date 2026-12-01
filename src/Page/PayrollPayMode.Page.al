page 69045 "Payroll Pay Mode"
{
    SourceTable = "Payroll Pay Mode";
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
            }
        }
    }
}
