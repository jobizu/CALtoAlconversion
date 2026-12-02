table 69600 "Company Positions"
{
    // BC29: Page 'Missing Page 69832' is missing
    // LookupPageId = "Missing Page 69832";
    // BC29: Page 'Missing Page 69832' is missing
    // DrillDownPageId = "Missing Page 69832";

    fields
    {
        field(1; "Position ID"; Code[20])
        {
            NotBlank = true;
        }
        field(2; "Job Title"; Text[250])
        {
        }
        field(3; "Directly Reports To"; Code[30])
        {
            TableRelation = "Company Positions";
            DataClassification = ToBeClassified;
            Caption = 'Hierarchically (Directly) Reports To';
        }
        field(4; "Indirectly Reports To"; Code[30])
        {
            TableRelation = "Company Positions";
            DataClassification = ToBeClassified;
            Caption = 'Functionally (Indirectly) Reports To';
        }
        field(5; "Executive Summary/Job Purpose"; Text[2000])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Designation Group"; Code[30])
        {
            // BC29: Table 'Missing Table 69601' is missing
            // TableRelation = "Missing Table 69601";
            DataClassification = ToBeClassified;
        }
        field(7; "Job Grade ID"; Code[30])
        {
            TableRelation = "Salary Scales";
            DataClassification = ToBeClassified;
        }
        field(8; "Overall Appointment Authority"; Code[30])
        {
            // BC29: Reference 'Field80016'
            // TableRelation = "Responsibility Center".Code where("Blocked?" = const(false), Field80016 = filter(2 | 1));
            DataClassification = ToBeClassified;
        }
        field(9; "Seniority Level"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Operational Level,Mid-Level,Senior-Level,Executive,Supervisory Level';
            OptionMembers = " ","Entry-Level","Mid-Level","Senior Level",Executive,"Supervisory Level";
        }
        field(10; "Default Terms of Service"; Code[30])
        {
            // BC29: Table 'Missing Table 69617' is missing
            // TableRelation = "Missing Table 69617";
            DataClassification = ToBeClassified;
        }
        field(11; "Employment Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Permanent,Contract,Casual,Secondment,Internship,Attachment,Volunteer';
            OptionMembers = Permanent,Contract,Casual,Secondment,Internship,Attachment,Volunteer;
        }
        field(12; Directorate; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = filter(Directorate), "Blocked?" = const(false));
            DataClassification = ToBeClassified;
        }
        field(13; Department; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = filter(Department), "Blocked?" = const(false));
            DataClassification = ToBeClassified;
        }
        field(14; "Minimum Academic Qualification"; Code[30])
        {
            // BC29: Reference 'Field69600'
            // TableRelation = Qualification where(Field69600 = filter(1), Field69604 = filter(No));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // BC29: Qualification field "Academic Hierachy Code" is missing
                // IF Qualification.GET("Minimum Academic Qualification") THEN
                  // "Academic Hierarchy Code":=Qualification."Academic Hierachy Code";
            end;
        }
        field(15; "Minimum Work Experience"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Minimum Mngmnt Experience"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Minimum Management Experience';
        }
        field(17; "Default Probation Period"; DateFormula)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Default Duty Station"; Code[30])
        {
            // BC29: Table 'Missing Table 69606' is missing
            // TableRelation = "Missing Table 69606";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // BC29: Table 69601 (Designation Groups) is missing
                // IF DesignationGroups.GET("Default Duty Station") THEN BEGIN
                  // "Job Grade ID":=DesignationGroups."Job Grade";
                  // END;
            end;
        }
        field(19; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Travel Frequency"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'None,Occassional,Frequent';
            OptionMembers = None,Occassional,Frequent;
        }
        field(21; "Default Work Shift"; Code[30])
        {
            // BC29: Table 'Missing Table 69624' is missing
            // TableRelation = "Missing Table 69624";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // BC29: Table 69624 (Employee Work Shift) is missing
                // IF EmployeeWorkShift.GET("Default Work Shift") THEN
                  // "Work Shift Description":=EmployeeWorkShift.Description;
            end;
        }
        field(22; "Work Shift Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Additional Responsibilities"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Additional Responsibilities may be added';
        }
        field(24; "Loc Relocation/Transfers"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Local Relocation/Transfers Apply';
        }
        field(25; "Int Relocation/Transfers"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'International Relocation/Transfers Apply';
        }
        field(26; "Qualifies for Overtime"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Direct Hire Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Average Monthly Salary (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Approved Establishment"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "No of Active Contracts"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "No. of Terminated Contracts"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Dimension Set ID"; Integer)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID",Directorate,Department);
            end;

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
        field(33; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Academic Hierarchy Code"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(35; "Position Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Employee,Resource,Intern,Management Trainee';
            OptionMembers = Employee,Resource,Intern,"Management Trainee";
        }
        field(36; "Cadre Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Normal Cadre,Common Cadre';
            OptionMembers = " ","Normal Cadre","Common Cadre";
        }
        field(37; "Maximum Monthly Salary (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(38; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Approved,Not Approved';
            OptionMembers = " ",Approved,"Not Approved";
        }
    }
    keys
    {
        key(Key1; "Position ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Position ID", "Job Title")
        {
        }
    }

    var
        NoOfPosts: Decimal;
        HREmp: Record Employee;
        SalaryScales: Record "Salary Scales";
        // BC29: Table 'Missing Table 69624' is missing
        // EmployeeWorkShift: Record "Missing Table 69624";
        DimMgt: Codeunit DimensionManagement;
        Qualification: Record Qualification;
        // BC29: Table 'Missing Table 69601' is missing
        // DesignationGroups: Record "Missing Table 69601";

    procedure ShowDimensions()
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        DimMgt.ShowDimensionSet("Dimension Set ID",STRSUBSTNO('%1 %2',TABLECAPTION,"Position ID"));
    end;
}
