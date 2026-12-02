table 69217 "HR Leave Planner Header"
{
    // BC29: Page 'Missing Page 39005556' is missing
    // LookupPageId = "Missing Page 39005556";
    // BC29: Page 'Missing Page 39005556' is missing
    // DrillDownPageId = "Missing Page 39005556";

    fields
    {
        field(1; "Application Code"; Code[20])
        {

            trigger OnValidate()
            begin
                //TEST IF MANUAL NOs ARE ALLOWED
                IF "Application Code" <> xRec."Application Code" THEN BEGIN
                  HRSetup.GET;
                  NoSeriesMgt.TestManual(HRSetup."Leave Planner Nos.");
                  "No series" := '';
                END;
            end;
        }
        field(2; Status; Option)
        {
            OptionCaption = 'New,Pending Approval,HOD Approval,HR Approval,Final Approval,Rejected,Canceled,Approved,On leave,Resumed,Posted';
            OptionMembers = New,"Pending Approval","HOD Approval","HR Approval",MDApproval,Rejected,Canceled,Approved,"On leave",Resumed,Posted;
            Editable = false;
        }
        field(3; "No series"; Code[30])
        {
        }
        field(4; Picture; Blob)
        {
        }
        field(5; Names; Text[100])
        {
        }
        field(6; "Supervisor Email"; Text[50])
        {
        }
        field(7; "Job Tittle"; Text[50])
        {
        }
        field(8; "User ID"; Code[50])
        {
        }
        field(9; "Employee No"; Code[20])
        {
        }
        field(10; Supervisor; Code[20])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(11; "Responsibility Center"; Code[10])
        {
            // BC29: Table 'Missing Table 39005929' is missing
            // TableRelation = "Missing Table 39005929".Field1;
        }
        field(13; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Department Code';
            NotBlank = false;
            Description = 'Stores the reference to the first global dimension in the database';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                /*
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.",1);
                DimVal.SETRANGE(DimVal.Code,"Global Dimension 1 Code");
                 IF DimVal.FIND('-') THEN
                    "Function Name":=DimVal.Name;
                 UpdateLines;
                 */
            end;
        }
        field(14; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Shortcut Dimension 2 Code';
            NotBlank = false;
            Description = 'Stores the reference of the second global dimension in the database';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin

                /*DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SETRANGE(DimVal.Code,"Shortcut Dimension 2 Code");
                 IF DimVal.FIND('-') THEN
                    "Budget Center Name":=DimVal.Name ;
                UpdateLines
                */
            end;
        }
        field(15; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Shortcut Dimension 3 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                /*
                DimVal.RESET;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SETRANGE(DimVal.Code,"Shortcut Dimension 3 Code");
                 IF DimVal.FIND('-') THEN
                    Dim3:=DimVal.Name
                */
            end;
        }
        field(16; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Shortcut Dimension 4 Code';
            Description = 'Stores the reference of the Third global dimension in the database';
            CaptionClass = '1,2,4';

            trigger OnValidate()
            begin
                /*
                DimVal.RESET;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SETRANGE(DimVal.Code,"Shortcut Dimension 4 Code");
                 IF DimVal.FIND('-') THEN
                    Dim4:=DimVal.Name
                  */
            end;
        }
        field(17; "Job Description"; Text[100])
        {
        }
        field(18; "Document Type"; Option)
        {
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Payment Voucher,Petty Cash,Imprest,Requisition,ImprestSurrender,Interbank,Receipt,Staff Claim,Staff Advance,AdvanceSurrender,Store Requisition,Employee Requisition,Leave Application,Transport Requisition,Training Requisition,Job Approval,Induction Approval,Disciplinary Approvals,Activity Approval,Exit Approval,Medical Claim Approval,Jv,BackToOffice ,Training Needs,EmpTransfer,LeavePlanner';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Induction Approval","Disciplinary Approvals","Activity Approval","Exit Approval","Medical Claim Approval",Jv,"BackToOffice ","Training Needs",EmpTransfer,LeavePlanner;
        }
    }
    keys
    {
        key(Key1; "Application Code")
        {
            Clustered = true;
        }
    }

    var
        PictureOutStream: OutStream;
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        HREmp: Record Employee;
        varDaysApplied: Integer;
        HRLeaveTypes: Record "HR Leave Types";
        BaseCalendarChange: Record "Base Calendar Change";
        ReturnDateLoop: Boolean;
        mSubject: Text[250];
        ApplicantsEmail: Text[30];
        SMTP: Codeunit "Email Message";
        smtpEmail: Codeunit Email;
        LeaveGjline: Record "HR Journal Line";
        "LineNo.": Integer;
        ApprovalComments: Record "Approval Comment Line";
        URL: Text[500];
        sDate: Record Date;
        Customized: Record "Base Calendar";
        HREmailParameters: Record "Hr E-Mail Parameters";
        HRLeavePeriods: Record "HR Leave Periods";
        HRJournalBatch: Record "HR Leave Journal Batch";
        DimVal: Record "Dimension Value";
        TEXT001: Label 'Days Approved cannot be more than applied days';

    procedure NotifyApplicant()
    begin
        HREmp.GET("Employee No");
        HREmp.TESTFIELD(HREmp."Company E-Mail");

        //GET E-MAIL PARAMETERS FOR GENERAL E-MAILS
        HREmailParameters.RESET;
        HREmailParameters.SETRANGE(HREmailParameters."Associate With",HREmailParameters."Associate With"::General);
        IF HREmailParameters.FIND('-') THEN
        BEGIN


             HREmp.TESTFIELD(HREmp."Company E-Mail");
             SMTP.Create(HREmp."Company E-Mail", HREmailParameters.Subject, 'Dear'+' '+ HREmp."First Name" +' '+
             HREmailParameters.Body+' '+"Application Code"+' '+ HREmailParameters."Body 2", TRUE);
             if not smtpEmail.Send(SMTP, Enum::"Email Scenario"::Default) then
                 Error(GetLastErrorText());


        MESSAGE('Leave applicant has been notified successfully');
        END;
    end;

    trigger OnInsert()
    begin
        //GENERATE NEW NUMBER FOR THE DOCUMENT
        IF "Application Code" = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Leave Planner Nos.");
          if "Application Code" = '' then begin
              "No series" := HRSetup."Leave Planner Nos.";
              if NoSeriesMgt.AreRelated(HRSetup."Leave Planner Nos.", xRec."No series") then
                  "No series" := xRec."No series";
              "Application Code" := NoSeriesMgt.GetNextNo("No series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Leave Planner Nos.");
        END;

        //GET APPLICANT DETAILS FROM HR EMPLOYEES TABLE AND COPY THEM TO THE LEAVE APPLICATION TABLE
        HREmp.RESET;
        HREmp.SETRANGE(HREmp."User ID",USERID);
        IF HREmp.FIND('-') THEN BEGIN
        "Employee No":=HREmp."No.";
        Names:=HREmp.FullName;
        "Job Tittle":=HREmp."Job Title";
        HREmp.GET(HREmp."No.");
        CLEAR(Picture);
        IF HREmp.Image.HASVALUE THEN BEGIN
          Picture.CREATEOUTSTREAM(PictureOutStream);
          HREmp.Image.EXPORTSTREAM(PictureOutStream);
        END;
        "User ID":=USERID;
        END ELSE BEGIN
        ERROR('User id'+' '+'['+USERID+']'+' has not been assigned to any employee. Please consult the HR officer for assistance')
        END;
        //GET LEAVE APPROVER DETAILS FROM USER SETUP TABLE COPY THEM TO THE LEAVE APPLICATION TABLE
        UserSetup.RESET;
        IF UserSetup.GET(USERID)THEN BEGIN
        UserSetup.TESTFIELD(UserSetup."Approver ID");
        Supervisor:=UserSetup."Approver ID";
        UserSetup.RESET;
        IF UserSetup.GET(Supervisor) THEN
        "Supervisor Email":=UserSetup."E-Mail";
        END;
    end;
}
