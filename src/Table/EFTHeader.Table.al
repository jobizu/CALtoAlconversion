table 57018 "EFT Header"
{
    // BC29: Page 'Missing Page 39004357' is missing
    // LookupPageId = "Missing Page 39004357";
    // BC29: Page 'Missing Page 39004357' is missing
    // DrillDownPageId = "Missing Page 39004357";

    fields
    {
        field(1; No; Code[20])
        {

            trigger OnValidate()
            begin
                IF No <> xRec.No THEN BEGIN
                  NoSetup.GET();
                  NoSeriesMgt.TestManual(NoSetup."EFT Header Nos.");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(3; Transferred; Boolean)
        {
            Editable = false;
        }
        field(4; "Date Transferred"; Date)
        {
            Editable = false;
        }
        field(5; "Time Transferred"; Time)
        {
            Editable = false;
        }
        field(6; "Transferred By"; Text[20])
        {
            Editable = false;
        }
        field(7; "Date Entered"; Date)
        {
        }
        field(8; "Time Entered"; Time)
        {
        }
        field(9; "Entered By"; Text[20])
        {
        }
        field(10; Remarks; Text[150])
        {
        }
        field(11; "Payee Bank Name"; Text[50])
        {
        }
        field(12; "Bank  No"; Code[20])
        {
            TableRelation = "Bank Account";

            trigger OnValidate()
            begin

                Banks.RESET;
                IF Banks.GET("Bank  No") THEN BEGIN
                "Payee Bank Name":=Banks.Name;
                END;
            end;
        }
        field(13; "Salary Processing No."; Code[20])
        {
        }
        field(14; "Salary Options"; Option)
        {
            OptionMembers = "Add To Existing","Replace Lines";
        }
        field(15; Total; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("EFT Details".Amount where("Header No" = field(No)));
            Editable = false;
        }
        field(16; "Total Count"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("EFT Details" where("Header No" = field(No)));
            Editable = false;
        }
        field(17; RTGS; Boolean)
        {

            trigger OnValidate()
            begin
                EFTDetails.RESET;
                EFTDetails.SETRANGE(EFTDetails."Header No",No);
                IF EFTDetails.FIND('-') THEN BEGIN
                REPEAT
                IF Accounts.GET(EFTDetails."Account No") THEN BEGIN

                  /*
                IF AccountTypes.GET(Accounts."Account Type") THEN BEGIN
                IF EFTDetails."Destination Account Type" = EFTDetails."Destination Account Type"::External THEN
                EFTDetails.Charges:=AccountTypes."External EFT Charges"
                ELSE
                EFTDetails.Charges:=AccountTypes."Internal EFT Charges";

                AccountTypes.TESTFIELD(AccountTypes."EFT Charges Account");
                EFTDetails."EFT Charges Account":=AccountTypes."EFT Charges Account";

                IF RTGS = TRUE THEN BEGIN
                EFTDetails.Charges:=AccountTypes."RTGS Charges";
                AccountTypes.TESTFIELD(AccountTypes."RTGS Charges Account");
                EFTDetails."EFT Charges Account":=AccountTypes."RTGS Charges Account";
                END;

                END;
                */
                END;


                EFTDetails.MODIFY;
                UNTIL EFTDetails.NEXT = 0;
                END;
            end;
        }
        field(18; "Document No. Filter"; Code[250])
        {
            FieldClass = FlowFilter;
        }
        field(19; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(20; "Cheque No"; Code[20])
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
        NoSetup: Record "Cash Management Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Accounts: Record Vendor;
        Members: Record Vendor;
        AccountHolders: Record Vendor;
        Banks: Record "Bank Account";
        BanksList: Record "Bank Account";
        EFTDetails: Record "EFT Details";

    trigger OnInsert()
    begin
        IF No = '' THEN BEGIN
        NoSetup.GET();
        NoSetup.TESTFIELD(NoSetup."EFT Header Nos.");
        if No = '' then begin
            "No. Series" := NoSetup."EFT Header Nos.";
            if NoSeriesMgt.AreRelated(NoSetup."EFT Header Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            No := NoSeriesMgt.GetNextNo("No. Series", 0D);
        end else
            NoSeriesMgt.TestManual(NoSetup."EFT Header Nos.");
        END;


        "Date Entered":=TODAY;
        "Time Entered":=TIME;
        "Entered By":=USERID;
    end;

    trigger OnModify()
    begin
        IF Transferred = TRUE THEN
        ERROR('You cannot modify an already posted record.');
    end;

    trigger OnDelete()
    begin
        IF Transferred = TRUE THEN
        ERROR('You cannot delete an already posted record.');
    end;
}
