table 59080 "File Receiving Header"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; Date; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(3; "Received From/Sent To"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Existing File"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "File No"; Code[30])
        {
            TableRelation = if ("Existing File" = const(true)) "Record Creation"."File No";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //IF "Existing File"=TRUE THEN BEGIN
                  IF FileMovementHeader.GET("File No") THEN
                    "File Name":=FileMovementHeader."File Name";
                  "File Type":=FileMovementHeader."File Type";
                  "File Classification":=FileMovementHeader."File Classification";

                //END;
            end;
        }
        field(6; "File Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Folio No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Folio Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Created By"; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Created On"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Assigned To"; Code[30])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
        field(12; "Assigned To Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'New,Assigned,Filed';
            OptionMembers = New,Assigned,Filed;
        }
        field(14; "No. Series"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Assigned to Employee No"; Code[30])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Assigned Employee Email"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "File Type"; Code[50])
        {
            TableRelation = "File Types SetUp".Code;
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(18; "File Classification"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,General File,Top Secret File,Confidential File';
            OptionMembers = " ","General File","Top Secret File","Confidential File";
        }
        field(19; Remarks; Text[2000])
        {
            DataClassification = ToBeClassified;
            Editable = false;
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
        FileSetup: Record "File Locations Setup";
        NoSeriesMgt: Codeunit "No. Series";
        FileMovementHeader: Record "Record Creation";

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
          FileSetup.GET;
           FileSetup.TESTFIELD(FileSetup."File Receiving Nos");
         if No = '' then begin
             "No. Series" := FileSetup."File Receiving Nos";
             if NoSeriesMgt.AreRelated(FileSetup."File Receiving Nos", xRec."No. Series") then
                 "No. Series" := xRec."No. Series";
             No := NoSeriesMgt.GetNextNo("No. Series", 0D);
         end else
             NoSeriesMgt.TestManual(FileSetup."File Receiving Nos");
        END;
        "Created By":=USERID;
        "Created On":=CURRENTDATETIME;
        "Assigned To":=USERID;
        Date:=TODAY;
    end;
}
