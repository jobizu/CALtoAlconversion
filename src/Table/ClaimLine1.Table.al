table 69248 "Claim Line1"
{
    // BC29: Page 'Missing Page 51511283' is missing
    // LookupPageId = "Missing Page 51511283";
    // BC29: Page 'Missing Page 51511283' is missing
    // DrillDownPageId = "Missing Page 51511283";

    fields
    {
        field(1; "Claim No"; Code[20])
        {

            trigger OnValidate()
            begin
                Claimheader.RESET;
                Claimheader.GET("Claim No");
                "Fiscal Year":=Claimheader."Fiscal Year";
            end;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(3; "Patient No"; Text[250])
        {
            TableRelation = "HR Employee Kin"."Other Names" where("Employee Code" = field("Employee No"));

            trigger OnValidate()
            begin
                TESTFIELD("Visit Date");
                 MedSchemeLines.RESET;
                MedSchemeLines.SETRANGE(MedSchemeLines."Employee Code","Employee No");
                //MedSchemeLines.SETFILTER(MedSchemeLines."Line No.",'%1',Dependant);
                IF MedSchemeLines.FIND('+') THEN
                "Patient Name":=MedSchemeLines."Other Names"+' '+MedSchemeLines.SurName;
                Relationship:=MedSchemeLines.Relationship;
            end;
        }
        field(4; "Patient Name"; Text[80])
        {
        }
        field(5; "Hospital/Specialist"; Text[250])
        {
        }
        field(6; "Invoice Number"; Code[20])
        {

            trigger OnValidate()
            begin
                claims.RESET;
                claims.SETRANGE(claims."Claim No","Claim No");
                claims.SETRANGE(claims."Employee No","Employee No");
                IF claims.FIND('-') THEN BEGIN
                 IF claims."Invoice Number"="Invoice Number" THEN
                  ERROR('That Invoice number has already been captured!');
                END;
            end;
        }
        field(7; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                "Approved Amount":=Amount;
                MedicalSheme.RESET;
                MedicalSheme.SETRANGE(MedicalSheme."Employee No","Employee No");
                MedicalSheme.SETRANGE("Fiscal Year","Fiscal Year");
                IF MedicalSheme.FIND('+') THEN BEGIN
                  IF "Claim Type"="Claim Type"::"In Patient" THEN BEGIN
                     MedicalSheme.CALCFIELDS(MedicalSheme."In-Patient Claims",MedicalSheme."Out-Patient Claims");
                     IF Amount+MedicalSheme."In-Patient Claims">MedicalSheme."Entitlement -Inpatient"  THEN
                     MESSAGE('By Accepting this claim you will be exceed the in-patient limit');
                  END;
                  IF "Claim Type"="Claim Type"::"Out Patient" THEN BEGIN
                       IF Amount+MedicalSheme."Out-Patient Claims">MedicalSheme."Entitlement -OutPatient"  THEN
                       MESSAGE('By Accepting this claim you will be exceed the out-patient limit');
                  END;

                END;
            end;
        }
        field(8; "Approved Amount"; Decimal)
        {
        }
        field(9; "Employee No"; Code[20])
        {
            TableRelation = Employee where(Status = filter(Active));

            trigger OnValidate()
            begin
                IF emp.GET("Employee No") THEN
                "Employee Name":=emp."First Name"+' '+emp."Middle Name"+' '+emp."Last Name";
            end;
        }
        field(10; "Medical Scheme"; Code[20])
        {
        }
        field(11; Status; Option)
        {
            OptionMembers = " ",Approved,Rejected,"Part Payment";
        }
        field(12; "Amount Spend (In-Patient)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Claim Line1"."Approved Amount" where("Employee No" = field("Employee No"), "Patient No" = field("Patient No"), "Claim Type" = const("In Patient")));
        }
        field(13; "Amout Spend (Out-Patient)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Claim Line1"."Approved Amount" where("Employee No" = field("Employee No"), "Patient No" = field("Patient No"), "Claim Type" = const("Out Patient")));
        }
        field(14; "Claim Type"; Option)
        {
            OptionCaption = ' ,In Patient,Out Patient,Dental,Optical';
            OptionMembers = " ","In Patient","Out Patient",Dental,Optical;
        }
        field(15; "Balance (In-Patient)"; Decimal)
        {
        }
        field(16; "Balance (Out-Patient)"; Decimal)
        {
        }
        field(17; "Visit Date"; Date)
        {

            trigger OnValidate()
            begin
                AccountingP.RESET;
                AccountingP.SETRANGE(AccountingP."Starting Date",0D,"Visit Date");
                AccountingP.SETRANGE(AccountingP."New Fiscal Year",TRUE);
                IF AccountingP.FIND('+') THEN
                "Policy Start Date":=AccountingP."Starting Date";
            end;
        }
        field(18; "Employee Name"; Text[80])
        {
        }
        field(19; Relationship; Code[20])
        {
            TableRelation = Relative;
        }
        field(21; "Policy Start Date"; Date)
        {
        }
        field(22; "Commissioner Code"; Code[30])
        {

            trigger OnValidate()
            begin
                dimvalue.RESET;
                IF dimvalue.GET('COMMISSIONERS',"Commissioner Code") THEN
                  "Commissioner Name":=dimvalue.Name;
            end;
        }
        field(23; "Commissioner Name"; Text[50])
        {
        }
        field(24; Settled; Boolean)
        {
        }
        field(25; "Cheque No"; Code[20])
        {
        }
        field(26; Directorate; Code[10])
        {
        }
        field(27; Department; Code[10])
        {
        }
        field(28; "Fiscal Year"; Code[40])
        {
            TableRelation = "G/L Budget Name";
        }
        field(29; Dependant; Text[250])
        {
            TableRelation = "HR Employee Kin"."Other Names" where("Employee Code" = field("Employee No"));
            DataClassification = ToBeClassified;
        }
        field(30; "Mobile No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Claim No", "Line No")
        {
            Clustered = true;
        }
        key(Key2; "Claim Type", "Employee No", "Patient No", "Policy Start Date")
        {
            SumIndexFields = "Approved Amount", Amount;
        }
    }

    var
        MedSchemeLines: Record "Medical Scheme Lines";
        MedicalSheme: Record "Medical Scheme Header";
        AccountingP: Record "Accounting Period";
        emp: Record Employee;
        claims: Record "Claim Line1";
        dimvalue: Record "Dimension Value";
        Claimheader: Record "Medical Claim Header1";
}
