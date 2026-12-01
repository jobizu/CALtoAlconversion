page 69109 "Job Requirement Lines"
{
    SourceTable = "Job Requirementx";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Qualification Type"; "Qualification Type")
                {
                }
                field("Job Requirements"; "Job Requirements")
                {
                }
                field(Priority; Priority)
                {
                }
            }
        }
    }
}
