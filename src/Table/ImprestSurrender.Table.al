table 57017 "Imprest Surrender"
{
    LookupPageId = "All Imprest Memos";
    DrillDownPageId = "All Imprest Memos";

    fields
    {
        field(1; "No."; Code[20])
        {
            NotBlank = false;
            Editable = false;

            trigger OnValidate()
            begin

                IF "No."<>xRec."No." THEN
                    NoSeriesMgt.TestManual(CashMgt."Imprest Memo Nos");
            end;
        }
        field(2; Date; Date)
        {
        }
        field(3; Project; Code[20])
        {
            TableRelation = Job where(Status = filter(<> Completed), "Project Budget" = filter(<> 0));

            trigger OnValidate()
            begin
                IF JobRec.GET(Project) THEN BEGIN
                 JobRec.CALCFIELDS("Project Budget","Actual Project Costs",
                 "PO Commitments","PRN Commitments","Store Requisition Commitments","Imprest Application Commitment");
                 "Project Description":=JobRec.Description;
                 "Project Budget":=JobRec."Project Budget";
                 "Actual Project Costs":=JobRec."Actual Project Costs";
                 "PO Commitments":=JobRec."PO Commitments";
                 "PRN Commitments":=JobRec."PRN Commitments";
                 "Store Requisition Commitments":=JobRec."Store Requisition Commitments";
                 "Imprest Application Commitment":=JobRec."Imprest Application Commitment";
                  "Total Budget Commitments":="PO Commitments"+"PRN Commitments"+"Store Requisition Commitments"+"Imprest Application Commitment";
                 "Available Funds":="Project Budget"-"Actual Project Costs"-"Total Budget Commitments";
                 "Global Dimension 2 Code":=Project;
                 VALIDATE("Global Dimension 2 Code");
                END;
            end;
        }
        field(4; "Project Description"; Text[250])
        {
        }
        field(5; Objective; Blob)
        {
            Subtype = UserDefined;
        }
        field(6; "Terms of Reference"; Blob)
        {
            Subtype = Memo;
        }
        field(7; Requestor; Code[20])
        {
            TableRelation = Resource where(Type = const(Person));
            Editable = false;

            trigger OnValidate()
            begin
                IF ResourceRec.GET(Requestor) THEN;
                "Requestor Name":=ResourceRec.Name;
            end;
        }
        field(8; "Requestor Name"; Text[50])
        {
            Editable = false;
        }
        field(9; "Total Subsistence Allowance"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Entitlement" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(10; "Total Casuals Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum(Casuals.Amount where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(11; "Total Other Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Other Costs"."Line Amount" where("Imprest Memo No." = field("No."), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(12; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
            Editable = true;
        }
        field(13; Posted; Boolean)
        {
            Editable = false;
        }
        field(14; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(15; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            CaptionClass = '1,1,2';
        }
        field(16; "Datetime Posted"; DateTime)
        {
        }
        field(17; "Posted By"; Code[50])
        {
            FieldClass = Normal;
            Editable = false;
        }
        field(18; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(19; Currency; Code[20])
        {
            TableRelation = Currency.Code;
            Editable = true;
        }
        field(20; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(21; "Work Type Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Currency.Code;
        }
        field(22; "Project Task"; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting));

            trigger OnValidate()
            begin
                IF TaskRec.GET(Project,"Project Task") THEN;
                 "Project Task Description":=TaskRec.Description;
            end;
        }
        field(23; "Project Task Description"; Text[250])
        {
        }
        field(24; "Project Maintenance Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Expected Maintenance Cost" where("Imprest Memo No." = field("No.")));
            Editable = false;
        }
        field(25; "Project Lead Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Entitlement" where("Imprest Memo No." = field("No."), Type = const(Machine)));
            Editable = false;
        }
        field(26; "Project Budget"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Total Project Budget';
            Editable = false;
        }
        field(27; "Total Fuel Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Expected Maintenance Cost" where("Imprest Memo No." = field("No."), "Expense Type" = const(Fuel), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(28; "Total Maintenance Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Expected Maintenance Cost" where("Imprest Memo No." = field("No."), "Expense Type" = const(Maintenance), "Work Type" = field("Work Type Filter")));
            Editable = false;
        }
        field(29; "Actual Project Costs"; Decimal)
        {
            Editable = false;
        }
        field(94; "Shortcut Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(3,"Shortcut Dimension 3 Code");
            end;
        }
        field(100; "Shortcut Dimension 4 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
            CaptionClass = '1,2,4';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(4,"Shortcut Dimension 4 Code");
            end;
        }
        field(101; "Shortcut Dimension 5 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5));
        }
        field(50014; "Department Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 1 Code")));
            Editable = false;
        }
        field(50015; "Project Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 2 Code")));
            Editable = false;
        }
        field(50016; "Unit  Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 3 Code")));
            Editable = false;
        }
        field(50017; "Division Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 4 Code")));
            Editable = false;
        }
        field(50018; "Destination Name"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Shortcut Dimension 5 Code")));
        }
        field(57001; "PO Commitments"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Purchase Order Commitments';
            Editable = false;
        }
        field(57002; "PRN Commitments"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Purchase Requisition(PRN) Commitments';
            Editable = false;
        }
        field(57003; "Store Requisition Commitments"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Store Requisition(S11) Commitments';
            Editable = false;
        }
        field(57004; "Imprest Application Commitment"; Decimal)
        {
            FieldClass = Normal;
            Caption = 'Imprest Applications Commitments';
            Editable = false;
        }
        field(57005; "Total Budget Commitments"; Decimal)
        {
            Editable = false;
        }
        field(57006; "Available Funds"; Decimal)
        {
            Editable = false;
        }
        field(57007; "User ID"; Code[50])
        {
            TableRelation = "User Setup"."User ID";
            Caption = 'User ID';
            NotBlank = true;

            trigger OnValidate()
            var
                UserMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.ValidateUserID("User ID");
            end;

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.LookupUserID("User ID");
            end;
        }
        field(57008; "Document Type"; Option)
        {
            OptionMembers = "Imprest Memo";
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Project, "Project Description", Date, Requestor, "Requestor Name")
        {
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        NoSeriesMgt: Codeunit "No. Series";
        CashMgt: Record "Cash Management Setup";
        Text000: Label 'Cash management setup does''nt exist';
        Text001: Label 'Create an Imprest A/C for Employee No. %1 under the Employee Card \Please contact system Administrator';
        Text002: Label 'Cheque No. already exists';
        JobRec: Record Job;
        ResourceRec: Record Resource;
        TaskRec: Record "Job Task";
        UserSetup: Record "User Setup";
        ImprestMemo: Record "Imprest Memo";
        Text003: Label 'Another Project Imprest Memo No %1 you created is still Open, Please check or reuse it!';
        DIM: Record "Dimension Value";

    local procedure InsertTOR()
    var
        Instr: InStream;
        TOR: BigText;
        Outstr: OutStream;
        TermsText: Text;
    begin
        TOR.ADDTEXT(TermsText);
        "Terms of Reference".CREATEOUTSTREAM(Outstr);
        TOR.WRITE(Outstr);
        INSERT;
    end;

    trigger OnInsert()
    begin

        CashMgt.GET();
          CashMgt.TESTFIELD("Imprest Memo Nos");
          IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CashMgt."Imprest Memo Nos";
              if NoSeriesMgt.AreRelated(CashMgt."Imprest Memo Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CashMgt."Imprest Memo Nos");
          /*
             //Assign Customer Account
            IF UserSetup.GET(USERID) THEN BEGIN
               UserSetup.TESTFIELD(Picture);

             IF Customer.GET(UserSetup.Picture) THEN BEGIN
                "Account No.":=Customer."No.";
                "Account Name":=Customer.Name;
                Payee:=Customer.Name;
                END
                ELSE
                ERROR(Text001,UserSetup.Picture);
               END;
        */
        //Ushindi
        //Confirm if any open Memo exists and force reuse
        ImprestMemo.RESET;
        ImprestMemo.SETRANGE(ImprestMemo.Status,ImprestMemo.Status::Open);
        ImprestMemo.SETRANGE(ImprestMemo."User ID",USERID);
        ImprestMemo.SETFILTER("No.",'<>%1',"No.");
        IF ImprestMemo.FIND('-') THEN ERROR(Text003,ImprestMemo."No.");
        //
        //Insert User ID and Resource No/Mapping
        UserSetup.RESET;
        IF NOT UserSetup.GET(USERID) THEN
        ERROR('%1 is not defined under the User Setup, Please check!',USERID);
        IF UserSetup.GET(USERID)  THEN BEGIN
        UserSetup.TESTFIELD(UserSetup."Resource No");
        UserSetup.TESTFIELD(UserSetup."User Employee No.");
        UserSetup.TESTFIELD(UserSetup."Imprest Account");
        UserSetup.TESTFIELD(UserSetup."Employee Name");
        "User ID":=USERID;
        Requestor:=UserSetup."Resource No";
        "Requestor Name":=UserSetup."Employee Name";
        END;
        //Insert Today Date as default
        Date:=TODAY;
          //Ushindi
    end;
}
