table 56209 "Departmental Objectives Header"
{

    fields
    {
        field(1; Code; Code[20])
        {
        }
        field(2; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(3; "Date Created"; Date)
        {
            Editable = false;
        }
        field(4; "Time Created"; Time)
        {
            Editable = false;
        }
        field(5; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                DimensionVal.RESET;
                DimensionVal.SETRANGE(Code,"Global Dimension 1 Code");
                IF DimensionVal.FINDSET THEN
                BEGIN
                  "Department Name" := DimensionVal.Name;
                END;
            end;
        }
        field(6; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(7; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(8; "Appraisal Period"; Code[20])
        {
            TableRelation = "Appraisal  Period";
            Caption = 'Appraisal Period';
        }
        field(9; "Department Name"; Code[100])
        {
            Editable = false;
        }
        field(10; Rating; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Usersetup: Record "User Setup";
        DimensionVal: Record "Dimension Value";

    trigger OnInsert()
    begin
        IF Rating = FALSE THEN
        BEGIN
          IF Code = '' THEN
          BEGIN
            HumanResSetup.GET();
            HumanResSetup.TESTFIELD("Salary Voucher Nos");
            if Code = '' then begin
                "No. Series" := HumanResSetup."Salary Voucher Nos";
                if NoSeriesMgt.AreRelated(HumanResSetup."Salary Voucher Nos", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(HumanResSetup."Salary Voucher Nos");
          END;
        END ELSE
        BEGIN
          IF Code = '' THEN
          BEGIN
            HumanResSetup.GET();
            HumanResSetup.TESTFIELD("Rating Nos.");
            if Code = '' then begin
                "No. Series" := HumanResSetup."Rating Nos.";
                if NoSeriesMgt.AreRelated(HumanResSetup."Rating Nos.", xRec."No. Series") then
                    "No. Series" := xRec."No. Series";
                Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
            end else
                NoSeriesMgt.TestManual(HumanResSetup."Rating Nos.");
          END;
        END;

        "Time Created" := TIME;
        "Date Created" := TODAY;
        "Created By" := USERID;
    end;
}
