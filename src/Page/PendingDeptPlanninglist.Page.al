page 59112 "Pending Dept Planning  list"
{
    Editable = false;
    SourceTable = Planning;
    PageType = List;
    CardPageId = "APP Deprt Evaluation Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Annual Workplan"; "Annual Workplan")
                {
                }
                field(Department; Department)
                {
                }
                field("Accounting Period"; "Accounting Period")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Responsible Employee"; "Responsible Employee")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
            }
        }
    }
}
