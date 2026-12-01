page 56092 "Closed Complaints list"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Closed), Enquiry = filter(false));
    PageType = List;
    CardPageId = "Closed Complaints Card";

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
