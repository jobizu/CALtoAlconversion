page 69230 "Leave Planner Lines"
{
    SourceTable = "HR Leave Planner Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Leave Type"; "Leave Type")
                {
                }
                field("Days Applied"; "Days Applied")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Return Date"; "Return Date")
                {
                }
                field("Applicant Comments"; "Applicant Comments")
                {
                }
                field("Request Leave Allowance"; "Request Leave Allowance")
                {
                }
                field(Reliever; Reliever)
                {
                }
                field("Reliever Name"; "Reliever Name")
                {
                }
                field("Approved days"; "Approved days")
                {
                }
                field("Date of Exam"; "Date of Exam")
                {
                }
                field("Details of Examination"; "Details of Examination")
                {
                }
            }
        }
    }
}
