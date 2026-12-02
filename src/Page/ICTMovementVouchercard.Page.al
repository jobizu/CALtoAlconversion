page 56140 "ICT Movement Voucher card"
{
    SourceTable = "ICT Issuance Voucher";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = corec;
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Issued To User ID"; "Issued To User ID")
                {
                }
                field("Issued To No."; "Issued To No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Issued Date"; "Issued Date")
                {
                    Caption = 'Date of Movement';
                }
                field(Description; Description)
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Caption = 'Branch';
                }
                field(Directorate; Directorate)
                {
                }
                field(Department; Department)
                {
                }
                field("Division/Unit"; "Division/Unit")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Document Status"; "Document Status")
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Issued By"; "Issued By")
                {
                    Caption = 'Processed By';
                }
            }
            part(Control6; "Movement Voucher Lines")
            {
                SubPageLink = "No." = field("No."), Type = const(Movement);
                Editable = corec;
            }
        }
        area(FactBoxes)
        {
            systempart(Control17; Outlook)
            {
            }
            systempart(Control18; Notes)
            {
            }
            systempart(Control19; MyNotes)
            {
            }
            systempart(Control20; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Print)
            {
                Promoted = true;
                Image = Report;
                PromotedCategory = Report;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("No.","No.");
                    REPORT.RUN(56243,TRUE,TRUE,Rec);
                end;
            }
            action(SendApprovalRequest)
            {
                Caption = 'Send A&pproval Request';
                ToolTip = 'Request approval of the document.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                PromotedIsBig = true;
                Image = SendApprovalRequest;
                PromotedCategory = Category9;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                begin
                    TESTFIELD(Status,Status::Open);
                    Status:=Status::Released;
                    MODIFY(TRUE);
                    MESSAGE('Approved Successfully');
                    //IF CustomApprovalsMgmt.CheckIFSApprovalPossible(Rec) THEN
                      //CustomApprovalsMgmt.OnSendIFSForApproval(Rec);

                end;
            }
            action(CancelApprovalRequest)
            {
                Caption = 'Cancel Approval Re&quest';
                ToolTip = 'Cancel the approval request.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Image = CancelApprovalRequest;
                PromotedCategory = Category9;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                begin
                    TESTFIELD(Status,Status::Released);
                    Status:=Status::Open;
                    MODIFY(TRUE);
                    MESSAGE('Approval Request Cancelled');
                    //CustomApprovalsMgmt.OnCancelIFSApprovalRequest(Rec);
                    //WorkflowWebhookMgt.FindAndCancel(RECORDID);
                end;
            }
            action(Submit)
            {
                Caption = 'Move';
                Promoted = true;
                PromotedIsBig = true;
                Image = PostApplication;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    TESTFIELD(Status,Status::Released);
                    TESTFIELD(Posted,FALSE);
                    ICTIssuanceVoucherLines.RESET;
                    ICTIssuanceVoucherLines.SETRANGE("No.","No.");
                    ICTIssuanceVoucherLines.SETRANGE(Type,Type);
                    IF ICTIssuanceVoucherLines.FINDSET THEN BEGIN
                      REPEAT
                        ICTIssuanceEntries.INIT;
                        ICTIssuanceEntries."Entry No":=ICTIssuanceEntries."Entry No"+100;
                        ICTIssuanceEntries."No.":="No.";
                        ICTIssuanceEntries."Shortcut Dimension 1 Code":="Shortcut Dimension 1 Code";
                        ICTIssuanceEntries.Directorate:=Directorate;
                        ICTIssuanceEntries.Department:=Department;
                        ICTIssuanceEntries."Division/Unit":="Division/Unit";
                        ICTIssuanceEntries.Code:=ICTIssuanceVoucherLines.Code;
                        ICTIssuanceEntries.Description:=ICTIssuanceVoucherLines.Description;
                        ICTIssuanceEntries."Serial No.":=ICTIssuanceVoucherLines."Serial No.";
                        ICTIssuanceEntries."FA No":=ICTIssuanceVoucherLines."FA No";
                        ICTIssuanceEntries.Type:=ICTIssuanceVoucherLines.Type;
                        ICTIssuanceEntries."Reason For Movement":=ICTIssuanceVoucherLines."Reason For Movement";
                        ICTIssuanceEntries."Issued To User ID":="Issued To User ID";
                        ICTIssuanceEntries."Issued To No.":="Issued To No.";
                        ICTIssuanceEntries."Issued By":="Issued By";
                        ICTIssuanceEntries."Issued Date":="Issued Date";
                        ICTIssuanceEntries.Name:=Name;
                        ICTIssuanceEntries."Duration of Use":=ICTIssuanceVoucherLines."Duration of Use";
                        ICTIssuanceEntries."Duration of Use end date":=ICTIssuanceVoucherLines."Duration of Use end date";
                        ICTIssuanceEntries."Duration of Use start date":=ICTIssuanceVoucherLines."Duration of Use start date";
                        ICTIssuanceEntries."Previously Assigned Dpt":=ICTIssuanceVoucherLines."Dpt Current Assigned";
                        ICTIssuanceEntries."Previously Assigned To":=ICTIssuanceVoucherLines."Current Assigned Employee";
                        ICTIssuanceEntries.INSERT(TRUE);
                        UNTIL ICTIssuanceVoucherLines.NEXT=0;
                        ICTInventory.RESET;
                        ICTInventory.SETRANGE(Code,ICTIssuanceVoucherLines.Code);
                        IF ICTInventory.FINDSET THEN BEGIN
                          ICTInventory."Current Assigned Employee":="Issued To No.";
                          ICTInventory."Current Assigned Division/Unit":=Department;
                          ICTInventory.MODIFY(TRUE);
                         END;
                      END;
                    Posted:=TRUE;
                    "Posting Date":=TODAY;
                    MODIFY(TRUE);
                    MESSAGE('Moved Successfully');
                end;
            }
        }
    }

    var
        ICTIssuanceEntries: Record "ICT Issuance Entries";
        ICTIssuanceVoucherLines: Record "ICT Issuance Voucher Lines";
        ICTInventory: Record "ICT Inventory";
        corec: Boolean;

    trigger OnOpenPage()
    begin
        /*IF "Document Status"="Document Status"::Submitted THEN
          CurrPage.EDITABLE:=FALSE;
        MODIFY(TRUE);
        */

        corec:=TRUE;
        IF Status=Status::Released THEN
        corec:=FALSE;
    end;

    trigger OnAfterGetRecord()
    begin
        // IF "Document Status"="Document Status"::Submitted THEN
        //  CurrPage.EDITABLE:=FALSE;
        // MODIFY(TRUE);
        corec:=TRUE;
        IF Status=Status::Released THEN
        corec:=FALSE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type:=Type::Movement;
    end;
}
