table 70141 "IFS Tender Committee"
{
    LookupPageId = "IFS Tender Committee";
    DrillDownPageId = "IFS Tender Committee";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Linked to E-Procurement No. Series (Procurement Standing Committee No. Series field)';

            trigger OnValidate()
            begin
                IF "Document No."<>'' THEN
                  BEGIN

                    ProcurementSetup.TESTFIELD("IFS Tender Committee No.");
                    NoMgt.TestManual(ProcurementSetup."IFS Tender Committee No.");
                     "No. Series":=''
                END;
            end;
        }
        field(2; "Committee Type"; Code[10])
        {
            TableRelation = "Procurement Committee Types"."Committee Type";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ProcCommType.RESET;
                ProcCommType.SETRANGE("Committee Type","Committee Type");
                IF ProcCommType.FINDSET THEN BEGIN
                  ProcCommType.CALCFIELDS("Min. No. of Members");
                  "Min Required No. of Members":=ProcCommType."Min. No. of Members";
                  END;
            end;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Appointment Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Appointing Authority"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Tender Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(8; "Primary Region"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(9; "Primary Directorate"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(10; "Primary Department"; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Primary Directorate"));
            DataClassification = ToBeClassified;
        }
        field(11; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Created By"; Code[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "IFS Code"; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ifs.RESET;
                ifs.SETRANGE(Code,"IFS Code");
                IF ifs.FINDSET THEN BEGIN
                  ProcCommType.RESET;
                  ProcCommType.SETRANGE("Committee Type","Committee Type");
                  IF ProcCommType.FINDSET THEN BEGIN
                  Description:= "IFS Code" + '_'+ProcCommType.Description;

                  END;
                  "Document Date":=TODAY;
                  "External Document No":=ifs.Code;
                  "Appointment Effective Date":=TODAY;
                  "Tender Name":=ifs."Tender Name";
                  CompanyInfo.GET;
                  "Appointing Authority":=CompanyInfo."Headed By";
                  END;
            end;
        }
        field(17; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Cancelled';
            OptionMembers = Active,Cancelled;
        }
        field(19; "Contract No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "External Document No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Raised By"; Code[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(22; Name; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(23; "Staff Id"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(24; Designation; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Min Required No. of Members"; Decimal)
        {
            Description = 'Minimum Required No. of Members';
            Editable = false;
        }
        field(26; "Actual No. of Committee Memb"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("IFS Tender Committee Member" where("Document No." = field("Document No.")));
            Caption = 'Actual No. of Committee Members';
        }
        field(27; Duration; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(28; Location; Text[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(29; "Imprest Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Memo No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Road Code"; Code[30])
        {
            TableRelation = "Road Inventory";
            DataClassification = ToBeClassified;
        }
        field(32; "Road Section No."; Text[100])
        {
            TableRelation = "Road Section"."Road Section No.";
            DataClassification = ToBeClassified;
        }
        field(33; "Measurement Sheets"; Code[30])
        {
            TableRelation = "Inspection & Payment Header";
            DataClassification = ToBeClassified;
        }
        field(34; "Tender No"; Code[100])
        {
            TableRelation = "Procurement Request".No;
            DataClassification = ToBeClassified;
        }
        field(35; "Opening Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Reference Number"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,IFP,IFS,Order,Contract';
            OptionMembers = " ",IFP,IFS,"Order",Contract;
        }
        field(39; "IFP Code"; Code[30])
        {
            TableRelation = "Request For Information".Code where(Status = const(Released));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                RequestForInformation.RESET;
                RequestForInformation.SETRANGE(Code,"IFP Code");
                IF RequestForInformation.FINDSET THEN
                  Description:=RequestForInformation.Description;
            end;
        }
        field(41; "Project ID"; Code[20])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // Job.RESET;
                // Job.SETRANGE(Job."No.","Project ID");
                // IF Job.FINDSET THEN
                //   BEGIN
                //     "Project Name":=Job.Description;
                //     "Contract No.":=Job."Purchase Contract ID";
                //     VALIDATE("Contract No.");
                //   END;
                //
                // ProcurementCommitteeTypes.RESET;
                // ProcurementCommitteeTypes.SETRANGE(ProcurementCommitteeTypes."Committee Type","Committee Type");
                // IF ProcurementCommitteeTypes.FINDSET THEN
                //  BEGIN
                //     Description:=ProcurementCommitteeTypes.Description+' for '+"Project Name";
                //    END;
            end;
        }
        field(42; "Project Name"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Inspection Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Inspection Venue"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Application Area"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Sourcing,Inspection';
            OptionMembers = " ",Sourcing,Inspection;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Committee Type")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        Emp: Record Employee;
        UserSetup: Record "User Setup";
        ProcCommType: Record "Procurement Committee Types";
        ifs: Record "Standard Purchase Code";
        CompanyInfo: Record "Company Information";
        TargetGroupsSubCategories: Record "Target Groups SubCategories";
        RequestForInformation: Record "Request For Information";

    trigger OnInsert()
    begin
        IF "Document No."='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("IFS Tender Committee No.");
        if "Document No." = '' then begin
            "No. Series" := ProcurementSetup."IFS Tender Committee No.";
            if NoMgt.AreRelated(ProcurementSetup."IFS Tender Committee No.", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "Document No." := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."IFS Tender Committee No.");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID",USERID);
        IF UserSetup.FINDSET THEN BEGIN
          "Raised By":=USERID;
          Name:=UserSetup."Employee Name";
          "Staff Id":=UserSetup."User Employee No.";
          Emp.RESET;
          Emp.SETRANGE("No.",UserSetup."User Employee No.");
          IF Emp.FINDSET THEN
            Designation:=Emp."Job Title";
          "Primary Department":=Emp."Department Code";
          "Primary Directorate":=Emp."Directorate Code";
          "Primary Region":=Emp.Region;
          END;
    end;
}
