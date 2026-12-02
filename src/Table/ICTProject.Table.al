table 56058 "ICT Project"
{

    fields
    {
        field(1; "No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Job No"; Code[10])
        {
            // BC29: Field type Time is not convertible to field type Integer.
            // TableRelation = Job."No." where("Test CC" = const(4), Blocked = const(" "));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Job.RESET;
                Job.SETRANGE("No.","Job No");
                IF Job.FINDSET THEN BEGIN
                  "Internal PM":=Job."Project Manager";
                  "Contractor No.":=Job."Bill-to Name";
                  "Contractor Name":=Job."Bill-to Customer No.";
                  END;
            end;
        }
        field(3; "Primary Purchase Contract ID"; Code[10])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const("Blanket Order"), "Contract Status" = const(Signed));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                contract.RESET;
                contract.SETRANGE("No.","Primary Purchase Contract ID");
                IF contract.FINDSET THEN BEGIN
                  "IFS Code":=contract."IFS Code";
                  "Notice of Award No.":=contract."Notice of Award No.";
                  "External Contract Reference":=contract."Your Reference";
                  "Awarded Bid No":=contract."Awarded Bid No";
                  "Contract Amount Inc Taxes":=contract."Award Tender Sum Inc Taxes";
                  "Contract Start Date":=contract."Contract Start Date";
                  "Contract End Date":=contract."Contract End Date";
                  Description:=contract."Contract Description";
                  Noticeofaward.RESET;
                  Noticeofaward.SETRANGE(Code,contract."Notice of Award No.");
                  IF Noticeofaward.FINDSET THEN BEGIN
                    "Notice of Award Date":=Noticeofaward."Document Date";
                    END;
                  END;
            end;
        }
        field(4; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Internal PM"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
        }
        field(6; "Contracting Project Manager"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Client PM Phone No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Client PM email Address"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Responsible ICT Lead"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            DataClassification = ToBeClassified;
        }
        field(11; "External Contract Reference"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Contractor No."; Code[30])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(13; "Contractor Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Contract Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Contract End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Notice of Award No."; Code[20])
        {
            TableRelation = "Bid Tabulation Header".Code where("Document Type" = const("Notice of Award"));
            DataClassification = ToBeClassified;
        }
        field(17; "Notice of Award Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Awarded Bid No"; Code[10])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Quote));
            DataClassification = ToBeClassified;
        }
        field(19; "Contract Amount Inc Taxes"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "IFS Code"; Code[10])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(21; "No. of Filed Project Meetings"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Project Meeting Registrer" where("Project ID" = field("No.")));
        }
        field(22; "No. of Daily Work Records"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "No. of Inspections"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "No.Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Steering Committee"; Code[10])
        {
            TableRelation = "IFS Tender Committee"."Document No." where("Reference Number" = const('1'));
            DataClassification = ToBeClassified;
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
        NoSeriesMgt: Codeunit "No. Series";
        ICT: Record "ICT Helpdesk Global Parameters";
        Job: Record Job;
        contract: Record "Purchase Header";
        Noticeofaward: Record "Bid Tabulation Header";

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
          ICT.GET;
          ICT.TESTFIELD(ICT."ICT Project Nos");
          if "No." = '' then begin
              "No.Series" := ICT."ICT Project Nos";
              if NoSeriesMgt.AreRelated(ICT."ICT Project Nos", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              "No." := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(ICT."ICT Project Nos");
        END;
    end;
}
