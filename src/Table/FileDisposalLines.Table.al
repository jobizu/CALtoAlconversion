table 59079 "File Disposal Lines"
{

    fields
    {
        field(1; "Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "File System No"; Code[30])
        {
            TableRelation = "Record Creation"."File No" where("File Type" = field("File Type"), Disposed = const(false));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                RegistryFileCreation.RESET;
                RegistryFileCreation.SETRANGE("File No","File System No");
                IF RegistryFileCreation.FINDSET THEN BEGIN
                  "File No":=RegistryFileCreation."File No";
                  "File Name":=RegistryFileCreation."File Name";
                   Description:=RegistryFileCreation.Description;
                END;
            end;
        }
        field(3; "File No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "File Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Description; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "File Type"; Code[20])
        {
            TableRelation = "File Types SetUp";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Setup.RESET;
                Setup.SETRANGE(Code,"File Type");
                IF Setup.FIND('-') THEN BEGIN
                  "File Type Description":=Setup.Description;
                  END;
            end;
        }
        field(7; Reason; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "File Type Description"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Line No", "Document No")
        {
            Clustered = true;
        }
    }

    var
        RegistryFileCreation: Record "Record Creation";
        Setup: Record "File Types SetUp";
}
