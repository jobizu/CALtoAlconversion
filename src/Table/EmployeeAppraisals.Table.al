table 69143 "Employee Appraisals"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = false;

            trigger OnValidate()
            begin
                IF Employee.GET("Employee No") THEN
                "Job ID":=Employee.Position;
            end;
        }
        field(2; "Appraisal Type"; Code[20])
        {
            TableRelation = "Appraisal Types".Code;

            trigger OnValidate()
            begin
                AppraisalFormat.RESET;
                AppraisalFormat.SETRANGE(AppraisalFormat."Appraisal Code","Appraisal Type");
                IF AppraisalFormat.FIND('-') THEN
                REPEAT
                    AppraisalLines.INIT;
                    AppraisalLines."Appraisal No":="Appraisal No";
                    AppraisalLines."Employee No":="Employee No";
                    AppraisalLines."Appraisal Type":="Appraisal Type";
                    AppraisalLines."Appraisal Period":="Appraisal Period";
                    AppraisalLines.Description:=AppraisalFormat.Value;
                    AppraisalLines."Line No":=AppraisalLines."Line No"+1000;
                    AppraisalLines."Appraisal Heading Type":=AppraisalFormat."Appraisal Heading Type";
                    AppraisalLines."Appraisal Header":=AppraisalFormat."Appraisal Header";
                    AppraisalLines.Bold:=AppraisalFormat.Bold;
                    IF NOT AppraisalLines.GET(AppraisalLines."Appraisal No",
                    AppraisalLines."Line No") THEN
                    AppraisalLines.INSERT;

                UNTIL AppraisalFormat.NEXT=0;
            end;
        }
        field(3; "Appraisal Period"; Code[20])
        {
            TableRelation = "Appraisal Periods".Period;
            NotBlank = true;
        }
        field(4; "No. Supervised (Directly)"; Integer)
        {
        }
        field(5; "No. Supervised (In-Directly)"; Integer)
        {
        }
        field(6; "Job ID"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
        }
        field(7; "Agreement With Rating"; Option)
        {
            OptionMembers = Entirely,Mostly,"To some extent","Not at all";
        }
        field(8; "General Comments"; Text[250])
        {
        }
        field(9; Date; Date)
        {
        }
        field(10; Rating; Code[10])
        {
            TableRelation = "Appraisal Grades";

            trigger OnValidate()
            begin
                IF AppraisalGrades.GET(Rating) THEN
                "Rating Description":=AppraisalGrades.Description;
            end;
        }
        field(11; "Rating Description"; Text[150])
        {
        }
        field(12; "Appraiser No"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF Employee.GET("Appraiser No") THEN
                "Appraisers Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
            end;
        }
        field(13; "Appraisers Name"; Text[50])
        {
        }
        field(14; "Appraisee ID"; Code[20])
        {
        }
        field(15; "Appraiser ID"; Code[20])
        {
        }
        field(16; "Appraisee Name"; Text[50])
        {
        }
        field(17; "Job Group"; Code[10])
        {
        }
        field(18; "Appraiser's Job Title"; Text[50])
        {
        }
        field(19; "Appraisee's Job Title"; Text[50])
        {
        }
        field(20; "Appraisal No"; Code[20])
        {
        }
        field(21; "No. series"; Code[10])
        {
        }
        field(27; Status; Option)
        {
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
            Editable = false;
        }
        field(28; "Deapartment Code"; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; "Appraisal No")
        {
        }
        key(Key2; "Employee No", "Appraisal Type", "Appraisal Period")
        {
            Clustered = true;
        }
    }

    var
        Employee: Record Employee;
        AppraisalGrades: Record "Appraisal Grades";
        AppraisalLines: Record "Appraisal Lines";
        AppraisalFormat: Record "Appraisal Formats";
        UserSetup: Record "User Setup";
        UserSetupSup: Record "User Setup";
        AppraisalType: Record "Appraisal Types";
        CompanyJobs: Record "Company Jobs";
        HRsetup: Record "Human Resources Setup";
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        EmpAppraisal: Record "Employee Appraisals";

    trigger OnInsert()
    begin
        IF "Appraisal No" = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Appraisal Nos");
          if "Appraisal No" = '' then begin
              "No. series" := HumanResSetup."Appraisal Nos";
              if NoSeriesMgt.AreRelated(HumanResSetup."Appraisal Nos", xRec."No. series") then
                  "No. series" := xRec."No. series";
              "Appraisal No" := NoSeriesMgt.GetNextNo("No. series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Appraisal Nos");
        END;

         Date:=TODAY;

         IF UserSetup.GET(USERID) THEN
         BEGIN

           "Appraisee ID":=UserSetup."User ID";
           //"Appraiser ID":=UserSetup."Release Service Order";
           IF Employee.GET(UserSetup."Global Dimension 1 Code") THEN
           BEGIN
           "Employee No":=Employee."No.";
           "Appraisee Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
            "Job Group":=Employee."Salary Scale";
            "Appraisee's Job Title":=Employee."Job Title";
            "Deapartment Code":=Employee."Global Dimension 1 Code";
            AppraisalType.RESET;
            IF AppraisalType.FIND('-') THEN
            REPEAT
            IF ((Employee."Salary Scale">=AppraisalType."Minimum Job Group") AND (Employee."Salary Scale"<=AppraisalType."Maximum Job Group"
            )) THEN BEGIN
           "Appraisal Type":=AppraisalType.Code;
           VALIDATE("Appraisal Type");
            END;
            UNTIL AppraisalType.NEXT=0;

           IF UserSetupSup.GET(UserSetup.Pictures) THEN
           IF Employee.GET(UserSetupSup."Global Dimension 1 Code") THEN
           BEGIN
           "Appraiser No":=Employee."No.";
           "Appraisers Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
             "Appraiser's Job Title":=Employee."Job Title";
            END;

         END;
         END;
         EmpAppraisal.RESET;
         EmpAppraisal.SETRANGE(EmpAppraisal."Employee No","Employee No");
         EmpAppraisal.SETRANGE(EmpAppraisal."Appraisal Type","Appraisal Type");
         EmpAppraisal.SETRANGE(EmpAppraisal."Appraisal Period","Appraisal Period");
         IF EmpAppraisal.FIND('-') THEN
         ERROR('You have already created an appraisal for %1',"Appraisal Period");
    end;
}
