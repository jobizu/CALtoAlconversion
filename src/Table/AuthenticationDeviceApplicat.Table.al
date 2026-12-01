table 56047 "Authentication Device Applicat"
{

    fields
    {
        field(1; "No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF "No."<>xRec."No." THEN
                     NoSeriesMgt.TestManual(CopyrightSetup."Authentication Nos");
            end;
        }
        field(2; "Applicant No."; Code[20])
        {
            TableRelation = Customer;

            trigger OnValidate()
            begin
                IF Cust.GET("Applicant No.")THEN
                  "Applicant Name":=Cust.Name;
            end;
        }
        field(3; Date; Date)
        {
            Editable = false;
        }
        field(4; "Copyright Works"; Code[20])
        {
            TableRelation = "Service Item"."No." where("Customer No." = field("Applicant No."));

            trigger OnValidate()
            begin
                IF APDS.GET("Copyright Works") THEN
                  "Copyright Title":=APDS."Copyright Title";
            end;
        }
        field(5; "Applicant Name"; Text[60])
        {
            Editable = false;
        }
        field(6; "Copyright Title"; Text[60])
        {
            Editable = false;
        }
        field(7; "Authentication Item"; Code[20])
        {
        }
        field(8; "Authentication Description"; Text[60])
        {
            Editable = false;
        }
        field(9; "Quantity Requested"; Decimal)
        {
            MinValue = 250;

            trigger OnValidate()
            begin
                "Amount Due":="Quantity Requested"*"Unit Price";
            end;
        }
        field(10; "Unit Price"; Decimal)
        {
            Editable = false;
        }
        field(11; "Amount Due"; Decimal)
        {
            Editable = false;
        }
        field(12; "Minimum Quantity"; Decimal)
        {
            Editable = false;
        }
        field(13; "Date Created"; Date)
        {
            Editable = false;
        }
        field(14; "Time Created"; Time)
        {
            Editable = false;
        }
        field(15; "Created By"; Code[22])
        {
            Editable = false;
        }
        field(16; "Captured by"; Code[30])
        {
            Editable = false;
        }
        field(17; Created; Boolean)
        {
            Editable = false;
        }
        field(18; "No. Series"; Code[20])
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
        CopyrightSetup: Record "Copyright Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Cust: Record Customer;
        APDS: Record "Service Item";
        Item1: Record Item;

    trigger OnInsert()
    begin
        CopyrightSetup.GET();
         IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CopyrightSetup."Authentication Nos";
              if NoSeriesMgt.AreRelated(CopyrightSetup."Authentication Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CopyrightSetup."Authentication Nos");
         "Created By":=USERID;
         "Date Created":=TODAY;
         "Time Created":=TIME;
         "Minimum Quantity":=CopyrightSetup."APSD Minimum Quantity";
         "Unit Price":=CopyrightSetup."APSD Default Unit Price";
         "Authentication Item":=CopyrightSetup."Default APSD Item";
         IF Item1.GET("Authentication Item") THEN
           "Authentication Description":=Item1.Description;
         Date:=TODAY;
    end;
}
