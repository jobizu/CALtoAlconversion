page 70005 "Procurement Plan 1"
{
    DeleteAllowed = false;
    SourceTable = "G/L Budget Name";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                Editable = true;
                field(Name; Name)
                {
                    Editable = true;
                }
                field(Description; Description)
                {
                    Editable = true;
                }
                field("Department Filter"; "Department Filter")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
            }
            part(Control1000000008; "Procurement Plan Items")
            {
                SubPageLink = "Plan Year" = field(Name), "Department Code" = field("Department Filter");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000005)
            {
                Caption = 'Procurement Plan';
                action(Action1000000006)
                {
                    Caption = 'Request for Approval';
                    Visible = true;

                    trigger OnAction()
                    begin
                        SendForApproval() ;
                    end;
                }
                action("<Action1000000041>")
                {
                    Caption = 'Send Approval Request';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        // IF ApprovalMgt.SendPrcmntPlanApprovalRequest(Rec) THEN;
                    end;
                }
                action("<Action1000000042>")
                {
                    Caption = 'Cancel Approval Request';
                    Promoted = true;
                    Visible = true;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalMgt.CancelPrcmntPlaApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
                // BC29: Report 'Missing Report 57022' is missing
                // action(Action1000000007)
                // {
                    // RunObject = report "Missing Report 57022";
                    // Caption = 'Copy Procurement Plan';
                // }
                action("Import Procurement Plan")
                {
                    RunObject = xmlport "Import Procurement Plan";
                    Promoted = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;
                    PromotedOnly = true;
                }
            }
        }
    }

    var
        Approval: Record "G/L Budget Name";
        ApprovalMgt: Codeunit "Approvals Mgmt.";

    procedure SendForApproval()
    begin

        IF Rec.Status=Rec.Status::New THEN
            BEGIN
                Approval.RESET;
                //Approval.SETRANGE(Approval."No.",Rec."No.");
                Rec.Status:=Rec.Status::Approved;
               // Rec."Document Type":=Rec."Document Type"::"Approval Form";
               // "Prepared By":=DATABASE.USERID;
              //"Procurement Plan"."Department Code":="G/L Budget Name"."Department Filter" ;
                Rec.MODIFY;
            MESSAGE('Document Successfully sent for Approval');

            END;
    end;
}
