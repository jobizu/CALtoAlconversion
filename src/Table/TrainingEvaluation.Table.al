table 69040 "Training Evaluation"
{
    LookupPageId = "Approved Leave Application";
    DrillDownPageId = "Approved Leave Application";

    fields
    {
        field(1; "No."; Code[20])
        {
        }
        field(2; "Evaluation  Date"; Date)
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
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(8; Designation; Text[30])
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
            end;
        }
        field(21; "Country Code"; Code[10])
        {
            TableRelation = "Country/Region";

            trigger OnValidate()
            begin
                 IF CountryRec.GET("Country Code") THEN
                 BEGIN
                // Currency:=CountryRec."Currency Label";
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
        field(32; "Request No"; Code[20])
        {
            TableRelation = "Training Request" where(Status = const(Pending));

            trigger OnValidate()
            begin
                IF TrainingReq.GET("Request No") THEN
                BEGIN
                 "Employee No":=TrainingReq."Employee No";
                 "Employee Name":=TrainingReq."Employee Name";
                 "Department Code":=TrainingReq."Department Code";
                 Designation:=TrainingReq.Designation;
                 "Training Insitution":=TrainingReq."Training Insitution";
                 Venue:=TrainingReq.Venue;
                 Description:=TrainingReq.Description;
                 "Planned Start Date":=TrainingReq."Planned Start Date";
                 "Planned End Date":=TrainingReq."Planned End Date";
                 "No. Of Days":=TrainingReq."No. Of Days";

                TrainingEvalTemplate.RESET;
                IF TrainingEvalTemplate.FIND('-') THEN
                REPEAT
                TrainingEvalLines.INIT;
                TrainingEvalLines."Evaluation No":="No.";
                TrainingEvalLines.Question:=TrainingEvalTemplate.Question;
                TrainingEvalLines."Line No":=TrainingEvalTemplate."Line No";
                TrainingEvalLines.Bold:=TrainingEvalTemplate.Bold;
                TrainingEvalLines."Answer Type":=TrainingEvalTemplate."Answer Type";
                IF NOT TrainingEvalLines.GET(TrainingEvalLines."Line No",TrainingEvalLines."Evaluation No") THEN
                TrainingEvalLines.INSERT


                UNTIL TrainingEvalTemplate.NEXT=0;


                END;
            end;
        }
        field(33; "User ID"; Code[20])
        {
        }
        field(34; "Qualification Type"; Option)
        {
            OptionMembers = " ",Academic,Professional,Technical,Experience,"Personal Attributes";
        }
        field(35; "Qualification Code"; Code[10])
        {
            // BC29: Reference 'Field50001'
            // TableRelation = Qualification.Code where(Field50001 = field("Qualification Type"));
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
        HumanResSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        empl: Record Employee;
        TrainingNeeds: Record "Training Needs";
        CountryRec: Record "Country/Region";
        CompanyInfo: Record "Company Information";
        PurchSetup: Record "Purchases & Payables Setup";
        TrainingReq: Record "Training Request";
        TrainingEvalTemplate: Record "Training Evaluation Template";
        TrainingEvalLines: Record "Training Evaluation Lines 1";

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD(HumanResSetup."Training Evaluation Nos");
          if "No." = '' then begin
              "No. Series" := HumanResSetup."Training Evaluation Nos";
              if NoSeriesMgt.AreRelated(HumanResSetup."Training Evaluation Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HumanResSetup."Training Evaluation Nos");
        //"GL Account":=HumanResSetup."Account No (Training)";
        END;
         "Evaluation  Date":=TODAY;

         /*//"Request ID":=USERID;
          IF UserSetup.GET(USERID) THEN
          BEGIN
          "Employee No":=UserSetup."Employee No.";
           IF empl.GET(UserSetup."Employee No.") THEN
           "Employee Name":=empl."First Name"+ ' '+empl."Middle Name"+' '+empl."Last Name";
           "Department Code":=empl."Global Dimension 1 Code";
            Designation:=empl."Job Title";
          END;

        IF CompanyInfo.GET THEN
        "CBK Website Address":=CompanyInfo."CBK Web Address";

        IF PurchSetup.GET THEN
        "Budget Name":=PurchSetup."Effective Procurement Plan"; */
    end;
}
