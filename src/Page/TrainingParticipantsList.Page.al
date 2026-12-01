page 69229 "Training Participants List"
{
    SourceTable = "Training Participants";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Training Code"; "Training Code")
                {
                    Editable = false;
                }
                field("Employee Code"; "Employee Code")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Job Description"; "Job Description")
                {
                }
                field(Objectives; Objectives)
                {
                }
                field(Bonded; Bonded)
                {
                }
            }
        }
    }
}
