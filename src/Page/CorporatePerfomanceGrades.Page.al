page 80032 "Corporate Perfomance Grades"
{
    SourceTable = "Corporate Perfomance Grades";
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
                field("Min Score (%) Per. Contract"; "Min Score (%) Per. Contract")
                {
                }
                field("Max Score (%) Per. Contract"; "Max Score (%) Per. Contract")
                {
                }
            }
        }
    }
}
