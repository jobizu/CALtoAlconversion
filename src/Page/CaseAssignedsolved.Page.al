page 69508 "Case Assigned  solved"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Resolved), Enquiry = filter(true));
    PageType = List;
    CardPageId = "Cases solved card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Enquiry Number"; "Enquiry Number")
                {
                }
                field("Date of Complaint"; "Date of Complaint")
                {
                }
                field("Recommended Action"; "Recommended Action")
                {
                }
                field("Case Description"; "Case Description")
                {
                }
                field("Action Taken"; "Action Taken")
                {
                }
                field("Date To Settle Case"; "Date To Settle Case")
                {
                }
                field("Document Link"; "Document Link")
                {
                }
                field("Solution Remarks"; "Solution Remarks")
                {
                }
                field(Comments; Comments)
                {
                }
                field("Body Handling The Complaint"; "Body Handling The Complaint")
                {
                }
                field(Recomendations; Recomendations)
                {
                }
                field(Implications; Implications)
                {
                }
                field("Support Documents"; "Support Documents")
                {
                }
                field(Status; Status)
                {
                }
                field("Resource Assigned"; "Resource Assigned")
                {
                }
                field(Selected; Selected)
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Member No."; "Member No.")
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        SETRANGE("Resource Assigned",USERID);
    end;

    trigger OnOpenPage()
    begin
        SETRANGE("Resource Assigned",USERID);
    end;
}
