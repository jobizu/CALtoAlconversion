table 72027 "Road Section"
{
    // BC29: Page 'Missing Page 72037' is missing
    // LookupPageId = "Missing Page 72037";
    // BC29: Page 'Missing Page 72037' is missing
    // DrillDownPageId = "Missing Page 72037";

    fields
    {
        field(1; "Road Section No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Road Code"; Code[10])
        {
            TableRelation = "Road Inventory"."Road Code";
            DataClassification = ToBeClassified;
        }
        field(3; "Section Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Road Class ID"; Code[20])
        {
            // BC29: Table 'Missing Table 72004' is missing
            // TableRelation = "Missing Table 72004".Field1;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // BC29: Table 72004 (Road Class) is missing
                // RoadClass.RESET;
                // RoadClass.SETRANGE(RoadClass."Road Class ID","Road Class ID");
                // IF RoadClass.FINDSET THEN
                 // "Desired Road Reserve Width(M)":=RoadClass."Desired Road Reserve Width (M)";
            end;
        }
        field(5; "Road Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Primary National,Secondary National,County Road';
            OptionMembers = " ","Primary National","Secondary National","County Road";
        }
        field(6; "Carriageway Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Single,Dual';
            OptionMembers = " ",Single,Dual;
        }
        field(7; "Primary Constituency ID"; Code[20])
        {
            TableRelation = Constituency.Code;
            DataClassification = ToBeClassified;
        }
        field(8; "Primary County ID"; Code[20])
        {
            TableRelation = County1.Code;
            DataClassification = ToBeClassified;
        }
        field(9; "Primary Region ID"; Code[20])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = filter(Region));
            DataClassification = ToBeClassified;
        }
        field(10; "Start Chainage(KM)"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 999999999999.0;

            trigger OnValidate()
            begin
                IF "Start Chainage(KM)"< 0 THEN BEGIN
                  ERROR('Value cannot be negative');
                  END;
            end;
        }
        field(11; "End Chainage(KM)"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 999999999999.0;

            trigger OnValidate()
            begin
                IF "End Chainage(KM)"< 0 THEN BEGIN
                  ERROR('Value cannot be negative');
                  END;

                IF "End Chainage(KM)" < "Start Chainage(KM)" THEN
                  ERROR('End Chainage cannot be less than start chainage');

                IF "End Chainage(KM)"> 0 THEN BEGIN
                  "Total Road Length (KMs)":="End Chainage(KM)"-"Start Chainage(KM)";
                  END;
            end;
        }
        field(12; "Total Road Length (KMs)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "Start Point Longitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(14; "Start Point Latitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(15; "End Point Longitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(16; "End Point Latitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(18; "Paved Road Length (Km)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(19; "Paved Road Length %"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(20; "Unpaved Road Length %"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(22; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Last Road Condition Survey ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Last Road Cond. Survey Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Last Road Condition Survey Date';
        }
        field(25; "No. of Awarded Contracts"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Blanket Order"), "Contract Status" = filter(Signed)));
            Editable = false;
        }
        field(26; "No. of Planned Road Projects"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70027'
            // CalcFormula = count(Job where(Field70027 = field("Road Code"), Status = filter(Planning)));
            Editable = false;
        }
        field(27; "No. of Ongoing Road Projects"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70027'
            // CalcFormula = count(Job where(Field70027 = field("Road Code"), Status = filter(Open)));
            Editable = false;
        }
        field(28; "No. of Completed Road Projects"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70027'
            // CalcFormula = count(Job where(Field70027 = field("Road Code"), Status = filter(Completed)));
            Editable = false;
        }
        field(29; "Budget (Total Cost)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Line Type" = filter(Budget)));
            Editable = false;
        }
        field(30; "Actual (Total Cost)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("Entry Type" = filter(Usage)));
            Editable = false;
        }
        field(31; "No. of Res. Land Acq. W_orders"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Res. Land Acq. W_orders';
        }
        field(32; "No. of Roadside Devpt Apps"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Roadside Devpt Apps';
        }
        field(33; "No. of Enchmt Stop W_orders"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Enchmt Stop W_orders';
        }
        field(34; "No. of Axle Load Inspections"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(35; "No. of Axle Load Exempt Prmts"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Axle Load Exempt Prmts';
        }
        field(36; "No. of Filed Road Misuse Inc."; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Filed Road Misuse Inc.';
        }
        field(37; "Total No. of Fatalities"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(38; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Section Surface Type"; Code[20])
        {
            // BC29: Table 'Missing Table 72006' is missing
            // TableRelation = "Missing Table 72006".Field1;
            DataClassification = ToBeClassified;
        }
        field(40; "UnPaved Road Length (Km)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(41; "Chainage Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(42; "Desired Road Reserve Width(M)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Authenti Road Reserve Width(M)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Authentic Road Reserve Width(M)';
        }
        field(44; "Actual  Road Reserve Width(M)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Paved Road Length %", "Road Section No.", "Road Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Road Section No.", "Road Code", "Section Name")
        {
        }
        fieldgroup(Brick; "Road Section No.", "Road Code", "Section Name")
        {
        }
    }

    var
        // BC29: Table 'Missing Table 52017' is missing
        // RMSSetup: Record "Missing Table 52017";
        NoSeriesMgt: Codeunit "No. Series";
        RoadInventory: Record "Road Inventory";
        // BC29: Table 'Missing Table 72004' is missing
        // RoadClass: Record "Missing Table 72004";

    trigger OnInsert()
    begin
        IF "Road Section No." ='' THEN BEGIN
          // BC29: Table 52017 is missing
          // RMSSetup.GET();
         // RMSSetup.TESTFIELD("Section Nos");
         // if "Road Section No." = '' then begin
             // "No. Series" := RMSSetup."Section Nos";
             // if NoSeriesMgt.AreRelated(RMSSetup."Section Nos", xRec."No. Series") then
                 // "No. Series" := xRec."No. Series";
             // "Road Section No." := NoSeriesMgt.GetNextNo("No. Series", TODAY);
         // end else
             // NoSeriesMgt.TestManual(RMSSetup."Section Nos");
         END;

        RoadInventory.RESET;
        RoadInventory.SETRANGE("Road Code","Road Code");
        IF RoadInventory.FINDSET THEN BEGIN
          "Carriageway Type":=RoadInventory."Carriageway Type";
          "Road Class ID":=RoadInventory."Road Class ID";
          "Road Category":=RoadInventory."Road Category";
          "Primary County ID":=RoadInventory."Primary County ID";
          "Primary Region ID":=RoadInventory."Primary Region ID";
          END;
    end;
}
