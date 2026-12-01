page 69500 "Case list"
{
    Editable = false;
    DeleteAllowed = false;
    SourceTable = "Cases Management";
    SourceTableView = where(Status = filter(Open), Enquiry = filter(true));
    PageType = List;
    CardPageId = "Cases Card";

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
                field("Type of cases"; "Type of cases")
                {
                }
                field("Member No"; "Member No")
                {
                }
                field("Member Name"; "Member Name")
                {
                }
                field("ID No"; "ID No")
                {
                }
                field(Gender; Gender)
                {
                }
                field("Recommended Action"; "Recommended Action")
                {
                }
                field("Case Description"; "Case Description")
                {
                }
                field("Caller Reffered To"; "Caller Reffered To")
                {
                    Caption = 'Case Escalated to:';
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
                field("Case Solved"; "Case Solved")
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
                field("Mode of Lodging the Complaint"; "Mode of Lodging the Complaint")
                {
                }
                field("Resource Assigned"; "Resource Assigned")
                {
                }
                field(Selected; Selected)
                {
                }
                field("Closed By"; "Closed By")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Loan No"; "Loan No")
                {
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Enquiry := TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Enquiry := TRUE;
    end;
}
