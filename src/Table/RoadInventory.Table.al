table 72111 "Road Inventory"
{
    // BC29: Page 'Missing Page 72148' is missing
    // LookupPageId = "Missing Page 72148";
    // BC29: Page 'Missing Page 72148' is missing
    // DrillDownPageId = "Missing Page 72148";

    fields
    {
        field(1; "Road Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Link Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Road Class ID"; Code[20])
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
        field(4; "Road Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,National Trunk Road,National Secondary Road,County Road, Urban Road,KWS Road, Special Purpose Road, Unclassified Road';
            OptionMembers = " ","National Trunk Road","National Secondary Road","County Road"," Urban Road","KWS Road"," Special Purpose Road"," Unclassified Road";
        }
        field(5; "Carriageway Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Single,Dual';
            OptionMembers = " ",Single,Dual;
        }
        field(6; "Primary County ID"; Code[30])
        {
            TableRelation = County1.Code;
            DataClassification = ToBeClassified;
        }
        field(7; "Primary Region ID"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = filter(Region));
            DataClassification = ToBeClassified;
        }
        field(8; "Start Chainage(KM)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;

            trigger OnValidate()
            begin
                IF "Start Chainage(KM)"< 0 THEN
                ERROR('Value cannot be negative');
            end;
        }
        field(9; "End Chainage(KM)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;

            trigger OnValidate()
            begin
                IF "End Chainage(KM)" < 0 THEN
                  ERROR('Value cannot be negative');

                IF "End Chainage(KM)" < "Start Chainage(KM)" THEN
                  ERROR('End chainage should be greater than start chainage');

                IF "End Chainage(KM)" > 0 THEN
                  "Gazetted Road Length (KMs)":="End Chainage(KM)"-"Start Chainage(KM)";
            end;
        }
        field(10; "Gazetted Road Length (KMs)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 20 : 20;
        }
        field(11; "No. of Road Sections"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Road Section" where("Road Code" = field("Road Code")));
            Editable = false;
        }
        field(12; "Total Section Length (KMs)"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(13; "General Road Surface Condition"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Excellent,Good,Poor,Very Poor,Fair';
            OptionMembers = " ",Excellent,Good,Poor,"Very Poor",Fair;
        }
        field(14; "Start Point Longitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(15; "Start Point Latitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(16; "End Point Longitude"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 10 : 10;
        }
        field(17; "End Point Latitude"; Decimal)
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
        field(21; "Original Road Agency"; Code[20])
        {
            // BC29: Table 'Missing Table 72088' is missing
            // TableRelation = "Missing Table 72088".Field1 where(Field12 = filter(Yes));
            DataClassification = ToBeClassified;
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
            // BC29: Field type Date is not convertible to field type Code.
            // CalcFormula = count("Purchase Header" where("Document Type" = filter("Blanket Order"), "Contract Status" = filter(Signed), "Planned Commencement Date" = field("Road Code")));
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
            // BC29: Reference 'Field72000'
            // CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Line Type" = filter(Budget), Field72000 = field("Road Code")));
            Editable = false;
        }
        field(30; "Actual (Total Cost)"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field72000'
            // CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("Entry Type" = filter(Usage), Field72000 = field("Road Code")));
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
            Description = 'No. of Pending Roadside Devpt Apps';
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
        field(38; "Old Data"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Surface Type"; Code[20])
        {
            // BC29: Table 'Missing Table 72006' is missing
            // TableRelation = "Missing Table 72006".Field1;
            DataClassification = ToBeClassified;
        }
        field(40; "KeRRA Road Code"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(41; "Web GIS URL"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(42; "No. of Feasibility Studies"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "No. of Environmental Studies"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "No. of Topographic Surveys"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "No. of Traffic Census reports"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(46; "No. of Road Safety Audits"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(47; "No. of Works Purchase Req"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'No. of Works Purchase Requisitions';
            Description = 'No. of Works Purchase Req';
        }
        field(48; "No. of Tender Invitations"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Total Contract Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50; "Planned Construction Proj"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70064'
            // CalcFormula = count(Job where(Status = const(Planning), Field70064 = const(2), Field70027 = field("Road Code")));
            Caption = 'Planned Construction Projects';
            Description = 'Planned Construction Projects';
            Editable = false;
        }
        field(51; "Ongoing Construction Proj"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70064'
            // CalcFormula = count(Job where(Status = const(Open), Field70064 = const(2), Field70027 = field("Road Code")));
            Caption = 'Ongoing Construction Projects';
            Description = 'Ongoing Construction Projects';
            Editable = false;
        }
        field(52; "Completed Construction Proj"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70064'
            // CalcFormula = count(Job where(Status = const(Completed), Field70064 = const(2), Field70027 = field("Road Code")));
            Caption = 'Completed Construction Projects';
            Description = 'Completed Construction Projects';
            Editable = false;
        }
        field(53; "Construction Budget"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field72005'
            // CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Line Type" = const(Budget), Field72005 = const(2), Field72000 = field("Road Code")));
            Caption = 'Construction Budget (Total Cost)';
            Description = 'Construction Budget (Total Cost)';
            Editable = false;
        }
        field(54; "Construction Actual"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field72000'
            // CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("Entry Type" = const(Usage), Test = const('2'), Field72000 = field("Road Code")));
            Caption = 'Construction Actual (Total Cost)';
            Description = 'Construction Actual (Total Cost)';
            Editable = false;
        }
        field(55; "Planned Maintenance Proj"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70064'
            // CalcFormula = count(Job where(Status = const(Planning), Field70064 = const(3), Field70027 = field("Road Code")));
            Caption = 'Planned Maintenance Projects';
            Description = 'Planned Maintenance Projects';
            Editable = false;
        }
        field(56; "Ongoing Maintenance Proj"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70064'
            // CalcFormula = count(Job where(Status = const(Open), Field70064 = const(3), Field70027 = field("Road Code")));
            Caption = 'Ongoing Maintenance Projects';
            Description = 'Ongoing Maintenance Projects';
            Editable = false;
        }
        field(57; "Completed Maintenance Proj"; Integer)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70064'
            // CalcFormula = count(Job where(Status = const(Completed), Field70064 = const(3), Field70027 = field("Road Code")));
            Caption = 'Completed Maintenance Projects';
            Description = 'Completed Maintenance Projects';
            Editable = false;
        }
        field(58; "Maintenance Budget"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field72005'
            // CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Line Type" = const(Budget), Field72005 = const(2), Field72000 = field("Road Code")));
            Caption = 'Maintenance Budget (Total Cost)';
            Description = 'Maintenance Budget (Total Cost)';
            Editable = false;
        }
        field(59; "Maintenance Actual"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field72000'
            // CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("Entry Type" = const(Usage), Test = const('3'), Field72000 = field("Road Code")));
            Caption = 'Maintenance Actual (Total Cost)';
            Description = 'Maintenance Actual (Total Cost)';
            Editable = false;
        }
        field(60; "Road Valuation"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(61; Layer; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(62; Material; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(63; "Chainage Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(64; "KeRRA Road Reference Code"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65; "No. of App Roadside Devpt Apps"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Approved Roadside Devpt Apps';
        }
        field(66; "No. of Rej Roadside Devpt Apps"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'No. of Rejected Roadside Devpt Apps';
        }
        field(67; "Desired Road Reserve Width(M)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(68; "Authenti Road Reserve Width(M)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Authentic Road Reserve Width(M)';
        }
        field(69; "Actual Road Reserve Width(M)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(70; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(71; "Start Chainage Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Road Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Road Code", "Link Name", "Road Class ID", "Primary County ID", "Start Chainage(KM)", "End Chainage(KM)")
        {
        }
        fieldgroup(Brick; "Road Code", "Link Name", "Road Class ID", "Primary County ID", "Start Chainage(KM)", "End Chainage(KM)")
        {
        }
    }

    var
        // BC29: Table 'Missing Table 72004' is missing
        // RoadClass: Record "Missing Table 72004";
        // BC29: Table 'Missing Table 72102' is missing
        // RoadManagementSetup: Record "Missing Table 72102";
        NoSeriesManagement: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF "Road Code"='' THEN BEGIN
            // BC29: Table 72102 (Road Management Setup) is missing
            // RoadManagementSetup.GET();
            // RoadManagementSetup.TESTFIELD("KeRRA Road Code Nos");
            // if "Road Code" = '' then begin
                // "No. Series" := RoadManagementSetup."KeRRA Road Code Nos";
                // if NoSeriesManagement.AreRelated(RoadManagementSetup."KeRRA Road Code Nos", xRec."No. Series") then
                    // "No. Series" := xRec."No. Series";
                // "Road Code" := NoSeriesManagement.GetNextNo("No. Series", TODAY);
            // end else
                // NoSeriesManagement.TestManual(RoadManagementSetup."KeRRA Road Code Nos");
          END;
    end;
}
