table 70110 "Dynasoft Portal User"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "User Name"; Text[60])
        {
            DataClassification = ToBeClassified;
            Description = 'User Names shall by default be email addresses. However, for scalability, we maintain a separate authentication email just in case we use a different User name';
        }
        field(3; "Full Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Authentication Email"; Text[80])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("Authentication Email");
            end;
        }
        field(5; "Mobile Phone No."; Text[300])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Char: DotNet "System.Char";
                i: Integer;
            begin
                FOR i := 1 TO STRLEN("Mobile Phone No.") DO
                  IF Char.IsLetter("Mobile Phone No."[i]) THEN
                    ERROR(PhoneNoCannotContainLettersErr);
            end;
        }
        field(6; State; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Enabled,Disabled';
            OptionMembers = Enabled,Disabled;
        }
        field(7; "Change Password"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Record Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Vendor,Customer,Employee,Job Applicant';
            OptionMembers = " ",Vendor,Customer,Employee,"Job Applicant";
        }
        field(9; "Record ID"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Password Value"; Text[30])
        {
            ExtendedDatatype = None;
            DataClassification = ToBeClassified;
            Description = 'Disbale Read rights to this field on NAV. Have the field masked. For first time batch user creation, the RANDOM string generation function on NAV shall be used';
        }
        field(11; "Last Modified Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No")
        {
            Clustered = true;
        }
    }

    var
        PhoneNoCannotContainLettersErr: Label 'You cannot enter letters in this field.';
}
