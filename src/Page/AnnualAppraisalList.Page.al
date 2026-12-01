page 56208 "Annual Appraisal List"
{
    Editable = false;
    SourceTable = "Annual Appraisal";
    PageType = List;
    CardPageId = "Annual Appraisal";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field("Date created"; "Date created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Appraisal Period"; "Appraisal Period")
                {
                }
                field("Overall Quartely score"; "Overall Quartely score")
                {
                }
                field("Supervisor Name"; "Supervisor Name")
                {
                }
                field("Supervisor Designation"; "Supervisor Designation")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control20; Notes)
            {
            }
        }
    }
}
