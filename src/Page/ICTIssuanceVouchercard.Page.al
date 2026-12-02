page 56136 "ICT Issuance Voucher card"
{
    SourceTable = "ICT Issuance Voucher";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Issued To User ID"; "Issued To User ID")
                {
                    Caption = 'Raised by';
                }
                field("Issued To No."; "Issued To No.")
                {
                    Caption = 'No';
                }
                field(Name; Name)
                {
                }
                field("Leasing/Issuing"; "Leasing/Issuing")
                {
                }
                field("Issued Date"; "Issued Date")
                {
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
                    Visible = false;
                }
                field("Issued By"; "Issued By")
                {
                    Visible = false;
                }
            }
            part(Control6; "Issuance Voucher Lines")
            {
                SubPageLink = "No." = field("No."), Type = const(Issuance), "Leasing/Issuing" = const(Issuing);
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
                    REPORT.RUN(56242,TRUE,TRUE,Rec);
                end;
            }
            action(SendApprovalRequest)
            {
                Caption = 'Submit';
                ToolTip = 'Request approval of the document.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                PromotedIsBig = true;
                Image = SendElectronicDocument;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                begin
                    TESTFIELD(Status,Status::Open);
                    Status:=Status::Released;
                    "Document Status":="Document Status"::Submitted;
                    MODIFY(TRUE);
                    MESSAGE('Submitted Successfully');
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
                Visible = false;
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
                Caption = 'Issue';
                Promoted = true;
                Visible = Issuancevisibility;
                PromotedIsBig = true;
                Image = SendTo;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD(Status,Status::Released);
                    TESTFIELD("Document Status","Document Status"::Submitted);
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
                        //ICTIssuanceEntries."Receiving Officer Name":=ICTIssuanceVoucherLines."Current Assigned Employee";
                       // ICTIssuanceEntries."Receiving Officer":=ICTIssuanceVoucherLines."Dpt Current Assigned";
                        ICTIssuanceEntries.INSERT(TRUE);
                        //MESSAGE('%1',Description);
                        UNTIL ICTIssuanceVoucherLines.NEXT=0;
                        ICTInventory.RESET;
                        ICTInventory.SETRANGE(Code,ICTIssuanceVoucherLines.Code);
                        IF ICTInventory.FINDSET THEN BEGIN
                          ICTInventory."Current Assigned Employee":="Issued To No.";
                          ICTInventory."Current Assigned Division/Unit":=Department;
                          ICTInventory.Status:=ICTInventory.Status::Leased;
                          ICTInventory.MODIFY(TRUE);
                         END;
                      END;
                    Posted:=TRUE;
                    "Posting Date":=TODAY;
                    "Document Status":="Document Status"::Issued;
                    MODIFY(TRUE);
                    MESSAGE('Issued Successfully To %1',Name);
                end;
            }
            action("Return")
            {
                Promoted = true;
                Visible = Issuancevisibility;
                PromotedIsBig = true;
                Image = Return;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    TESTFIELD(Posted,TRUE);
                    TESTFIELD("Document Status","Document Status"::Issued);
                    ICTIssuanceVoucherLines.RESET;
                    ICTIssuanceVoucherLines.SETRANGE("No.","No.");
                    ICTIssuanceVoucherLines.SETRANGE(Type,Type);
                    IF ICTIssuanceVoucherLines.FINDSET THEN BEGIN
                      REPEAT
                      ICTInventory.RESET;
                        ICTInventory.SETRANGE(Code,ICTIssuanceVoucherLines.Code);
                        IF ICTInventory.FINDSET THEN BEGIN
                          ICTInventory."Current Assigned Employee":='';
                          ICTInventory."Current Assigned Division/Unit":='';
                          ICTInventory.Status:=ICTInventory.Status::Open;
                          ICTInventory.MODIFY(TRUE);
                          END;
                           UNTIL ICTIssuanceVoucherLines.NEXT=0;
                         END;
                    "Document Status":="Document Status"::Returned;
                    MODIFY(TRUE);
                    NotifyRequester(Rec);
                    MESSAGE('Items Returned Successfully');
                end;
            }
        }
    }

    var
        ICTIssuanceEntries: Record "ICT Issuance Entries";
        ICTIssuanceVoucherLines: Record "ICT Issuance Voucher Lines";
        ICTInventory: Record "ICT Inventory";
        corec: Boolean;
        ICTInventory2: Record "ICT Inventory";
        corec1: Boolean;
        corec2: Boolean;
        corec3: Boolean;
        UserSetup: Record "User Setup";
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        HREmailParameters: Record "Hr E-Mail Parameters";
        ICTSetup: Record "ICT Helpdesk Global Parameters";
        ObjCompany: Record "Company Information";
        Email2: Text;
        Issuancevisibility: Boolean;

    procedure NotifyRequester(ICTIssuanceVoucher: Record "ICT Issuance Voucher")
    var
        SMTPMailSetup: Record "Email Account" temporary;
        smtpmailsetupScenario: Codeunit "Email Scenario";
        Header: Text;
        SenderName: Text;
        SenderEmail: Text;
        emp: Record Employee;
        SMTPMail: Codeunit "Email Message";
        smtpmailEmail: Codeunit Email;
        UserSetup1: Record "User Setup";
        ReceiverEmail: Text;
        Email: Text;
        Body: Text;
    begin
        ICTSetup.GET();
        UserSetup.RESET;
        IF UserSetup.GET(USERID)THEN
          SenderName:=UserSetup."Employee Name";
        IF UserSetup1.GET(ICTIssuanceVoucher."Issued To User ID") THEN BEGIN
        ReceiverEmail:=UserSetup1."E-Mail";

          Email:=ICTSetup."ICT Email";
          Body:='<br>The item requsted under ticket number '+ICTIssuanceVoucher."No."+' has been received by '+SenderName+'.'+'</br>';
          Body:='<br>'+Body+' '+ 'Best Regards,'+'</br>';
          Body:= Body+' '+'ERP AUTOMATIC MAILS';
          SMTP.Create(Email, 'ICT Heldesk Notification', Body, TRUE);
          MESSAGE(Email);
          if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
              Error(GetLastErrorText());
          MESSAGE('ICT Issue notification sent successfully.');
          END ELSE
          ERROR('email not sent');

    end;

    trigger OnOpenPage()
    begin
        /*IF "Document Status"="Document Status"::Submitted THEN
          CurrPage.EDITABLE:=FALSE;
        MODIFY(TRUE);
        */
        corec:=TRUE;
        IF Status=Status::Released THEN
        corec:=FALSE;

        corec1:=TRUE;
        IF "Document Status"="Document Status"::Submitted THEN
        corec1:=FALSE;
        corec2:=TRUE;
        IF "Document Status"="Document Status"::Issued THEN
        corec2:=FALSE;
        corec3:=TRUE;
        IF "Document Status"="Document Status"::Open THEN
        corec3:=FALSE;

        Issuancevisibility:=FALSE;
        UserSetup.GET(USERID);
        IF UserSetup."ICT Officer"=TRUE THEN
         Issuancevisibility:=TRUE;

        //"Leasing/Issuing" :="Leasing/Issuing"::Issuing;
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
        Type:=Type::Issuance;
        "Document Status":="Document Status"::Open;
        "Leasing/Issuing":="Leasing/Issuing"::Issuing;
    end;
}
