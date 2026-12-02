table 56204 "Annual Appraisal"
{

    fields
    {
        field(1; No; Code[20])
        {
            Editable = false;
        }
        field(2; "Date created"; Date)
        {
            Editable = false;
        }
        field(3; "Time Created"; Time)
        {
            Editable = false;
        }
        field(4; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(5; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
        }
        field(6; "Employee Name"; Text[250])
        {
        }
        field(7; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                DimensionVal.RESET;
                DimensionVal.SETRANGE(Code,"Global Dimension 1 Code");
                IF DimensionVal.FINDSET THEN
                BEGIN
                  "Department Name" := DimensionVal.Name;
                END;
            end;
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                DimensionVal.RESET;
                DimensionVal.SETRANGE(Code,"Global Dimension 2 Code");
                IF DimensionVal.FINDSET THEN
                BEGIN
                  "Depot Name" := DimensionVal.Name;
                END;
            end;
        }
        field(9; Quarter; Option)
        {
            OptionCaption = ' ,Quarter 1,Quarter 2,Quarter 3,Quarter 4';
            OptionMembers = " ","Quarter 1","Quarter 2","Quarter 3","Quarter 4";
        }
        field(10; "Appraisal Period"; Code[20])
        {
            TableRelation = "Appraisal  Period";
            Caption = 'Appraisal Period';

            trigger OnValidate()
            begin
                //add start date and end date for the appraisal period
                AppPeriod.RESET;
                AppPeriod.SETRANGE(Period,"Appraisal Period");
                IF AppPeriod.FINDSET THEN
                BEGIN
                  "From Date" := AppPeriod."Start Date";
                  "To Date" := AppPeriod."End Date";
                END;


                //add the departmental objectives
                ObjHeader.RESET;
                ObjHeader.SETRANGE("Global Dimension 1 Code","Global Dimension 1 Code");
                ObjHeader.SETRANGE("Appraisal Period","Appraisal Period");
                //ObjHeader.SETRANGE(Rating,FALSE);
                IF ObjHeader.FINDSET THEN
                BEGIN
                  ObjLines.RESET;
                  ObjLines.SETRANGE(Code,ObjHeader.Code);
                  IF ObjLines.FINDSET THEN
                  BEGIN
                    REPEAT
                      //IF
                     /*Objectives.INIT;
                      Objectives."Appraisal No" := No;
                      Objectives."Line No." := ObjLines."Line No";
                      Objectives.Objectives := ObjLines.Objective;
                      Objectives.INSERT;*/



                      //insert the objectives in the apparaisal lines
                      //added on 08/08/2018
                      AppraisalLines.INIT;
                      AppraisalLines."Appraisal No" := No;
                      AppraisalLines."Line No." := ObjLines."Line No";
                      AppraisalLines."Performance Objectives" := ObjLines.Objective;
                      AppraisalLines.INSERT;
                    UNTIL ObjLines.NEXT=0;
                  END;
                END;

                //add the ratings per period
                ObjHeader1.RESET;
                ObjHeader1.SETRANGE("Appraisal Period","Appraisal Period");
                ObjHeader1.SETRANGE(Rating,TRUE);
                IF ObjHeader1.FINDSET THEN
                BEGIN
                  ObjLines1.RESET;
                  ObjLines1.SETRANGE(Code,ObjHeader1.Code);
                  IF ObjLines1.FINDSET THEN
                  BEGIN
                    REPEAT
                      Objectives1.INIT;
                      Objectives1."Appraisal No" := No;
                      Objectives1."Line No." := ObjLines1."Line No";
                      Objectives1.Objectives := ObjLines1.Objective;
                      Objectives1.Description := ObjLines1.Description;
                      Objectives1.Rating := ObjLines1.Rating;
                      Objectives1."Rating %" :=  ObjLines1."Rating %";
                      Objectives1.Rate := TRUE;
                      Objectives1.INSERT;
                    UNTIL ObjLines1.NEXT=0;
                  END;
                END;
            end;
        }
        field(11; "Overall Quartely score"; Decimal)
        {
            Editable = false;
        }
        field(12; "Additional Assignment"; Blob)
        {
        }
        field(13; Remarks; Blob)
        {
        }
        field(14; "Supervisor Code"; Code[10])
        {
        }
        field(15; "Supervisor Name"; Text[100])
        {
        }
        field(16; "Supervisor Designation"; Text[100])
        {
        }
        field(17; Status; Option)
        {
            OptionCaption = 'Open,Sent to supervisor,Appraisee Comments,Supervisor Comments,Second Supervisor,Recommendation,Completed,Rejected,Cancelled';
            OptionMembers = Open,"Sent to supervisor","Appraisee Comments","Supervisor Comments","Second Supervisor",Recommendation,Completed,Rejected,Cancelled;
        }
        field(18; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(19; "Current Designation"; Text[100])
        {
        }
        field(20; "Terms of service"; Text[100])
        {
        }
        field(21; "Acting Appointment"; Text[150])
        {
            Caption = 'Acting Appointment/Special Duty';
        }
        field(22; "Appraisee comments"; Text[10])
        {
            Caption = 'Appraisee comments on performance';
        }
        field(24; "Supervisor Comments"; Text[150])
        {
            Caption = 'Supervisor Comments on performance';
        }
        field(25; "Reward Type Recommended"; Text[150])
        {
        }
        field(26; "Other Interventions"; Text[150])
        {
        }
        field(27; "Duration in present position"; Decimal)
        {
        }
        field(28; "Length of service"; Decimal)
        {
        }
        field(29; "Total score Supervisor"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Annual  Appraisal Lines"."Rating Supervisor (%)" where("Appraisal No" = field(No)));
            Caption = 'Total score Supervisor';
        }
        field(30; "Mean Appraisal score"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Annual  Appraisal Lines"."Rating Supervisor (%)" where("Appraisal No" = field(No)));
        }
        field(31; "Previous score"; Decimal)
        {
            Caption = 'Appraisal score for the previous Period';
        }
        field(32; "Supervisor comments on targets"; Text[10])
        {
            Caption = 'Second Supervisor comments on targets';
        }
        field(33; "Discussion help you"; Option)
        {
            Caption = 'Did Discussion help you?';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(34; "Discussion take place"; Option)
        {
            Caption = 'Did performance related discussions with your supervisor take place during the reporting period?';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(35; "General comments by Appraisee"; Text[10])
        {
        }
        field(36; "General comments by supervisor"; Text[10])
        {
        }
        field(37; "Comments by second supervisor"; Text[10])
        {
        }
        field(38; "Recommended reward or sanction"; Option)
        {
            OptionCaption = ' ,A bonus of one month''s basic and a commendation letter for excellent performance will be awarded will be awarded upon approval by the authorized officer,A commendation letter for good performance,Warning/cautionary letter for poor performance,Dismissal/termination of appointment for very poor performance,Extension of probation as applicable,Other';
            OptionMembers = " ","A bonus of one month's basic and a commendation letter for excellent performance will be awarded wil_69990838","A commendation letter for good performance","Warning/cautionary letter for poor performance","Dismissal/termination of appointment for very poor performance","Extension of probation as applicable",Other;
        }
        field(39; "Other recommendation"; Text[150])
        {
        }
        field(40; Recommendation; Text[150])
        {
            Caption = 'Recommendation by the Performance Management Committee';
        }
        field(41; "Meeting held on"; Date)
        {
        }
        field(42; "Minutes No."; Code[50])
        {
        }
        field(43; "Comments by Managing Director"; Text[10])
        {
        }
        field(44; "CompetenceTotal Overall rating"; Decimal)
        {
            Caption = 'Competence Total Overall rating';
        }
        field(45; Mission; Text[250])
        {
        }
        field(46; Vision; Text[250])
        {
        }
        field(47; "Core Values"; Text[250])
        {
        }
        field(48; "From Date"; Date)
        {
        }
        field(49; "To Date"; Date)
        {
        }
        field(50; "Department Name"; Code[100])
        {
            Editable = true;
        }
        field(51; "Total score self rating"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Annual  Appraisal Lines"."Rating Self (%)" where("Appraisal No" = field(No)));
            Caption = 'Total score self rating';
            Editable = false;
        }
        field(52; "Competency/skill Total"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Values Appraisal"."Self Rating" where("Appraisal No" = field(No)));
            Editable = false;
        }
        field(53; "Actual of Eighty"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Annual  Appraisal Lines"."Actual of Eighty" where("Appraisal No" = field(No)));
            Editable = false;
        }
        field(54; "Second Supervisor Code"; Code[10])
        {
        }
        field(55; "Second Supervisor Name"; Text[100])
        {
        }
        field(56; "Second Supervisor Designation"; Text[100])
        {
        }
        field(57; ApproverID; Code[50])
        {
        }
        field(58; "Second ApproverID"; Code[50])
        {
        }
        field(59; "Reason for cancelling"; Text[250])
        {
        }
        field(60; "Cancelled By"; Code[50])
        {
        }
        field(61; "Date Cancelled"; Date)
        {
        }
        field(62; "Time Cancelled"; Time)
        {
        }
        field(63; "Depot Name"; Text[100])
        {
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    var
        Employee: Record Employee;
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Usersetup: Record "User Setup";
        EmployeeRec: Record Employee;
        ApproverUSerID: Code[100];
        EmployeeRec1: Record Employee;
        CompanyInfo: Record "Company Information";
        Objectives: Record "Departmental ObjectisAppraisal";
        ObjHeader: Record "Departmental Objectives Header";
        ObjLines: Record "Departmental Objectives Lines";
        AppPeriod: Record "Appraisal  Period";
        Objectives1: Record "Departmental ObjectisAppraisal";
        ObjHeader1: Record "Departmental Objectives Header";
        ObjLines1: Record "Departmental Objectives Lines";
        AppraisalLines: Record "Annual  Appraisal Lines";
        EmployeeRec2: Record Employee;
        SecondApproverUSerID: Code[100];
        DimensionVal: Record "Dimension Value";

    trigger OnInsert()
    begin
        IF No = '' THEN
        BEGIN
          HumanResSetup.GET();
          HumanResSetup.TESTFIELD("Annual Appraisal Nos.");
          if No = '' then begin
              "No. Series" := HumanResSetup."Annual Appraisal Nos.";
              if NoSeriesMgt.AreRelated(HumanResSetup."Annual Appraisal Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Annual Appraisal Nos.");
        END;

        "Time Created" := TIME;
        "Date created" := TODAY;
        "Created By" := USERID;

        ApproverUSerID := '';
        SecondApproverUSerID := '';

        Usersetup.GET("Created By");
        "Employee No" := Usersetup."User Employee No.";
        "Employee Name" := Usersetup."Employee Name";
        ApproverUSerID := Usersetup."Approver ID";
        SecondApproverUSerID := Usersetup."Second Supervisor";

        IF EmployeeRec.GET("Employee No") THEN
        BEGIN
          "Global Dimension 1 Code" := EmployeeRec."Global Dimension 1 Code";
          VALIDATE("Global Dimension 1 Code");
          "Global Dimension 2 Code" := EmployeeRec."Global Dimension 2 Code";
          VALIDATE("Global Dimension 2 Code");
          EmployeeRec.CALCFIELDS(EmployeeRec."Job Title");
          "Current Designation" := EmployeeRec."Job Title";
          "Terms of service" := FORMAT(EmployeeRec."Employement Terms");
        END;

        //approver 1
        EmployeeRec1.RESET;
        EmployeeRec1.SETRANGE("User ID",ApproverUSerID);
        IF EmployeeRec1.FIND('-') THEN
        BEGIN
          "Supervisor Code" := EmployeeRec1."No.";
          EmployeeRec1.CALCFIELDS(EmployeeRec1."Job Title");
          "Supervisor Designation" := EmployeeRec1."Job Title";
          "Supervisor Name" := EmployeeRec1.FullName;
          ApproverID := ApproverUSerID;
        END;

        //approver 2
        EmployeeRec2.RESET;
        EmployeeRec2.SETRANGE(HOD,FALSE);
        EmployeeRec2.SETRANGE("User ID",SecondApproverUSerID);
        IF EmployeeRec2.FIND('-') THEN
        BEGIN
          "Second Supervisor Code" := EmployeeRec2."No.";
          EmployeeRec2.CALCFIELDS(EmployeeRec2."Job Title");
          "Second Supervisor Designation" := EmployeeRec2."Job Title";
          "Second Supervisor Name":= EmployeeRec2.FullName;
          "Second ApproverID" := SecondApproverUSerID;
        END;

        //details from company info
        CompanyInfo.RESET;
        IF CompanyInfo.FINDSET THEN
        BEGIN
          Mission := CompanyInfo.Mission;
          Vision := CompanyInfo.Vision;
          "Core Values" := CompanyInfo."Core Values";
        END;
    end;
}
