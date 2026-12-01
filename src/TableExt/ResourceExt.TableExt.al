tableextension 50024 "Resource Ext" extends Resource
{
    fields
    {
        field(50020; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Shorstcut Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(50021; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                ///ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(50022; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(5,"Shortcut Dimension 5 Code");
            end;
        }
        field(50023; "Researcher?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(65002; "No. of Awarded GFO"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Principal Investigator" = field("No."), "Application Status" = const(Won), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(65003; "No. of Lost Grant GFO"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Principal Investigator" = field("No."), "Application Status" = const(Lost), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(65004; "No. of Ongoing RProjects"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Person Responsible" = field("No."), Status = filter(Open | Planning | Quote), "Document Type" = const(Project), "Starting Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(65005; "No. of Completed RProjects"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Person Responsible" = field("No."), Status = filter(Completed), "Document Type" = const(Project), "Ending Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(65006; "No. of Research Outputs"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Research Output Register" where("Principle Investigator" = field("No."), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(65007; "Total Amount Awarded(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Grant Funding Application"."Awarded Grant Amount (LCY)" where("Principal Investigator" = field("No.")));
            Description = 'For Statistics';
        }
        field(65008; Admin; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(65009; "Employee No"; Code[30])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
        }
        field(65010; "Employee Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65011; "Resource Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Normal,Researcher,Administrator';
            OptionMembers = Normal,Researcher,Administrator;
        }
        field(65012; "External Consultant"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(65013; "Researcher's Major"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65014; "Researcher Biography"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(65015; "Job Group"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Salary Scale" where("Resource No." = field("No.")));
        }
    }
}
