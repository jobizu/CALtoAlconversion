table 69220 "Training Requests"
{

    fields
    {
        field(1; Code; Code[20])
        {
            Editable = true;

            trigger OnValidate()
            begin
                IF "Employee No." <> xRec."Employee No." THEN BEGIN
                  HRSetup.GET;
                  NoSeriesMgt.TestManual(HRSetup."Training Application Nos.");
                  "No. Series":= '';
                END;
            end;
        }
        field(2; "Course Title"; Code[20])
        {
            TableRelation = "Training Needs"."No.";
            NotBlank = false;

            trigger OnValidate()
            begin
                HRTrainingNeeds.RESET ;
                IF HRTrainingNeeds.GET("Course Title") THEN
                BEGIN
                    Description:=HRTrainingNeeds.Description;
                    "Start DateTime":=HRTrainingNeeds."Start Date";
                    "End DateTime":=HRTrainingNeeds."End Date";
                    "Bondage Period" := HRTrainingNeeds."Bondage Duration";
                    "Duration Units":=HRTrainingNeeds."Duration Units";
                    Duration:=HRTrainingNeeds.Duration;
                    Cost:=HRTrainingNeeds."Cost Of Training";
                    "Purpose of Training":=FORMAT(HRTrainingNeeds."Need Source");
                    Location:=HRTrainingNeeds.Location;
                    Provider:=HRTrainingNeeds.Provider;
                    "Provider Name":=HRTrainingNeeds."Provider Name";
                    "Approved Cost" := HRTrainingNeeds."Cost Of Training";
                 END ELSE
                 BEGIN
                    Description:='';
                    "Start DateTime":=0D;
                    "End DateTime":=0D;
                    //"Duration Units":=0dt;
                   // Duration:=;
                    Cost:=0;
                    "Purpose of Training":='';
                    Location:='';
                    Provider:='';
                    "Provider Name":='';

                 END;

                CALCFIELDS("No. of Participants");
            end;
        }
        field(3; "Start DateTime"; Date)
        {
            Editable = false;
        }
        field(4; "End DateTime"; Date)
        {
            Editable = false;
        }
        field(5; "Duration Units"; Option)
        {
            Enabled = false;
            OptionMembers = Hours,Days,Weeks,Months,Years;
            Editable = false;
        }
        field(6; Duration; Decimal)
        {
            Editable = false;
        }
        field(7; Cost; Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF Posted THEN BEGIN
                IF Duration <> xRec.Duration THEN BEGIN
                ERROR('%1','You cannot change the costs after posting');
                Duration := xRec.Duration;
                END
                END
            end;
        }
        field(8; Location; Text[30])
        {
            Editable = false;
        }
        field(11; Posted; Boolean)
        {
            Editable = true;
        }
        field(12; Description; Text[100])
        {
            Editable = false;
        }
        field(28; "Training Evaluation Results"; Option)
        {
            OptionMembers = "Not Evaluated",Passed,Failed;
        }
        field(29; Year; Integer)
        {
        }
        field(30; Provider; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                Vend.RESET;
                Vend.SETRANGE(Vend."No.",Provider);
                IF Vend.FIND('-') THEN
                BEGIN
                    "Provider Name":=Vend.Name;
                END;
            end;
        }
        field(31; "Purpose of Training"; Text[100])
        {
        }
        field(32; Status; Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
            Editable = false;
        }
        field(33; "Employee No."; Code[10])
        {
            TableRelation = Employee."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF HREmp.GET("Employee No.") THEN
                BEGIN
                  "Employee Department":=HREmp."Global Dimension 2 Code";
                  "Employee Name":=HREmp.FullName;
                  "Date of First Appointment" := HREmp."Employment Date";
                  HREmp.CALCFIELDS(HREmp."Job Title");
                  Designation := HREmp."Job Title";
                END;
            end;
        }
        field(35; "Application Date"; Date)
        {
            Editable = false;
        }
        field(36; "No. Series"; Code[10])
        {
        }
        field(37; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(39; Recommendations; Code[20])
        {
        }
        field(40; "User ID"; Code[50])
        {
        }
        field(41; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center".Code;
        }
        field(42; "Employee Department"; Code[10])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(43; "Employee Name"; Text[50])
        {
        }
        field(44; "Provider Name"; Text[50])
        {
        }
        field(45; "Training Group No."; Code[10])
        {
            TableRelation = "Training Applications Group"."Line No.";
            NotBlank = true;
        }
        field(46; "No. of Participants"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Training Participants" where("Training Code" = field("Course Title")));
        }
        field(47; "Approved Cost"; Decimal)
        {
        }
        field(48; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(49; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(50; "Actual Start Date"; Date)
        {

            trigger OnValidate()
            var
                NullDate: DateFormula;
            begin
                /*IF Duration <> NullDate THEN
                IF "Actual Start Date" <> 0D THEN BEGIN
                "Actual End Date" := CALCDATE(Duration,"Actual Start Date");
                END
                ELSE
                "Actual End Date" :=  0D;
                */
            end;
        }
        field(51; "Actual End Date"; Date)
        {

            trigger OnValidate()
            begin
                IF FORMAT("Bondage Period")<> '' THEN
                IF "Actual End Date" <> 0D THEN BEGIN
                 "Bondage End Date":= CALCDATE("Bondage Period","Actual End Date");
                END
                ELSE
                "Bondage End Date" :=  0D;
            end;
        }
        field(52; "Bondage Period"; DateFormula)
        {

            trigger OnValidate()
            begin
                IF FORMAT("Bondage Period")<> '' THEN
                IF "Actual End Date" <> 0D THEN BEGIN
                 "Bondage End Date":= CALCDATE("Bondage Period","Actual End Date");
                END
                ELSE
                "Bondage End Date" :=  0D;
            end;
        }
        field(53; "Bondage End Date"; Date)
        {
        }
        field(54; "Estimated Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Training Cost".Cost where("Training ID" = field("Course Title")));
        }
        field(55; "Mode of study"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(56; "Date of First Appointment"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(57; Designation; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        HRTrainingNeeds: Record "Training Needs";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        mcontent: Label 'Status must be new on Training Application No.';
        mcontent2: Label '. Please cancel the approval request and try again';
        HREmp: Record Employee;
        Vend: Record Vendor;

    trigger OnInsert()
    begin
        IF Code = '' THEN BEGIN
             HRSetup.GET;
             HRSetup.TESTFIELD(HRSetup."Training Application Nos.");
             if Code = '' then begin
                 "No. Series" := HRSetup."Training Application Nos.";
                 if NoSeriesMgt.AreRelated(HRSetup."Training Application Nos.", xRec."No. Series") then
                     "No. Series" := xRec."No. Series";
                 Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
             end else
                 NoSeriesMgt.TestManual(HRSetup."Training Application Nos.");
        END;

         "User ID":=USERID;
         "Application Date":=TODAY;
    end;

    trigger OnDelete()
    begin

        IF Status <> Status::Open THEN
        ERROR(mcontent);
    end;
}
