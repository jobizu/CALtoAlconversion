tableextension 50025 "Job Ext" extends Job
{
    fields
    {
        field(50000; "Project Budget"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Job No." = field("No."), "Line Type" = const(Budget)));
            Caption = 'Total Project Budget';
            Description = '//Daudi changed from schedule to budget as per the new 2017';
            Editable = false;
        }
        field(50001; "Actual Project Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("Job No." = field("No."), "Entry Type" = const(Usage)));
            Editable = false;
        }
        field(50002; "Budget Commitments"; Decimal)
        {
            Caption = 'Total Budget Commitments';
        }
        field(50003; "Available Funds"; Decimal)
        {
        }
        field(50006; "Last Invoice Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = max("Job Ledger Entry"."Posting Date" where("Job No." = field("No."), "Entry Type" = const(Sale)));
        }
        field(50007; "Prior Period Turnover"; Decimal)
        {
        }
        field(50008; "Prior Period Costs"; Decimal)
        {
        }
        field(50009; "Current Period Turnover"; Decimal)
        {
        }
        field(50010; "Current Period Costs"; Decimal)
        {
        }
        field(50011; "Later Period Turnover"; Decimal)
        {
        }
        field(50012; "Later Period Costs"; Decimal)
        {
        }
        field(50020; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            Caption = 'Shorstcut Dimension 3 Code';
            CaptionClass = '1,1,3';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(50021; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,1,4';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(50022; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,1,5';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(5,"Shortcut Dimension 5 Code");
            end;
        }
        field(50050; "Last Invoice Entry Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = max("Job Ledger Entry"."Posting Date" where("Job No." = field("No."), "Entry Type" = const(Sale)));
            Editable = false;
        }
        field(50051; "Last Usage Entry Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = max("Job Ledger Entry"."Posting Date" where("Job No." = field("No."), "Entry Type" = const(Usage)));
            Editable = false;
        }
        field(57000; "No. Of Project Imprest Memos"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Imprest Memo" where(Project = field("No.")));
            Editable = false;
        }
        field(57001; "PO Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document Type" = filter("Order"), Status = filter(Released), "Job No." = field("No.")));
            Caption = 'Purchase Order Commitments';
            Editable = false;
        }
        field(57002; "PRN Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document Type" = filter("Purchase Requisition"), Status = filter(Released), "Job No." = field("No."), Ordered = filter(false)));
            Caption = 'Purchase Requisition(PRN) Commitments';
            Editable = false;
        }
        field(57003; "Store Requisition Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line"."Line Amount" where("Document Type" = filter("Store Requisition"), Status = filter(Released), "Job No." = field("No."), "Quantity To  Issue" = filter(> 0)));
            Caption = 'Store Requisition(S11) Commitments';
            Editable = false;
        }
        field(57004; "Imprest Application Commitment"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Imprest Lines".Amount where(Project = field("No."), Status = filter(Released), "Payment Type" = filter(<> "Imprest Surrender")));
            Caption = 'Imprest Applications Commitments';
            Editable = false;
        }
        field(57005; "Opportunity Reference"; Code[50])
        {
            TableRelation = "Funding Oportunity".No;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF FundOp.GET("Opportunity Reference") THEN BEGIN
                  "Fund Opportunity Name":=FundOp.Name;
                  "Grant Amount":=FundOp.Amount;
                END;
            end;
        }
        field(57006; "Grant Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(57007; "Fund Opportunity Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(57008; "Research Center"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Research Center?" = const(true));
            DataClassification = ToBeClassified;
        }
        field(57009; "Research Program"; Code[30])
        {
            TableRelation = "Research Program";
            DataClassification = ToBeClassified;
        }
        field(57010; "Research Project Area"; Code[30])
        {
            TableRelation = "Research Project Area" where("Research Program ID" = field("Research Program"));
            DataClassification = ToBeClassified;
        }
        field(57011; "Grant Type"; Code[30])
        {
            TableRelation = "Grant Types";
            DataClassification = ToBeClassified;
        }
        field(57012; "Researcher Code"; Code[30])
        {
            TableRelation = Resource where("Researcher?" = filter(true));
            DataClassification = ToBeClassified;
        }
        field(65000; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Job,Project,Budget';
            OptionMembers = Job,Project,Budget;
            Description = 'Start of Grants Module';
        }
        field(65001; "Grant Applications ID"; Code[50])
        {
            TableRelation = "Grant Funding Application" where("Application Status" = const(Won));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                GFA.RESET;
                GFA.SETRANGE("Application No","Grant Applications ID");
                IF GFA.FIND('-') THEN BEGIN
                   GFA.CALCFIELDS("Principal Investigator");
                   "Bill-to Customer No.":=GFA."Grantor No.";
                   "Bill-to Name":=GFA."Grantor Name";
                   "Research Center":=GFA."Research Center";
                   "Person Responsible":=GFA."Principal Investigator";
                   "Currency Code":=GFA."Currency Code";
                  // "Project Manager":=
                  END;
            end;
        }
        field(65002; "Grantor Admin Contact ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(65003; "Grantor Admin Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65004; "Grantor Financial Contact ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(65005; "Grantor Financial Contact Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65006; "Grantor Authorized Official ID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65007; "Grantor Authorized Official"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65008; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(65009; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65010; "Creation Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(65011; "Notice of Award No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65012; "External Grant Reference No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65013; "CFDA No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65014; "Award Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(65015; "Assistance Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Grant,Cooperative Agreement';
            OptionMembers = Grant,"Cooperative Agreement";
        }
        field(65016; "Budget Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(65017; "Budget End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(65018; "Project Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(65019; "Project End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(65020; "Primary Funding Sponsor ID"; Code[50])
        {
            TableRelation = Customer where("Funding Class" = const(Grant));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Cust.RESET;
                Cust.SETRANGE("No.","Primary Funding Sponsor ID");
                IF Cust.FIND('-') THEN BEGIN
                   "Primary Sponsor Name":=Cust.Name;
                  END;
            end;
        }
        field(65021; "Primary Sponsor Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65022; "Project Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Time and Material,Fixed-Price';
            OptionMembers = "Time and Material","Fixed-Price";
        }
        field(65024; "Total Billed Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(65025; "Grantee Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65026; "Grantee Address"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(65027; "Grantee Address 2"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(65028; "Grantee Post Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(65029; "Grantee City"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(65030; "Grantee Country/Region"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(65031; "Grantee Project Director Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65032; "Grantee Financial Contact ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(65033; "Grantee Financial Contact Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65034; "Grantee Authorized Official ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(65035; "Grantee Authorized Official"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(65036; "Grantee Project Director ID"; Code[30])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(65037; "Award Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Prime Recipient,Sub-Recipient';
            OptionMembers = "Prime Recipient","Sub-Recipient";
        }
        field(65038; "Project Funding Contract No"; Code[10])
        {
            TableRelation = "Project Contract Header"."Project Contract No";
            DataClassification = ToBeClassified;
        }
        field(65039; "Country Entry Code"; Code[10])
        {
            TableRelation = "Contract Funding Lines"."Year Code" where("Project Contract No." = field("Project Funding Contract No"));
            DataClassification = ToBeClassified;
        }
        field(65040; "Grantee Admin Contact ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(65041; "Grantee Admin Contact Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(65042; "Total Approved Direct Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Direct Unit Cost (LCY)" where("Job No." = field("No.")));
            Editable = false;
        }
        field(65043; "Total Approved Indirect Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Direct Unit Cost (LCY)" where("Job No." = field("No.")));
            Editable = false;
        }
        field(65044; "Indirect Cost (%)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(65045; "Total Approved Budget"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Job No." = field("No.")));
            Editable = false;
        }
        field(65046; "Total Actual Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Ledger Entry"."Total Cost (LCY)" where("Job No." = field("No."), "Entry Type" = const(Usage)));
            Editable = false;
        }
        field(65047; "Total Billable Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Line Amount (LCY)" where("Job No." = field("No.")));
            Editable = false;
        }
        field(65048; "Total Invoiced Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Ledger Entry"."Line Discount Amount" where("Job No." = field("No."), "Entry Type" = const(Sale)));
            Editable = false;
        }
        field(65049; "Completed (%)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(65050; "Invoiced (%)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(65051; "Project No"; Code[50])
        {
            TableRelation = Job."No." where("Document Type" = const(Project));
            DataClassification = ToBeClassified;
        }
        field(65052; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Original,Revised,Suplementary';
            OptionMembers = Original,Revised,Suplementary;
        }
        field(65053; "Principle Investigator Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(70018; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70019; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"));
            DataClassification = ToBeClassified;
        }
        field(70020; exchequer; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(70021; Commitments; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Commitment Entries1".Amount where(Job = field("No."), Type = const(Committed)));
        }
        field(70026; "Test CC"; Time)
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        Cust: Record Customer;
        FundOp: Record "Funding Oportunity";
        GFA: Record "Grant Funding Application";
}
