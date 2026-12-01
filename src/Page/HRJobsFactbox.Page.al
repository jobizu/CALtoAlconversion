page 69247 "HR Jobs Factbox"
{
    SourceTable = "Company Jobs";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            field("Job ID"; "Job ID")
            {
            }
            field("Job Description"; "Job Description")
            {
            }
            field("No of Posts"; "No of Posts")
            {
            }
            field("Position Reporting to"; "Position Reporting to")
            {
            }
            field("Occupied Positions"; "Occupied Positions")
            {
            }
            field("Vacant Positions"; "Vacant Positions")
            {
            }
            field(Category; Category)
            {
            }
            field(Grade; Grade)
            {
            }
            field("Employee Requisitions"; "Employee Requisitions")
            {
            }
            field("Supervisor Name"; "Supervisor Name")
            {
            }
            field(Status; Status)
            {
            }
            field("Responsibility Center"; "Responsibility Center")
            {
            }
            field("Date Created"; "Date Created")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        VALIDATE("Vacant Positions");
    end;
}
