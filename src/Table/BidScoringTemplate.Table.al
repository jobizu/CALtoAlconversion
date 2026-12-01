table 70068 "Bid Scoring Template"
{
    LookupPageId = "Bid Evaluation Template";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to No. Series setup in the E-Procurement Setup WIndow';

            trigger OnValidate()
            begin
                IF Code<>'' THEN
                  BEGIN

                    ProcurementSetup.TESTFIELD("Bid Req Template No. Series");
                    NoMgt.TestManual(ProcurementSetup."Bid Req Template No. Series");
                     "No. Series":=''

                END;
            end;
        }
        field(2; "Template type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Vendor Due Diligence,Bid Score Template,Supplier Performance Review,Prequalification Scoring';
            OptionMembers = "Vendor Due Diligence","Bid Score Template","Supplier Performance Review","Prequalification Scoring";
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Document No"; Code[20])
        {
            Description = 'This field shall only be available on the Bid Score Voucher (Templates are global and are thus not tied to a given IFS)';
        }
        field(5; "Default Procurement Type"; Code[20])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(6; "Total Preliminary Checks Score"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Total Preliminary Checks Score %';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Total Preliminary Checks Score %';
        }
        field(7; "Total Technical Evaluation %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'Total Technical Evaluation Score %';
        }
        field(8; "Total Financial Evaluation"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Total Financial Evaluation Score %';
            MinValue = 0;
            MaxValue = 100;
            Description = 'Total Financial Evaluation Score %';
        }
        field(9; "Total Assigned Score/Weight %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(10; "Default YES Bid Rating Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'Default YES Bid Rating Score %';
        }
        field(11; "NO Bid Rating Response Value"; Code[30])
        {
            DataClassification = ToBeClassified;
            Description = 'Default NO Text that is suggested by the system for YES/NO Response values in the bid scoring criteria table. When an evaluator selects this value during the scoring process, the system shall assign the Default NO Rating Score %';
        }
        field(12; "Default NO Bid Rating Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(13; "1-POOR Option Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Description = 'Default Score % that shall be assigned when an evaluator selects the POOR Response value during bid scoring';
        }
        field(14; "2-FAIR Option Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(15; "3-GOOD Option Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(16; "4-VERY GOOD  Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = '4-VERY GOOD Option Text Bid Score %';
            MinValue = 0;
            MaxValue = 100;
        }
        field(17; "5-EXCELLENT Text Bid Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = '5-EXCELLENT Option Text Bid Score %';
            MinValue = 0;
            MaxValue = 100;
        }
        field(18; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Solicitation Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Prequalification,RFQ,ITT';
            OptionMembers = " ",Prequalification,RFQ,ITT;
        }
        field(24; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Suggest Likert Values for"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Suggest Likert Values for Options-Text';
            Description = 'Suggest Likert Values for Options-Text';
        }
        field(26; Released; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "YES Bid Rating Response Value"; Code[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'Default YES Bid Rating Response Value';
            Description = 'Default YES Bid Rating Response Value';
        }
        field(28; "Max Bid Value Limit"; Decimal)
        {
            DataClassification = ToBeClassified;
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
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("Bid Req Template No. Series");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Bid Req Template No. Series";
            if NoMgt.AreRelated(ProcurementSetup."Bid Req Template No. Series", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Bid Req Template No. Series");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
              ProcurementSetup.GET;
             "Default YES Bid Rating Score %":=ProcurementSetup."Default YES Bid Rating Score %";
             "Default NO Bid Rating Score %":=ProcurementSetup."Default NO Bid Rating Score %";
             "YES Bid Rating Response Value":=ProcurementSetup."YES Bid Rating Response Value";
             "NO Bid Rating Response Value":=ProcurementSetup."NO Bid Rating Response Value";
             "Max Bid Value Limit":=ProcurementSetup."Infinite Bid Value Limit";
             "1-POOR Option Text Bid Score %":=ProcurementSetup."1-POOR Option Text Bid Score %";
             "2-FAIR Option Text Bid Score %":=ProcurementSetup."2-FAIR Option Text Bid Score %";
             "3-GOOD Option Text Bid Score %":=ProcurementSetup."3-GOOD Option Text Bid Score %";
             "4-VERY GOOD  Text Bid Score %":=ProcurementSetup."4-VERY GOOD  Text Bid Score %";
             "5-EXCELLENT Text Bid Score %":=ProcurementSetup."5-EXCELLENT Text Bid Score %";
    end;
}
