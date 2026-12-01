page 80005 "Quarterly Reporting Periods"
{
    SourceTable = "Quarterly Reporting Periods";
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
                field("Year Code"; "Year Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Reporting Start Date"; "Reporting Start Date")
                {
                }
                field("Reporting End Date"; "Reporting End Date")
                {
                }
                field("Current Year?"; "Current Year?")
                {
                }
            }
        }
    }
}
