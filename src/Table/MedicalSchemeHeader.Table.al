table 69035 "Medical Scheme Header"
{

    fields
    {
        field(1; "No."; Code[20])
        {
        }
        field(2; "Selection Date"; Date)
        {
        }
        field(3; "Cover Type"; Option)
        {
            OptionMembers = " ","In House",Outsourced;
        }
        field(4; "Service Provider"; Code[10])
        {
            TableRelation = if ("Cover Type" = const(Outsourced)) Vendor;
        }
        field(5; "Name of Broker"; Text[30])
        {
        }
        field(6; "Policy No"; Code[20])
        {
        }
        field(7; "Policy Start Date"; Date)
        {

            trigger OnValidate()
            begin
                "Policy Expiry Date":=CALCDATE('1Y',"Policy Start Date")-1;
            end;
        }
        field(8; "Policy Expiry Date"; Date)
        {
        }
        field(9; "Employee No"; Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                IF EmpRec.GET("Employee No") THEN
                BEGIN
                "Employee Name":=EmpRec."First Name"+' '+EmpRec."Middle Name"+' '+EmpRec."Last Name";
                IF SalaryScales.GET(EmpRec."Salary Scale") THEN
                "Entitlement -Inpatient":=SalaryScales."In Patient Limit";
                "Entitlement -OutPatient":=SalaryScales."Out Patient Limit";
                END;


                MedLines.INIT;
                MedLines."Medical Scheme No":="No.";
                MedLines."Line No.":=MedLines."Line No."+10000;
                MedLines."Employee Code":="Employee No";
                MedLines.Relationship:='EMPLOYEE';

                IF EmpRec.GET("Employee No") THEN
                MedLines."Date Of Birth":=EmpRec."Date Of Birth";
                MedLines.SurName:=EmpRec."Last Name";
                MedLines."Other Names":=EmpRec."First Name";
                MedLines."Service Provider":="Service Provider";
                IF NOT MedLines.GET(MedLines."Medical Scheme No",MedLines."Line No.") THEN
                MedLines.INSERT;


                Dependants.RESET;
                Dependants.SETRANGE(Dependants."Employee Code","Employee No");
                IF Dependants.FIND('-') THEN
                REPEAT
                  MedLines.INIT;
                  MedLines."Medical Scheme No":="No.";
                  MedLines."Line No.":=MedLines."Line No."+10000;
                  MedLines."Employee Code":="Employee No";
                  MedLines.Relationship:=Dependants.Relationship;
                  MedLines.SurName:=Dependants.SurName;
                  MedLines."Other Names":=Dependants."Other Names";

                  IF EmpRec.GET("Employee No") THEN
                 // MedLines."Date Of Birth":=EmpRec."Date Of Birth";

                  MedLines."Date Of Birth":=Dependants."Date Of Birth";
                  MedLines."Service Provider":="Service Provider";

                  IF NOT MedLines.GET(MedLines."Medical Scheme No",MedLines."Line No.") THEN
                  MedLines.INSERT;
                UNTIL Dependants.NEXT=0;
            end;
        }
        field(10; "Employee Name"; Text[50])
        {
        }
        field(11; "Entitlement -Inpatient"; Decimal)
        {
        }
        field(12; "Entitlement -OutPatient"; Decimal)
        {
        }
        field(13; "Fiscal Year"; Code[10])
        {
            TableRelation = "G/L Budget Name";
        }
        field(14; "No. Of Lives"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Medical Scheme Lines" where("Medical Scheme No" = field("No.")));
        }
        field(15; "No. Series"; Code[10])
        {
        }
        field(16; "Cover Selected"; Code[20])
        {
            TableRelation = "Medical Cover Types" where(Type = field("Cover Type"));

            trigger OnValidate()
            begin
                VALIDATE("Employee No");
            end;
        }
        field(17; "In-Patient Claims"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Claim Line"."Approved Amount" where("Employee No" = field("Employee No"), "Claim Type" = const("In-Patient")));
        }
        field(18; "Out-Patient Claims"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Claim Line"."Approved Amount" where("Employee No" = field("Employee No"), "Claim Type" = const("Out-Patient")));
        }
        field(19; "User ID"; Code[20])
        {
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
        MedLines: Record "Medical Scheme Lines";
        Dependants: Record "Employee Beneficiaries";
        EmpRec: Record Employee;
        UserRec: Record "User Setup";
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        SalaryScales: Record "Salary Scales";
        MedScheme: Record "Medical Scheme Header";
        AcctPeriod: Record "Accounting Period";

    trigger OnInsert()
    begin


        IF "No." = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Cover Selection Nos");
          if "No." = '' then begin
              "No. Series" := HumanResSetup."Cover Selection Nos";
              if NoSeriesMgt.AreRelated(HumanResSetup."Cover Selection Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Cover Selection Nos");
        END;

        "User ID":=USERID;

           IF UserRec.GET(USERID) THEN
           BEGIN
           // "Employee No":=UserRec."Open Service Contract";
            VALIDATE("Employee No");

           END;

           "Selection Date":=TODAY;
           AcctPeriod.RESET;
           AcctPeriod.SETRANGE(AcctPeriod."Starting Date",0D,TODAY);
           AcctPeriod.SETRANGE(AcctPeriod."New Fiscal Year",TRUE);
           IF AcctPeriod.FIND('+') THEN
           BEGIN
             "Policy Start Date":=AcctPeriod."Starting Date";
             "Policy Expiry Date":=CALCDATE('1Y',AcctPeriod."Starting Date")-1;
          END;
        /*
        MedScheme.RESET;
        MedScheme.SETRANGE(MedScheme."Employee No","Employee No");
        MedScheme.SETRANGE(MedScheme."Policy Start Date","Policy Start Date");
        IF MedScheme.FIND('+') THEN
        ERROR('You have already selected your cover for the current year');
        */
    end;
}
