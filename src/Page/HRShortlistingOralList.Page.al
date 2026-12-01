page 69270 "HR Shortlisting Oral List"
{
    Caption = 'HR Shortlisting for Oral Interview';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "Employee Requisitions";
    SourceTableView = where(Status = const(Approved), Closed = const(false));
    PageType = List;
    CardPageId = "HR Shortlisting Card-Oral";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Requisition No."; "Requisition No.")
                {
                }
                field("Job Description"; "Job Description")
                {
                }
                field("Requisition Date"; "Requisition Date")
                {
                }
                field(Requestor; Requestor)
                {
                }
                field("Reason For Request"; "Reason For Request")
                {
                }
                field(Closed; Closed)
                {
                }
                field("Closing Date"; "Closing Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1102755006; "HR Jobs Factbox")
            {
                SubPageLink = "Job ID" = field("Job ID");
            }
            systempart(Control1102755005; Outlook)
            {
            }
        }
    }
}
