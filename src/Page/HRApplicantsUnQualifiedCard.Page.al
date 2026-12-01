page 69259 "HR Applicants UnQualified Card"
{
    SourceTable = "HR Job Applications";
    SourceTableView = where(Qualified = const(true));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Application No"; "Application No")
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field("Job Applied For"; "Job Applied For")
                {
                }
                field(Qualified; Qualified)
                {
                }
                field("Date of Interview"; "Date of Interview")
                {
                }
                field("From Time"; "From Time")
                {
                }
                field("To Time"; "To Time")
                {
                }
                field(Venue; Venue)
                {
                }
                field("Interview Type"; "Interview Type")
                {
                }
            }
        }
    }
}
