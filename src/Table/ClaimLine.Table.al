table 69038 "Claim Line"
{
    LookupPageId = "Approved Salary Vouchers";
    DrillDownPageId = "Approved Salary Vouchers";

    fields
    {
        field(1; "Claim No"; Code[20])
        {
        }
        field(2; "Line No"; Integer)
        {
        }
        field(3; "Patient No"; Integer)
        {
            TableRelation = "Medical Scheme Lines"."Line No." where("Employee Code" = field("Employee No"));

            trigger OnValidate()
            begin
                MedSchemeLines.RESET;
                MedSchemeLines.SETRANGE(MedSchemeLines."Employee Code","Employee No");
                MedSchemeLines.SETRANGE(MedSchemeLines."Line No.","Patient No");
                IF MedSchemeLines.FIND('+') THEN
                "Patient Name":=MedSchemeLines."Other Names"+' '+MedSchemeLines.SurName;
            end;
        }
        field(4; "Patient Name"; Text[50])
        {
        }
        field(5; "Hospital/Specialist"; Text[50])
        {
        }
        field(6; "Invoice Number"; Code[20])
        {
        }
        field(7; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                "Approved Amount":=Amount;
                MedicalSheme.RESET;
                MedicalSheme.SETRANGE(MedicalSheme."Employee No","Employee No");
                IF MedicalSheme.FIND('+') THEN
                BEGIN
                 MedicalSheme.CALCFIELDS(MedicalSheme."In-Patient Claims",MedicalSheme."Out-Patient Claims");
                 IF Amount+MedicalSheme."In-Patient Claims">MedicalSheme."Entitlement -Inpatient"  THEN
                 MESSAGE('By Accepting this claim you will be exceed the in-patient limit');

                 IF Amount+MedicalSheme."Out-Patient Claims">MedicalSheme."Entitlement -OutPatient"  THEN
                 MESSAGE('By Accepting this claim you will be exceed the out-patient limit');


                END;
            end;
        }
        field(8; "Approved Amount"; Decimal)
        {
        }
        field(9; "Employee No"; Code[20])
        {
            TableRelation = Employee;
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
            CalcFormula = sum("Claim Line"."Approved Amount" where("Employee No" = field("Employee No"), "Patient No" = field("Patient No"), "Claim Type" = const("In-Patient")));
        }
        field(13; "Amout Spend (Out-Patient)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Claim Line"."Approved Amount" where("Employee No" = field("Employee No"), "Patient No" = field("Patient No"), "Claim Type" = const("Out-Patient")));
        }
        field(14; "Claim Type"; Option)
        {
            OptionMembers = " ","In-Patient","Out-Patient";
        }
        field(15; "Balance (In-Patient)"; Decimal)
        {
        }
        field(16; "Balance (Out-Patient)"; Decimal)
        {
        }
        field(17; "Visit Date"; Date)
        {
        }
        field(18; "Employee Name"; Text[50])
        {
        }
        field(19; Relationship; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; "Claim No", "Line No")
        {
            Clustered = true;
        }
        key(Key2; "Claim Type", "Employee No", "Patient No")
        {
            SumIndexFields = "Approved Amount", Amount;
        }
    }

    var
        MedSchemeLines: Record "Medical Scheme Lines";
        MedicalSheme: Record "Medical Scheme Header";
}
