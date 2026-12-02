table 69124 "Training Needs"
{

    fields
    {
        field(1; "No."; Code[20])
        {
            NotBlank = true;

            trigger OnValidate()
            begin

                IF "No."<>xRec."No." THEN
                  BEGIN
                   NoSeriesMgt.TestManual(HrSetup."Training Need Nos.");
                  END;
            end;
        }
        field(2; Description; Text[200])
        {
            Caption = 'Task That Require Performance Improvement';
        }
        field(3; "Start Date"; Date)
        {
        }
        field(4; "End Date"; Date)
        {
        }
        field(5; "Duration Units"; Option)
        {
            OptionMembers = Hours,Days,Weeks,Months,Years;
        }
        field(6; Duration; Decimal)
        {
        }
        field(7; "Cost Of Training"; Decimal)
        {
            Caption = 'Agreed Estimated Cost';

            trigger OnValidate()
            begin
                IF Posted THEN BEGIN
                IF Duration <> xRec.Duration THEN BEGIN
                MESSAGE('%1','You cannot change the costs after posting');
                Duration := xRec.Duration;
                END
                END
            end;
        }
        field(8; Location; Text[100])
        {
        }
        field(9; Qualification; Code[30])
        {
            TableRelation = Qualification.Code;
            NotBlank = true;
        }
        field(10; "Re-Assessment Date"; Date)
        {
        }
        field(11; Source; Code[50])
        {
            TableRelation = "Training Source".Source;
            NotBlank = true;
        }
        field(12; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(13; Provider; Code[20])
        {
            TableRelation = Vendor."No.";
        }
        field(14; Post; Boolean)
        {
        }
        field(15; Posted; Boolean)
        {
            Editable = true;
        }
        field(16; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(17; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(18; Closed; Boolean)
        {
            Editable = false;
        }
        field(19; "Qualification Code"; Code[20])
        {
            TableRelation = Qualification.Code where(Code = field("Qualification Type"));

            trigger OnValidate()
            begin
                HRQualifications.SETRANGE(HRQualifications.Code,"Qualification Code");
                IF HRQualifications.FIND('-') THEN
                "Qualification Description":=HRQualifications.Description;
            end;
        }
        field(20; "Qualification Type"; Code[30])
        {
            TableRelation = "HR Models".Code where(Type = const("Qualification Type"));
            NotBlank = true;
        }
        field(21; "Qualification Description"; Text[50])
        {
        }
        field(22; "Training Applicants"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Training Participants" where("Training Code" = field("No.")));
        }
        field(23; "Training Applicants (Passed)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Training Requests" where("Course Title" = field("No."), "Training Evaluation Results" = const(Passed)));
        }
        field(24; "Training Applicants (Failed)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Training Requests" where("Course Title" = field("No."), "Training Evaluation Results" = const(Failed)));
        }
        field(25; "Provider Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field(Provider)));
        }
        field(26; "Job id"; Code[50])
        {
            TableRelation = "Company Jobs"."Job ID";
        }
        field(27; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center".Code;
        }
        field(28; "Budget Controlled"; Boolean)
        {
        }
        field(29; "G/L Account"; Code[10])
        {
            TableRelation = "G/L Account"."No." where("Expense Code" = field("Expense Code"));
        }
        field(30; "G/L Account Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("G/L Account")));
        }
        field(31; "Expense Code"; Code[10])
        {
        }
        field(32; "Bondage Required"; Boolean)
        {

            trigger OnValidate()
            begin
                TESTFIELD("Start Date");
                TESTFIELD("End Date");

                CLEAR("Bondage Start Date");
                CLEAR("Bondage Duration");
                CLEAR("Bondage Release Date");

                IF "Bondage Required" THEN
                BEGIN
                    "Bondage Start Date":="End Date";
                    VALIDATE("Bondage Duration");
                END;
            end;
        }
        field(33; Status; Option)
        {
            OptionMembers = New,"Pending Approval",Approved,Rejected,Submitted;
        }
        field(34; "Currency Code"; Code[20])
        {
            TableRelation = Currency.Code;
        }
        field(35; "Early Bonded Exit?"; Boolean)
        {
        }
        field(36; "Bondage Start Date"; Date)
        {
            Editable = false;
        }
        field(37; "Bondage Duration"; DateFormula)
        {

            trigger OnValidate()
            begin
                "Bondage Release Date":=CALCDATE("Bondage Duration","Bondage Start Date");
            end;
        }
        field(38; "Bondage Release Date"; Date)
        {
            Editable = false;
        }
        field(39; "Inclusive of Non Working Days"; Boolean)
        {

            trigger OnValidate()
            begin
                CalculateDate;
            end;
        }
        field(40; "No. of Training Cost Items"; Integer)
        {
            Enabled = false;
        }
        field(41; "Total Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Training Cost".Cost where("Training ID" = field("No.")));
            Editable = false;
        }
        field(43; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(44; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(45; Committee; Code[50])
        {
            TableRelation = Committees.Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF CommitteesRec.GET(Committee) THEN
                 "Committee Name" := CommitteesRec.Description;
            end;
        }
        field(46; "Committee Verdict"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Approved,Disapproved';
            OptionMembers = " ",Approved,Disapproved;
        }
        field(47; "Committee Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(48; "Updated By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Date Updated"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50; "Time Updated"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(51; "Category Code"; Code[20])
        {
            TableRelation = "Training Need Categories".Code where(Cadre = filter(false));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                NeedCategories.RESET;
                NeedCategories.SETRANGE(Code,"Category Code");
                IF NeedCategories.FINDSET THEN
                BEGIN
                  "Category Description" := NeedCategories.Description;
                END;
            end;
        }
        field(52; "Category Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(53; "Cadre Code"; Code[20])
        {
            TableRelation = "Training Need Categories".Code where(Cadre = filter(true));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                NeedCategories.RESET;
                NeedCategories.SETRANGE(Code,"Cadre Code");
                IF NeedCategories.FINDSET THEN
                BEGIN
                  "Cadre Description" := NeedCategories.Description;
                END;
            end;
        }
        field(54; "Cadre Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(55; "No to be Trained"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(56; "Prioritized Training"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(57; "Skill for Current Job"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'Skill for Current Job Performance';
        }
        field(58; "Skill for Career Progression"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(59; "Training Dates"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(60; "Type of Training"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,In-house Training,External Training';
            OptionMembers = " ","In-house Training","External Training";
        }
        field(61; Planned; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(62; "Planned By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(63; "Date Planned"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(64; "Time Planned"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(65; "Date Created"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(66; "Created By"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(67; "Time Created"; Time)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        Employee: Record Employee;
        OK: Boolean;
        NoSeriesMgt: Codeunit "No. Series";
        HrSetup: Record "Human Resources Setup";
        Trainingneeds: Record "Training Needs";
        HRLeaveApp: Record "HR Leave Application";
        HRQualifications: Record Qualification;
        Vend: Record Vendor;
        mDay: Integer;
        Is_Empty: Boolean;
        CommitteesRec: Record Committees;
        NeedCategories: Record "Training Need Categories";

    procedure CalculateDate()
    var
        HRDates: Codeunit "HR Dates";
    begin
        TESTFIELD("Start Date");

        IF "Start Date" <> 0D THEN
        BEGIN
            "Re-Assessment Date":=0D;
            // BC29: Duration is a Decimal, CALCDATE needs a date formula
            // "End Date":=CALCDATE(Duration,"Start Date");
        END;
    end;

    trigger OnInsert()
    begin
          HrSetup.GET;
          HrSetup.TESTFIELD(HrSetup."Training Need Nos.");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := HrSetup."Training Need Nos.";
              if NoSeriesMgt.AreRelated(HrSetup."Training Need Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HrSetup."Training Need Nos.");
        /*
        IF "Application Code" = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Leave Application Nos.");
          NoSeriesMgt.InitSeries(HRSetup."Leave Application Nos.",xRec."No series",0D,"Application Code","No series");
        END;
        */

        "Time Created" := TIME;
        "Date Created" := TODAY;
        "Created By" := USERID;
    end;
}
