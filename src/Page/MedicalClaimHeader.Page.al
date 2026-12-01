page 69273 "Medical Claim Header"
{
    Editable = true;
    SourceTable = "Medical Claim Header1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field("Claim No"; "Claim No")
                {
                }
                field("Claim Date"; "Claim Date")
                {
                    NotBlank = true;
                }
                field("Service Provider"; "Service Provider")
                {
                    NotBlank = true;
                }
                field("Service Provider Name"; "Service Provider Name")
                {
                    NotBlank = true;
                }
                field(Amount; Amount)
                {
                    NotBlank = true;
                }
                field(Settled; Settled)
                {
                }
                field("Cheque No"; "Cheque No")
                {
                }
                field(Claimant; Claimant)
                {
                }
                field("Fiscal Year"; "Fiscal Year")
                {
                }
                field(Status; Status)
                {
                }
                field("No. of Approvals"; "No. of Approvals")
                {
                }
            }
            part(Control1000000010; "Claim Lines")
            {
                SubPageLink = "Claim No" = field("Claim No");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1000000014)
            {
                Caption = 'Import';
                action(Action1000000006)
                {
                    Caption = 'Import Claim Lines';

                    trigger OnAction()
                    begin
                        //ImportClaims.RUN;
                    end;
                }
                action(Action1000000009)
                {
                    Caption = 'Send Approval Request';
                    Image = SendApprovalRequest;

                    trigger OnAction()
                    begin
                        //IF ApprovalMgt.SendMedClaimApprovalRequest(Rec) THEN;
                        MESSAGE('Approval Request has been sent Successfully');
                    end;
                }
                action(Action1000000008)
                {
                    Caption = 'Cancel Approval Request';

                    trigger OnAction()
                    begin
                        //IF ApprovalMgt.CancelMedClaimApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
            }
            group(Action1000000012)
            {
                Caption = 'Approvals';
            }
        }
    }

    var
        HRSetup: Record "Human Resources Setup";
        Link: Text[250];
        ApprovalMgt: Codeunit "Approvals Mgmt.";

    /*
    // NameDataTypeSubtypeLength ImportClaimsXMLportXMLport51511005
    */

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Claimant:=Claimant::"Service Provider";
    end;
}
