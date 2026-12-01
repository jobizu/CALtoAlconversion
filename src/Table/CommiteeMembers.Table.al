table 70027 "Commitee Members"
{

    fields
    {
        field(1; "Ref No"; Code[50])
        {
            TableRelation = "Procurement Request";
        }
        field(2; Commitee; Code[10])
        {
            TableRelation = "Procurement Committee";
            NotBlank = false;
        }
        field(3; "Employee No"; Code[10])
        {
            TableRelation = Employee;
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Empl.GET("Employee No") THEN
                BEGIN
                   Name:=Empl."First Name"+ ' ' +Empl."Last Name";
                   Email:=Empl."Company E-Mail";


                END;
            end;
        }
        field(4; Name; Text[80])
        {
        }
        field(5; "Appointment No"; Code[20])
        {

            trigger OnValidate()
            begin
                IF Appoitment.GET("Appointment No") THEN
                BEGIN
                 "Appointment No":=Appoitment."Appointment No";
                  Commitee:=Appoitment."Committee ID";
                END;
            end;
        }
        field(6; Chair; Boolean)
        {
        }
        field(7; Secretary; Boolean)
        {
        }
        field(8; Role; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' Member,Chairperson,Secretariat';
            OptionMembers = Member,Chairperson,Secretariat;
        }
        field(9; Email; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Opening Person 1"; Code[60])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Opening Person 2"; Code[60])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Opening Person 3"; Code[60])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Nominated Bid Opening"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Member 1,Member 2,Member 3';
            OptionMembers = "Member 1","Member 2","Member 3";
        }
    }
    keys
    {
        key(Key1; "Appointment No", "Employee No")
        {
            Clustered = true;
        }
    }

    var
        Empl: Record Employee;
        Appoitment: Record "Tender Commitee Appointment1";
}
