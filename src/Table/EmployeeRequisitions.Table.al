table 69227 "Employee Requisitions"
{
    LookupPageId = "Employee Requisitions List";
    DrillDownPageId = "Employee Requisitions List";

    fields
    {
        field(2; "Job ID"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;

            trigger OnValidate()
            begin
                HRJobs.RESET;
                IF HRJobs.GET("Job ID") THEN BEGIN
                  "Job Description":=HRJobs."Job Description";
                  "Vacant Positions":=HRJobs."Vacant Positions";
                  "Job Grade":=HRJobs.Grade;
                  "Global Dimension 2 Code":=HRJobs."Dimension 1";
                  "Job Supervisor/Manager":=HRJobs."Supervisor/Manager";
                  HRJobs."Responsibility Center":="Responsibility Center";
                END;

                HRJobs.RESET;
                HRJobs.SETRANGE(HRJobs."Job ID","Job ID");
                //HRJobs.SETFILTER(HRJobs.Status,'<>%1',HRJobs.Status::Approved);
                /*IF HRJobs.FIND('-') THEN BEGIN
                  "Job ID":='';
                  ERROR('The job position is not approved');
                END;
                */
                mDivision:='';
                mResponsibility:='';

                userSetup.RESET;
                userSetup.SETRANGE(userSetup."User ID",USERID);
                IF userSetup.FIND('-') THEN BEGIN
                 mDivision:=userSetup."Shortcut Dimension 3 Code";
                 mResponsibility:=userSetup."Responsibility Center";
                END;

                HRJobs.RESET;
                HRJobs.SETRANGE(HRJobs."Job ID","Job ID");
                HRJobs.SETFILTER(HRJobs."Dimension 2",'=%1',mDivision);
                HRJobs.SETFILTER(HRJobs."Responsibility Center",'=%1',mResponsibility);
                IF HRJobs.FIND('-') THEN
                 BEGIN
                //  message('success');
                 END
                ELSE BEGIN
                  "Job ID":='';
                  //ERROR('The job position chosen is not in your division');
                END;
            end;
        }
        field(3; "Requisition Date"; Date)
        {

            trigger OnValidate()
            begin
                IF (Rec."Requisition Date" - TODAY) < 0 THEN
                 MESSAGE('Days in the past are not allowed');
            end;
        }
        field(4; Priority; Option)
        {
            OptionCaption = 'High,Medium,Low';
            OptionMembers = High,Medium,Low;
        }
        field(5; Positions; Integer)
        {
        }
        field(6; Approved; Boolean)
        {

            trigger OnValidate()
            begin
                "Date Approved":=TODAY;
            end;
        }
        field(7; "Date Approved"; Date)
        {
        }
        field(8; "Job Description"; Text[200])
        {
            Editable = false;
        }
        field(9; Stage; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(10; Score; Decimal)
        {
            FieldClass = Normal;
        }
        field(11; "Stage Code"; Code[20])
        {
        }
        field(12; Qualified; Boolean)
        {
            FieldClass = Normal;
        }
        field(13; "Job Supervisor/Manager"; Code[20])
        {
        }
        field(14; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(15; "Job Title"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Turn Around Time"; Integer)
        {
            Editable = false;
        }
        field(21; "Grace Period"; Integer)
        {
        }
        field(25; Closed; Boolean)
        {
            Editable = false;
        }
        field(26; "Requisition Type"; Option)
        {
            OptionCaption = ' ,Internal,External,Both';
            OptionMembers = " ","Internal",External,Both;
        }
        field(27; "Closing Date"; Date)
        {
        }
        field(28; Status; Option)
        {
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(38; "Required Positions"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "Required Positions" > "Vacant Positions" THEN
                BEGIN
                    ERROR('Required positions exceed the total  no of Vacant Positions');
                END;

                IF "Required Positions" <= 0 THEN
                BEGIN
                    ERROR('Required positions cannot be Less Than or Equal to Zero');
                END;
            end;
        }
        field(39; "Vacant Positions"; Decimal)
        {
            Editable = false;
        }
        field(3949; "Reason for Request(Other)"; Text[100])
        {
        }
        field(3950; "Any Additional Information"; Text[100])
        {
        }
        field(3958; "Job Grade"; Text[100])
        {
            Editable = false;
        }
        field(3964; "Type of Contract Required"; Code[20])
        {
        }
        field(3965; "Reason For Request"; Option)
        {
            OptionMembers = "New Vacancy",Replacement,Retirement,Retrenchment,Demise,Other;
        }
        field(3966; Requestor; Code[50])
        {
            Editable = false;
        }
        field(3967; "No. Series"; Code[10])
        {
        }
        field(3968; "Requisition No."; Code[20])
        {
        }
        field(3969; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center".Code;
        }
        field(3970; "Shortlisting Comittee"; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; "Requisition No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Job ID", "Job Description")
        {
        }
    }

    var
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        HRJobs: Record "Company Jobs";
        HREmployeeReq: Record "Employee Requisitions";
        userSetup: Record "User Setup";
        mDivision: Code[50];
        mResponsibility: Code[50];

    trigger OnInsert()
    begin
        //GENERATE DOCUMENT NUMBER
        IF "Requisition No." = '' THEN BEGIN
          HRSetup.GET;
          HRSetup.TESTFIELD(HRSetup."Employee Requisition Nos.");
          if "Requisition No." = '' then begin
              "No. Series" := HRSetup."Employee Requisition Nos.";
              if NoSeriesMgt.AreRelated(HRSetup."Employee Requisition Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Requisition No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Employee Requisition Nos.");
        END;

        userSetup.RESET;
        userSetup.SETRANGE(userSetup."User ID",USERID);
        IF userSetup.FIND('-') THEN BEGIN
         mDivision:=userSetup."Shortcut Dimension 2 Code";
         mResponsibility:=userSetup."Responsibility Center";
        END;

        //POPULATE FIELDS
        Requestor:=USERID;
        "Requisition Date":=TODAY;
        "Responsibility Center":=mResponsibility;
        "Global Dimension 2 Code":=mDivision;
    end;

    trigger OnModify()
    begin
        userSetup.RESET;
        userSetup.SETRANGE(userSetup."User ID",USERID);
        IF userSetup.FIND('-') THEN BEGIN
         mDivision:=userSetup."Global Dimension 1 Code";
         mResponsibility:=userSetup."Responsibility Center";
        END;
    end;

    trigger OnDelete()
    begin

        IF Status<>Status::New THEN
        ERROR('You cannot delete this record if its status is'+' '+FORMAT(Status));
    end;
}
