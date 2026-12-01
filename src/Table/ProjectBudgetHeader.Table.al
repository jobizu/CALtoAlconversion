table 65038 "Project Budget Header"
{

    fields
    {
        field(1; "Project Budget ID"; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                IF "Project Budget ID" <> xRec."Project Budget ID" THEN BEGIN
                  JobsSetup.GET;
                  NoSeriesMgt.TestManual(JobsSetup."Budget Plan Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(2; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Original,Revision,Suplementary';
            OptionMembers = Original,Revision,Suplementary;
        }
        field(3; "Project ID"; Code[30])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Jobs.GET("Project ID") THEN BEGIN
                  "Currency Code":=Jobs."Currency Code";
                  Description:=Jobs.Description;
                END;
            end;
        }
        field(4; "Financial Year Code"; Code[30])
        {
            TableRelation = "Financial Year Code";
            DataClassification = ToBeClassified;
        }
        field(5; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(6; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(7; "Currency Code"; Code[50])
        {
            TableRelation = Currency;
            DataClassification = ToBeClassified;
        }
        field(8; "External Document No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Original Budget Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Budget Planning Line"."Total Cost" where("Project Budget ID" = field("Project Budget ID")));
        }
        field(11; "Original Budget Cost (LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Budget Planning Line"."Total Cost (LCY)" where("Project Budget ID" = field("Project Budget ID")));
        }
        field(12; "Revision Budget Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Revision Budget Cost(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Supplementary Budget Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Supplementary Budget Cost(LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Created On"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Project Budget ID")
        {
            Clustered = true;
        }
    }

    var
        JobsSetup: Record "Jobs Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Jobs: Record Job;

    trigger OnInsert()
    begin
        JobsSetup.GET();
        IF "Project Budget ID" = '' THEN BEGIN
          JobsSetup.TESTFIELD("Budget Plan Nos");
          if "Project Budget ID" = '' then begin
              "No. Series" := JobsSetup."Budget Plan Nos";
              if NoSeriesMgt.AreRelated(JobsSetup."Budget Plan Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Project Budget ID" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(JobsSetup."Budget Plan Nos");
        END;

        "Created By":=USERID;
        //"Created On":=TODAY;
        "External Document No.":="Project Budget ID";
    end;
}
