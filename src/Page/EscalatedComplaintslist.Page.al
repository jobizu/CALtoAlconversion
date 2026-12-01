page 56090 "Escalated Complaints list"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Assigned), Enquiry = filter(false));
    PageType = List;
    CardPageId = "Escalated Complaints Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Enquiry Number"; "Enquiry Number")
                {
                    Caption = 'Complaints Nos';
                }
                field("Date of Complaint"; "Date of Complaint")
                {
                }
                field("Receiving Officer"; "Receiving Officer")
                {
                }
                field("Resource Assigned"; "Resource Assigned")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Case Solved"; "Case Solved")
                {
                }
                field("Closed By"; "Closed By")
                {
                }
            }
        }
    }
}
