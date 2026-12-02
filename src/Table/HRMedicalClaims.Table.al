table 69243 "HR Medical Claims"
{

    fields
    {
        field(1; "Member No"; Code[10])
        {
            TableRelation = Employee;
            Editable = true;

            trigger OnValidate()
            begin
                BankAcc.RESET;
                 BankAcc.SETRANGE(BankAcc."No.","Member No");
                 IF BankAcc.FINDFIRST THEN BEGIN
                  "Patient Name":=BankAcc."First Name";
                 END;
            end;
        }
        field(2; "Claim Type"; Option)
        {
            OptionMembers = Inpatient,Outpatient;
        }
        field(3; "Claim Date"; Date)
        {
            Editable = false;
        }
        field(4; "Patient Name"; Text[100])
        {
            Editable = false;
        }
        field(5; "Document Ref"; Text[50])
        {
        }
        field(6; "Date of Service"; Date)
        {

            trigger OnValidate()
            begin
                 IF "Date of Service">"Claim Date"THEN
                ERROR('Visit Date must be before or on the claim Date');
            end;
        }
        field(7; "Attended By"; Code[10])
        {
            TableRelation = Vendor."No.";
        }
        field(8; "Amount Charged"; Decimal)
        {
        }
        field(9; Comments; Text[250])
        {
        }
        field(10; "Claim No"; Code[10])
        {
            Editable = false;

            trigger OnValidate()
            begin

                IF "Claim No" <> xRec."Claim No" THEN BEGIN
                  HRSetup.GET;
                  NoSeriesMgt.TestManual(HRSetup."Medical Claims Nos");
                  "No. Series":= '';
                END;
            end;
        }
        field(11; Dependants; Code[50])
        {
            TableRelation = "HR Employee Kin"."Other Names" where("Employee Code" = field("Member No"));

            trigger OnValidate()
            begin
                MDependants.RESET;
                         MDependants.SETRANGE(MDependants."Employee Code",Dependants);
                          IF MDependants.FIND('-') THEN BEGIN
                         "Patient Name":=MDependants.SurName+' '+MDependants."Other Names";
                          END;
            end;
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
            Description = 'Stores the status of the record in the database';
            Editable = false;
        }
        field(3967; "No. Series"; Code[10])
        {
        }
        field(3968; "Amount Claimed"; Decimal)
        {

            trigger OnValidate()
            begin
                 IF "Amount Claimed">"Claim Limit"THEN
                ERROR('You cannot claim More than your Limit');

                IF "Amount Claimed">"Amount Charged" THEN
                  ERROR('You cannot bclaim more than the amount charged');


                 Balance:= "Claim Limit"-"Amount Claimed";
            end;
        }
        field(3969; "Hospital/Medical Centre"; Text[70])
        {
        }
        field(3970; "Claim Limit"; Decimal)
        {
        }
        field(3971; "User ID"; Code[50])
        {
            Editable = false;
        }
        field(3972; Balance; Decimal)
        {
        }
        field(3973; "FOSA Account"; Code[20])
        {
            Editable = false;
        }
        field(3974; "Bank Account"; Code[20])
        {
            TableRelation = "Bank Account"."No.";

            trigger OnValidate()
            begin
                Bank.RESET;
                Bank.SETRANGE(Bank."No.","Bank Account");
                IF Bank.FIND('-') THEN BEGIN
                  "Bank Name":=Bank.Name;
                END;
            end;
        }
        field(3975; "Bank Name"; Text[50])
        {
            Editable = false;
        }
        field(3976; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(3977; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(3978; Posted; Boolean)
        {
            Editable = false;
        }
        field(3979; "Date Posted"; Date)
        {
        }
        field(3980; "Posted By"; Code[30])
        {
        }
        field(3981; "Time Posted"; Time)
        {
        }
    }
    keys
    {
        key(Key1; "Member No", "Claim No")
        {
            Clustered = true;
        }
    }

    var
        MDependants: Record "HR Employee Kin";
        NoSeriesMgt: Codeunit "No. Series";
        HRSetup: Record "Human Resources Setup";
        BankAcc: Record Employee;
        HREmp: Record Employee;
        HRLeaveEntries: Record "HR Leave Ledger Entries";
        intEntryNo: Integer;
        "LineNo.": Integer;
        MedGjline: Record "HR Journal Line";
        Bank: Record "Bank Account";

    local procedure CreateLeaveLedgerEntries()
    begin
        TESTFIELD("Amount Claimed");
        HRSetup.RESET;
        IF HRSetup.FIND('-') THEN BEGIN

        MedGjline.RESET;
        MedGjline.SETRANGE("Journal Template Name",HRSetup."Leave Template");
        MedGjline.SETRANGE("Journal Batch Name",HRSetup."Leave Batch");
        MedGjline.DELETEALL;
          //Dave
        //HRSetup.TESTFIELD(HRSetup."Leave Template");
        //HRSetup.TESTFIELD(HRSetup."Leave Batch");

        HREmp.GET("Member No");
        //HREmp.TESTFIELD(HREmp."Company E-Mail");

        //POPULATE JOURNAL LINES

        "LineNo.":=10000;
        MedGjline.INIT;
        MedGjline."Journal Template Name":=HRSetup."Leave Template";
        MedGjline."Journal Batch Name":=HRSetup."Leave Batch";
        MedGjline."Line No.":="LineNo.";
        //MedGjline."Leave Period":='2014';
        MedGjline."Document No.":="Claim No";
        MedGjline."Staff No.":="Member No";
        MedGjline.VALIDATE(MedGjline."Staff No.");
        MedGjline."Posting Date":=TODAY;
        MedGjline."Leave Entry Type":=MedGjline."Leave Entry Type"::Negative;
        MedGjline."Leave Approval Date":=TODAY;
        MedGjline.Description:='Medical Claim Purpose';
        MedGjline."Claim Type":="Claim Type";
        MedGjline.Amount:="Amount Claimed";
        //------------------------------------------------------------
        //HRSetup.RESET;
        //HRSetup.FIND('-');
        HRSetup.TESTFIELD(HRSetup."Leave Posting Period[FROM]");
        HRSetup.TESTFIELD(HRSetup."Leave Posting Period[TO]");
        //------------------------------------------------------------
        //MedGjline."Leave Period Start Date":=HRSetup."Leave Posting Period[FROM]";
        //MedGjline."Leave Period End Date":=HRSetup."Leave Posting Period[TO]";
        //MedGjline."No. of Days":="Approved days";
        IF MedGjline.Amount<>0 THEN
        MedGjline.INSERT(TRUE);

        //Post Journal
        MedGjline.RESET;
        MedGjline.SETRANGE("Journal Template Name",HRSetup."Leave Template");
        MedGjline.SETRANGE("Journal Batch Name",HRSetup."Leave Batch");
        // BC29: Codeunit 55560 is missing
        // IF MedGjline.FIND('-') THEN BEGIN
        // CODEUNIT.RUN(CODEUNIT::Codeunit55560,MedGjline);
        // END;
        Status:=10;
        MODIFY;
        END;
    end;

    trigger OnInsert()
    begin
        IF "Claim No" = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Medical Claims Nos");
          if "Claim No" = '' then begin
              "No. Series" := HRSetup."Medical Claims Nos";
              if NoSeriesMgt.AreRelated(HRSetup."Medical Claims Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Claim No" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Medical Claims Nos");
        END;

        /*HREmp.RESET;
        HREmp.SETRANGE(HREmp."User ID",USERID);

        //populate employee  details

        "Member No":=HREmp."No.";
           // Gender:=HREmp.Gender;
           // "Application Date":=TODAY;
            "User ID":=USERID;
           // "Job Tittle":=HREmp."Job Title";
           // HREmp.CALCFIELDS(HREmp.Picture);
            //Picture:=HREmp.Picture;*/

            HREmp.RESET;
            HREmp.SETRANGE(HREmp."User ID",USERID);
            IF HREmp.FIND('-') THEN BEGIN
            "Patient Name":=HREmp."First Name"+' '+HREmp."Middle Name"+' '+HREmp."Last Name";
            "Member No":=HREmp."No.";
            "Claim Limit":=HREmp."Claim Limit";
            "User ID":=USERID;
            //"FOSA Account":=HREmp."Fosa Account"
            END;



        "Claim Date":=TODAY;

        /*IF "Claim Limit"=0 THEN
        ERROR('Your Claim Limit is Exhausted');*/
    end;
}
