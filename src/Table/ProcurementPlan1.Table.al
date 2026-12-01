table 70008 "Procurement Plan 1"
{
    LookupPageId = "Procurement Plan Listing";
    DrillDownPageId = "Procurement Plan Listing";

    fields
    {
        field(1; "Plan Year"; Code[20])
        {
        }
        field(2; "Plan Item No"; Code[20])
        {
            NotBlank = true;
        }
        field(3; "Procurement Type"; Option)
        {
            OptionMembers = " ",Service,Goods,Works;

            trigger OnValidate()
            begin
                IF "Procurement Type"="Procurement Type"::Service THEN
                Type:=Type::"G/L Account";

                IF "Procurement Type"="Procurement Type"::Goods THEN
                Type:=Type::Item;

                IF "Procurement Type"="Procurement Type"::Works THEN
                Type:=Type::"G/L Account";
            end;
        }
        field(4; "Unit of Measure"; Code[10])
        {
            TableRelation = "Unit of Measure";
        }
        field(5; "Unit Cost"; Decimal)
        {

            trigger OnValidate()
            begin
                "Estimated Cost":=Quantity*"Unit Cost";
            end;
        }
        field(6; "Procurement Method"; Code[10])
        {
            TableRelation = "Procurement Method";
        }
        field(7; "Source of Funds"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(8; "Estimated Cost"; Decimal)
        {
        }
        field(9; "Advertisement Date"; Date)
        {
        }
        field(10; "Bid/Quotation Opening Date"; Date)
        {
        }
        field(11; "Proposal Evaluation date"; Date)
        {
        }
        field(12; "Financial Opening date"; Date)
        {
        }
        field(13; "Negotiation date"; Date)
        {
        }
        field(14; "Notification of award date"; Date)
        {
        }
        field(15; "Contract Date"; Date)
        {
        }
        field(16; "Contract End Date (Planned)"; Date)
        {
        }
        field(17; "Department Code"; Code[10])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
        }
        field(18; "TOR/Technical specs due Date"; Date)
        {
        }
        field(19; "Item Description"; Text[250])
        {
        }
        field(20; Quantity; Decimal)
        {

            trigger OnValidate()
            begin
                VALIDATE("Unit Cost");
            end;
        }
        field(21; Category; Code[10])
        {
        }
        field(22; "Process Type"; Option)
        {
            OptionMembers = " ",Direct,RFQ,RFP,Tender;
        }
        field(23; "Approved Budget"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry1".Amount where("Budget Name" = field("Plan Year"), "Procurement Item" = field("Plan Item No")));
        }
        field(24; "Plan Status"; Option)
        {
            OptionMembers = " ",Open,Approved,Rejected;
        }
        field(25; Type; Option)
        {
            OptionMembers = " ","G/L Account",Item,"  ","Fixed Asset","Charge (Item)";
        }
        field(26; "No."; Code[20])
        {
            TableRelation = if (Type = const(" ")) "Standard Text" else if (Type = const("G/L Account")) "G/L Account" else if (Type = const(Item)) Item else if (Type = const(3)) Resource else if (Type = const("Fixed Asset")) "Fixed Asset" else if (Type = const("Charge (Item)")) "Item Charge";

            trigger OnValidate()
            begin
                IF GLAcc.GET("No.") THEN
                BEGIN
                "Item Description":=GLAcc.Name;
                END;


                IF ItemRec.GET("No.") THEN
                BEGIN
                 "Item Description":=ItemRec.Description;
                 "Unit of Measure":=ItemRec."Base Unit of Measure";
                 "Unit Cost":=ItemRec."Last Direct Cost";

                END;
            end;
        }
        field(27; Actual; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("G/L Entry".Amount where("Procurement Plan Item" = field("Plan Item No"), "Procurement Plan" = field("Plan Year")));
        }
        field(28; Commitment; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Commitment Entries1".Amount where("Procurement Plan" = field("Plan Year"), "Vote Item" = field("Plan Item No")));
        }
        field(29; Test; Code[10])
        {
        }
        field(30; "Requisition Items"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Procurement Plan" = field("Plan Year"), "Procurement Plan Item" = field("Plan Item No"), "Requisition Status" = const(Approved)));
        }
        field(31; "Funding Source Code"; Code[10])
        {
            TableRelation = "Funding Source";
        }
        field(32; "Output Code"; Code[10])
        {
        }
        field(33; "Objective Code"; Code[10])
        {
        }
        field(34; "Outcome Code"; Code[10])
        {
        }
        field(35; "Target Groups"; Code[10])
        {
            TableRelation = "Vendor Target Groups".Code;
        }
        field(36; "Margin of preference for Local"; Decimal)
        {
        }
        field(37; "Quarter 1 Amount"; Decimal)
        {
        }
        field(38; "Quarter 2 Amount"; Decimal)
        {
        }
        field(39; "Quarter 3 Amount"; Decimal)
        {
        }
        field(40; "Quarter 4 Amount"; Decimal)
        {
        }
        field(41; "Quarter 1 Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(42; "Quarter 2 Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Quarter 3 Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Quarter 4 Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(45; Youth; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(46; Women; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(47; PWD; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(48; "Citizen Contractors"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5700; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center";
            DataClassification = ToBeClassified;
            Caption = 'Responsibility Center';
        }
        field(5701; "Job ID"; Code[10])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(5702; "Job Task No."; Code[10])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job ID"), "Directorate Code" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(5703; "Workplan Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job ID"), "Directorate Code" = field("Directorate Code"));
            DataClassification = ToBeClassified;
            Caption = 'Job Task No.';

            trigger OnValidate()
            begin
                VALIDATE("Job Task No.","Workplan Task No.");
            end;
        }
        field(70000; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70001; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
        field(70026; "Item Category"; Code[20])
        {
            TableRelation = "Item Category".Code where(Indentation = const(0));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*ItemCategory.RESET;
                ItemCategory.SETRANGE("Item No","Item Category Description");
                IF ItemCategory.FIND('-') THEN
                  "Item Category Description":=ItemCategory.Description;*/
            end;
        }
        field(70027; "General Item Category"; Code[20])
        {
            Enabled = false;
            TableRelation = "General Item Categories".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Plan Year", "Department Code", "Plan Item No")
        {
            SumIndexFields = "Estimated Cost";
            Clustered = true;
        }
        key(Key2; "Source of Funds")
        {
            SumIndexFields = "Estimated Cost";
        }
        key(Key3; "Plan Item No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Plan Year", "Plan Item No", "Item Description", "Estimated Cost", "Approved Budget")
        {
        }
    }

    var
        GLAcc: Record "G/L Account";
        ItemRec: Record Item;

    procedure CheckAttachment(var ProcurementPlan: Record "Procurement Plan 1") LinkExists: Boolean
    var
        RecLink: Record "Record Link";
        SearchString: Text[50];
        ProcPlanRef: RecordRef;
        RecLinkRef: RecordRef;
    begin
        ProcPlanRef.GETTABLE(ProcurementPlan);
        SearchString:=FORMAT(ProcPlanRef.RECORDID);

        RecLink.SETFILTER(RecLink."Record ID",SearchString);
        IF RecLink.FIND('-') THEN
        BEGIN
        LinkExists:=TRUE;
        REPEAT
         //MESSAGE('%1 %2',RecLink."Link ID",RecLink.Description);
        UNTIL RecLink.NEXT=0;
        END
        ELSE
        LinkExists:=FALSE;
    end;

    procedure FindManagersEmail(var ProcurePlan: Record "Procurement Plan 1") Memailaddress: Text[50]
    var
        Jobs: Record "Company Jobs";
        Emp: Record Employee;
    begin
        Jobs.RESET;
        Jobs.SETRANGE(Jobs.Management,TRUE);
        Jobs.SETRANGE(Jobs."Dimension 1",ProcurePlan."Department Code");
        IF Jobs.FIND('-') THEN
        BEGIN
        //MESSAGE('%1',Jobs."Job ID");
        Emp.RESET;
        Emp.SETRANGE(Emp.Position,Jobs."Job ID");
        IF Emp.FIND('-') THEN
        Memailaddress:=Emp."Company E-Mail";
        IF Memailaddress='' THEN
        ERROR('set company address for employee %1',Emp."No.");
        END
        ELSE
        ERROR('Manager for Department %1 has not been defined in the system',ProcurePlan."Department Code");
    end;
}
