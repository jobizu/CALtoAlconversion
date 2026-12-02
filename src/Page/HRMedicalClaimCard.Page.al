page 69266 "HR Medical Claim Card"
{
    SourceTable = "HR Medical Claims";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Claim No"; "Claim No")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field("Member No"; "Member No")
                {
                    Caption = 'Employee No.';
                }
                field("Claim Type"; "Claim Type")
                {
                }
                field("Claim Date"; "Claim Date")
                {
                }
                field("Patient Name"; "Patient Name")
                {
                }
                field("Document Ref"; "Document Ref")
                {
                    Caption = 'Document No.(From Hospital)';
                }
                field("Date of Service"; "Date of Service")
                {
                    Caption = 'Visit Date(Hospital)';
                }
                field("Attended By"; "Attended By")
                {
                    Visible = false;
                }
                field(Comments; Comments)
                {
                }
                field(Dependants; Dependants)
                {
                }
                field("Amount Charged"; "Amount Charged")
                {
                }
                field("Amount Claimed"; "Amount Claimed")
                {
                }
                field("Hospital/Medical Centre"; "Hospital/Medical Centre")
                {
                }
                field("Claim Limit"; "Claim Limit")
                {
                    Editable = false;
                }
                field("User ID"; "User ID")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1000000026)
            {
                Caption = '&Functions';
                action(Post)
                {
                    Caption = 'Post Claim';
                    Promoted = true;
                    Image = PostPrint;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin



                        TESTFIELD("Claim Date");
                        TESTFIELD("Amount Claimed");

                        IF CONFIRM('Do you Wish to Post this transaction?',FALSE)=FALSE THEN BEGIN EXIT END;


                        ClaimJNL.INIT;
                        ClaimJNL."Document No.":="Document Ref";
                        ClaimJNL."Claim No":="Claim No";
                        ClaimJNL."Employee No":="Member No";
                        ClaimJNL."Employee Name":="Patient Name";
                        ClaimJNL."Claim Date":="Claim Date";
                        ClaimJNL."Hospital Visit Date":="Date of Service";
                        ClaimJNL."Claim Limit":="Claim Limit";
                        ClaimJNL."Balance Claim Amount":=Balance;
                        ClaimJNL."Amount Charged":="Amount Charged";
                        ClaimJNL."Amount Claimed":="Amount Claimed";
                        ClaimJNL.Comments:=Comments;
                        ClaimJNL."USER ID":=USERID;
                        ClaimJNL."Date Posted":=TODAY;
                        ClaimJNL."Time Posted":=TIME;
                        ClaimJNL.Posted:=TRUE;
                        ClaimJNL.INSERT;



                        "Date Posted":=TODAY;
                        "Time Posted":=TIME;
                        Posted:=TRUE;
                        "Posted By":=USERID;

                        MESSAGE('Transaction Posted Successfully');
                    end;
                }
                separator(Action1000000024)
                {
                }
                action(PrintNew)
                {
                    Caption = 'Print/Preview';
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Print;
                    PromotedCategory = Report;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Status,Status::Approved);
                        /*IF (Status=Status::Pending) OR  (Status=Status::"Pending Approval") THEN
                           ERROR('You cannot Print until the document is Approved'); */

                        PHeader2.RESET;
                        PHeader2.SETRANGE(PHeader2."Member No","Member No");
                        IF PHeader2.FINDFIRST THEN
                           REPORT.RUN(51516199,TRUE,TRUE,PHeader2);

                        /*RESET;
                        SETRANGE("No.","No.");
                        IF "No." = '' THEN
                          REPORT.RUNMODAL(51516000,TRUE,TRUE,Rec)
                        ELSE
                          REPORT.RUNMODAL(51516344,TRUE,TRUE,Rec);
                        RESET;
                        */
                    end;
                }
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Promoted = true;
                    Image = Approval;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        IF CONFIRM('Do you Wish to Cancel the approval request',FALSE)=FALSE THEN BEGIN EXIT END;/*DocumentType:=DocumentType::ImprestRequisition;
                        ApprovalEntries.SetRecordFilters(DATABASE::"Imprest Header",BC14Compatibility.ApprovalDocumentType(DocumentType),"No.");
                        ApprovalEntries.RUN;
                        */
                    end;
                }
                action("Send A&pproval Request")
                {
                    Caption = 'Send A&pproval Request';
                    Promoted = true;
                    Image = SendApprovalRequest;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        Text001: Label 'This Batch is already pending approval';
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        IF CONFIRM('Do you Wish to send this transaction for Approval',FALSE)=FALSE THEN BEGIN EXIT END;


                        /*
                        IF ApprovalsMgmt.CheckImprestRequisitionApprovalsWorkflowEnabled(Rec) THEN
                          ApprovalsMgmt.OnSendImprestRequisitionForApproval(Rec);
                        */
                    end;
                }
                action("Canel Approval Request")
                {
                    Promoted = true;
                    Image = Cancel;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalMgt.CancelBatchAppr(Rec,TRUE,TRUE) THEN;
                    end;
                }
            }
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        PHeader2: Record "HR Medical Claims";
        HREmp: Record Employee;
        EmpName: Text;
        EmpDept: Text;
        ClaimJNL: Record "HR Medical Claim Entries";

    local procedure FillVariables()
    begin
        //GET THE APPLICANT DETAILS

                                    HREmp.RESET;
                                    IF HREmp.GET("Member No") THEN
                                    BEGIN
                                    EmpName:=HREmp.FullName;
                                    EmpDept:=HREmp."Global Dimension 2 Code";
                                    END ELSE BEGIN
                                    EmpDept:='';
                                    END;
    end;

    trigger OnAfterGetRecord()
    begin
        //TO PREVENT USER FROM SEEING OTHER PEOPLES LEAVE APPLICATIONS
                                 SETFILTER("User ID",USERID);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //"Claim Type"='Outpatient';
    end;
}
