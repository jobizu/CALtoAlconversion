table 70196 "Prequalification Score Line"
{

    fields
    {
        field(1; "Evaluation Voucher ID"; Code[30])
        {
            TableRelation = "Prequalification Score Header".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Rating Template ID"; Code[50])
        {
            TableRelation = "Supplier Rating Requirement"."Appraisal Template ID";
            DataClassification = ToBeClassified;
        }
        field(4; "Template Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Vendor Due Diligence,Supplier Performance Review,Prequalification Scoring,EOI Scoring';
            OptionMembers = "Vendor Due Diligence","Supplier Performance Review","Prequalification Scoring","EOI Scoring";
        }
        field(5; "Criteria Group"; Code[50])
        {
            TableRelation = "Supplier Rating Requirement"."Criteria Group";
            DataClassification = ToBeClassified;
        }
        field(6; "Checklist ID"; Integer)
        {
            TableRelation = "Supplier Rating Requirement"."Checklist ID";
            DataClassification = ToBeClassified;
        }
        field(7; "Evaluation Requirement"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Rating Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Number,Yes/No,Options Text';
            OptionMembers = Number,"Yes/No","Options Text";
        }
        field(9; "Response Value"; Code[60])
        {
            TableRelation = if ("Rating Type" = filter("Yes/No" | "Options Text")) "Supplier Rating Score Guide"."Response Value" where("Appraisal Template ID" = field("Rating Template ID"), "Template Type" = field("Template Type"), "Criteria Group" = field("Criteria Group"), "Checklist ID" = field("Checklist ID"));
            DataClassification = ToBeClassified;
        }
        field(10; "Bid Response Actual Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Score %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(12; "Assigned Weight %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(13; "Weighted Line Score"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Target Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Desired Perfomance Direction"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Increasing KPI,Decreasing KPI,Not Applicable';
            OptionMembers = "Increasing KPI","Decreasing KPI","Not Applicable";
        }
        field(16; "Target Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Evaluation Voucher ID", "Line No")
        {
            Clustered = true;
        }
    }
}
