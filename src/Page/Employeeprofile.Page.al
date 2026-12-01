page 69820 "Employee profile"
{
    SourceTable = Employee;

    layout
    {
        area(Content)
        {
            group(Control7)
            {
                Caption = 'Genral details';
                field("First Name"; "First Name")
                {
                }
                field("Middle Name"; "Middle Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field(Initials; Initials)
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Annual Leave Days"; "Annual Leave Days")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Leave Days B/F"; "Reimbursed Leave Days")
                {
                    Caption = 'Leave Days B/F';
                    Importance = Promoted;
                }
                field("Allocated Leave Days"; "Allocated Leave Days")
                {
                    Importance = Promoted;
                }
                field("Total (Leave Days)"; "Total (Leave Days)")
                {
                    Importance = Promoted;
                }
                field("Total Leave Taken"; "Total Leave Taken")
                {
                    Importance = Promoted;
                    Editable = false;
                }
                field("Leave Outstanding Bal"; "Leave Outstanding Bal")
                {
                }
                field("Leave Balance"; "Leave Balance")
                {
                    Importance = Promoted;
                    Enabled = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Print Leave Analysis")
            {
                Caption = 'Print Leave Analysis';
                Promoted = true;
                Image = Print;
                PromotedCategory = Category8;

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    RESET;
                    SETRANGE("User ID",USERID);
                    REPORT.RUN(69139,TRUE,TRUE,Rec);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        RESET;
        SETRANGE("User ID",USERID);
    end;
}
