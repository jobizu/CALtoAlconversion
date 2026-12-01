page 56206 "Sup Quarterly Appraisal List"
{
    Editable = false;
    Caption = 'Supervisor Quarterly Appraisal List';
    SourceTable = "Quarterly Appraisal";
    PageType = List;
    CardPageId = "Sup Quartlerly Appraisal";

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
                field(Quarter; Quarter)
                {
                }
                field("Financial Year"; "Financial Year")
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
