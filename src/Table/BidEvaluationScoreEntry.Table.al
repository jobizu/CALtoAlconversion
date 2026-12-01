table 70180 "Bid Evaluation Score Entry"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Bid No."; Code[30])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
        }
        field(4; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(5; "Criteria Group"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Requirement ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Evaluation Requirement"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Rating Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Number,Yes/No,Options Text,Date';
            OptionMembers = Number,"Yes/No","Options Text",Date;
        }
        field(9; "Target Value/KPI"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Unit of Measure"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Target Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Response Value"; Code[40])
        {
            TableRelation = "Bid Score Guide"."Response Value" where("Criteria Group ID" = field("Criteria Group"), "Requirement ID" = field("Requirement ID"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Bidscore.RESET;
                Bidscore.SETRANGE("Template ID","Bid Scoring Document No.");
                Bidscore.SETRANGE("Requirement ID","Requirement ID");
                Bidscore.SETRANGE("Response Value","Response Value");
                IF Bidscore.FINDSET THEN BEGIN
                  "Score %":=Bidscore."Score %";
                  VALIDATE("Score %");

                END;
            end;
        }
        field(13; "Bid Response Actual Qty"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidevaluationScoreGuide.RESET;
                BidevaluationScoreGuide.SETRANGE("Template ID","Bid Scoring Document No.");
                BidevaluationScoreGuide.SETRANGE("Criteria Group ID","Criteria Group");
                BidevaluationScoreGuide.SETRANGE("Requirement ID","Requirement ID");
                IF BidevaluationScoreGuide.FINDSET THEN BEGIN
                  REPEAT
                  IF ("Bid Response Actual Qty">=BidevaluationScoreGuide."Min Bid Value") AND ("Bid Response Actual Qty"<=BidevaluationScoreGuide."Max Bid Value") THEN BEGIN
                    "Score %":=BidevaluationScoreGuide."Score %";
                    //MESSAGE(

                     VALIDATE("Score %");
                  END;
                  UNTIL BidevaluationScoreGuide.NEXT=0;
                  END;
            end;
        }
        field(14; "Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;

            trigger OnValidate()
            begin
                IF "Score %">0 THEN BEGIN
                "Weighted Line Score":="Score %"/100*"Assigned Weight %";
                "Evaluation Results":="Evaluation Results"::Pass
                END ELSE BEGIN
                  "Weighted Line Score":=0;
                  "Evaluation Results":="Evaluation Results"::Fail
                END;
            end;
        }
        field(15; "Assigned Weight %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
            Editable = false;
        }
        field(16; "Weighted Line Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Equipment Type"; Code[30])
        {
            TableRelation = "Bid Evaluation Requirement"."Equipment Type";
            DataClassification = ToBeClassified;
        }
        field(18; "Desired Perfomance Direction"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Increasing KPI,Decreasing KPI,Not Applicable';
            OptionMembers = "Increasing KPI","Decreasing KPI","Not Applicable";
        }
        field(19; "Bid Scoring Document No."; Code[30])
        {
            TableRelation = "Bid Evaluation Requirement"."Bid Scoring Document No.";
            DataClassification = ToBeClassified;
        }
        field(20; "Bid Scoring Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Bid Score Template,Bid Score Voucher';
            OptionMembers = "Bid Score Template","Bid Score Voucher";
        }
        field(21; "Evaluation Results"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
    }
    keys
    {
        key(Key1; Code, "Line No")
        {
            Clustered = true;
        }
    }

    var
        Bidscore: Record "Bid Score Guide";
        BidevaluationScoreGuide: Record "Bid Evaluation Score Guide";
}
