page 69047 "p9 Self Services"
{
    Editable = false;
    SourceTable = "Payroll PeriodX";
    PageType = List;
    CardPageId = "P9 Self Service";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("P9 Start Date"; "P9 Start Date")
                {
                }
                field("P9 End Date"; "P9 End Date")
                {
                }
            }
        }
    }
}
