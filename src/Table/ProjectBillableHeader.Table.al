table 65042 "Project Billable Header"
{

    fields
    {
        field(1; "Project Billable ID"; Code[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                IF "Project Billable ID" <> xRec."Project Billable ID" THEN BEGIN
                  JobsSetup.GET;
                  NoSeriesMgt.TestManual(JobsSetup."Billable Nos");
                  "No. Series" := '';
                END;
            end;
        }
        field(3; "Project ID"; Code[30])
        {
            TableRelation = if ("Project Type" = const("Fixed Price Billing")) Job."No." where("Project Type" = const("Fixed-Price")) else if ("Project Type" = const("Time & Material")) Job."No." where("Project Type" = const("Time and Material"));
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
        field(16; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Created On"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Total billable Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Billable Project Lines"."Billing Price" where("Project Billable ID" = field("Project Billable ID")));
        }
        field(19; "Total billable Amount(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Billable Project Lines"."Billing Price(LCY)" where("Project Billable ID" = field("Project Billable ID")));
        }
        field(20; "Project Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Fixed Price Billing,Time & Material';
            OptionMembers = "Fixed Price Billing","Time & Material";
        }
    }
    keys
    {
        key(Key1; "Project Billable ID")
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
        IF "Project Billable ID" = '' THEN BEGIN
          JobsSetup.TESTFIELD("Billable Nos");
          if "Project Billable ID" = '' then begin
              "No. Series" := JobsSetup."Billable Nos";
              if NoSeriesMgt.AreRelated(JobsSetup."Billable Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Project Billable ID" := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(JobsSetup."Billable Nos");
        END;

        "Created By":=USERID;
        "Created On":=TODAY;
        "External Document No.":="Project Billable ID";
    end;
}
