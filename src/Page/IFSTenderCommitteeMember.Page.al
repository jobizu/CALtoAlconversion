page 75124 "IFS Tender Committee Member"
{
    SourceTable = "IFS Tender Committee Member";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Document No."; "Document No.")
                {
                }
                field("Committee Type"; "Committee Type")
                {
                }
                field("Line No"; "Line No")
                {
                }
                field(Role; Role)
                {
                }
                field("Member No."; "Member No.")
                {
                }
                field("Member Name"; "Member Name")
                {
                }
                field(Designation; Designation)
                {
                    Visible = false;
                }
                field("ID/Passport No"; "ID/Passport No")
                {
                    Visible = false;
                }
                field("Tax Registration (PIN) No."; "Tax Registration (PIN) No.")
                {
                    Visible = false;
                }
                field("Member Email"; "Member Email")
                {
                }
                field("Telephone No."; "Telephone No.")
                {
                    Visible = false;
                }
                field("Staff  No."; "Staff  No.")
                {
                    Visible = false;
                }
                field(Destination; Destination)
                {
                }
                field("No. of Days"; "No. of Days")
                {
                }
                field("Total Amount"; "Total Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action16)
            {
                Caption = 'Line';
                action("Previous Appointments")
                {
                    RunObject = page "Previous Appointments line";
                    RunPageLink = "Member No." = field("Member No.");

                    trigger OnAction()
                    var
                        CommitteMember: Record "IFS Tender Committee Member";
                        CommitteMembers: Page "Previous Appointments line";
                    begin
                        TESTFIELD("Member No.");

                        CommitteMember.FILTERGROUP(2);
                        CommitteMember.SETRANGE("Member No.","Member No.");
                        CommitteMember.SETFILTER("Document No.",'%1<>',"Document No.");
                        CommitteMember.FILTERGROUP(0);
                        CommitteMembers.SETTABLEVIEW(CommitteMember);
                        CommitteMembers.EDITABLE :=FALSE;
                        CommitteMembers.RUN;
                    end;
                }
            }
        }
    }
}
