page 56085 "Complaints list"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Open), Enquiry = filter(false));
    PageType = List;
    CardPageId = "Complaints Card";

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
