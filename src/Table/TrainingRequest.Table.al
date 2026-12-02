table 69039 "Training Request"
{
    LookupPageId = "Approved Leave Application";
    DrillDownPageId = "Approved Leave Application";

    fields
    {
        field(1; "Request No."; Code[20])
        {
        }
        field(2; "Request Date"; Date)
        {
        }
        field(3; "Employee No"; Code[10])
        {
            TableRelation = Employee;
        }
        field(4; "Employee Name"; Text[50])
        {
        }
        field(5; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(6; "Department Code"; Code[10])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(7; Status; Option)
        {
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(8; Designation; Text[100])
        {
        }
        field(9; Period; DateFormula)
        {
        }
        field(10; "No. Of Days"; Decimal)
        {
        }
        field(11; "Training Insitution"; Text[50])
        {
        }
        field(12; Venue; Text[30])
        {

            trigger OnValidate()
            begin
                CALCFIELDS(Budget,Actual,Commitment);
                "Available Funds":=Budget-Actual-Commitment;
            end;
        }
        field(13; "Tuition Fee"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost":="Tuition Fee"+"Per Diem"+"Air Ticket";
            end;
        }
        field(14; "Per Diem"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost":="Tuition Fee"+"Per Diem"+"Air Ticket";
            end;
        }
        field(15; "Air Ticket"; Decimal)
        {

            trigger OnValidate()
            begin
                "Total Cost":="Tuition Fee"+"Per Diem"+"Air Ticket";
            end;
        }
        field(16; "Total Cost"; Decimal)
        {
        }
        field(17; "Course Title"; Code[20])
        {
            TableRelation = "Training Needs"."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF TrainingNeeds.GET("Course Title") THEN
                Description:=TrainingNeeds.Description;
            end;
        }
        field(18; Description; Text[150])
        {
        }
        field(19; "Planned Start Date"; Date)
        {

            trigger OnValidate()
            begin
                CALCFIELDS(Budget,Actual,Commitment);
                "Available Funds":=Budget-Actual-Commitment;
            end;
        }
        field(20; "Planned End Date"; Date)
        {

            trigger OnValidate()
            begin
                CALCFIELDS(Budget,Actual,Commitment);
                "Available Funds":=Budget-Actual-Commitment;

                "No. Of Days":=("Planned End Date"-"Planned Start Date")+1;
            end;
        }
        field(21; "Country Code"; Code[10])
        {
            TableRelation = "Country/Region";

            trigger OnValidate()
            begin
                IF CountryRec.GET("Country Code") THEN
                BEGIN
                //Currency:=CountryRec."Currency Label";
                END;
            end;
        }
        field(22; "CBK Website Address"; Text[250])
        {
        }
        field(23; "Exchange Rate"; Decimal)
        {
            DecimalPlaces = 4 : 4;

            trigger OnValidate()
            begin
                "Total Cost (LCY)":="Exchange Rate" *"Total Cost";
                 CALCFIELDS(Budget,Actual,Commitment);
                 "Available Funds":=Budget-Actual-Commitment;
            end;
        }
        field(24; "Total Cost (LCY)"; Decimal)
        {
        }
        field(25; Currency; Code[10])
        {
            TableRelation = Currency;
        }
        field(26; Budget; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("G/L Budget Entry".Amount where("Budget Name" = field("Budget Name"), "G/L Account No." = field("GL Account"), "Global Dimension 1 Code" = field("Department Code")));
            Editable = false;
        }
        field(27; Actual; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("G/L Entry".Amount where("G/L Account No." = field("GL Account"), "Global Dimension 1 Code" = field("Department Code")));
            Editable = false;
        }
        field(28; Commitment; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Cannot calculate Sum or Average for the field Vehicle Allocated because it is not a numeric field (Decimal, BigInteger, Integer, or Duration data type
            // CalcFormula = sum("Daily Work Ticket Lines"."Vehicle Allocated" where("Driver Allocated" = field("GL Account"), Field6 = field("Department Code")));
            Editable = false;
        }
        field(29; "GL Account"; Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(30; "Budget Name"; Code[10])
        {
            TableRelation = "G/L Budget Name";
            Caption = 'Fiscal Year';
        }
        field(31; "Available Funds"; Decimal)
        {
        }
        field(32; "Need Source"; Option)
        {
            OptionCaption = 'Appraisal,Succesion,Training,Employee,Employee Skill Plan';
            OptionMembers = Appraisal,Succesion,Training,Employee,"Employee Skill Plan";
        }
        field(33; "Training Objective"; Text[250])
        {
        }
        field(34; "User ID"; Code[20])
        {
        }
        field(44; "Commisioner No"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal.Code,"Commisioner No");
                DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                IF DimVal.FIND('-') THEN
                "Commissioner Name":=DimVal.Name;
            end;
        }
        field(45; "Commissioner Name"; Text[30])
        {
        }
        field(46; Commissioner; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Request No.")
        {
            Clustered = true;
        }
    }

    var
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        empl: Record Employee;
        TrainingNeeds: Record "Training Needs";
        CountryRec: Record "Country/Region";
        CompanyInfo: Record "Company Information";
        PurchSetup: Record "Purchases & Payables Setup";
        DimVal: Record "Dimension Value";

    trigger OnInsert()
    begin
        IF "Request No." = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Training Request Nos");
          if "Request No." = '' then begin
              "No. Series" := HumanResSetup."Training Request Nos";
              if NoSeriesMgt.AreRelated(HumanResSetup."Training Request Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "Request No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Training Request Nos");
        "GL Account":=HumanResSetup."Account No (Training)";
        END;
         "Request Date":=TODAY;

         "User ID":=USERID;
          IF UserSetup.GET(USERID) THEN
          BEGIN
          //"Employee No":=UserSetup."Open Service Contract";
           IF empl.GET(UserSetup."Global Dimension 1 Code") THEN
           "Employee Name":=empl."First Name"+ ' '+empl."Middle Name"+' '+empl."Last Name";
           "Department Code":=empl."Global Dimension 1 Code";
            Designation:=empl."Job Title";
          END;

        IF CompanyInfo.GET THEN
        //"CBK Website Address":=CompanyInfo."CBK Web Address";

        IF PurchSetup.GET THEN
        "Budget Name":=PurchSetup."Requisition No";
    end;
}
