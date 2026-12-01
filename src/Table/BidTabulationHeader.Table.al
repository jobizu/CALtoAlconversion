table 70181 "Bid Tabulation Header"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF Code<>'' THEN
                  BEGIN
                    IF "Document Type"="Document Type"::"Evaluation Report" THEN BEGIN
                    ProcurementSetup.TESTFIELD("Final Evaluation Report Nos");
                    NoMgt.TestManual(ProcurementSetup."Final Evaluation Report Nos");
                    END;
                     IF "Document Type"="Document Type"::"Professional Opinion" THEN BEGIN
                    ProcurementSetup.TESTFIELD("Proffesional Opinion Nos");
                    NoMgt.TestManual(ProcurementSetup."Proffesional Opinion Nos");
                    END;
                     IF "Document Type"="Document Type"::"Notice of Award" THEN BEGIN
                    ProcurementSetup.TESTFIELD("Notice of Award");
                    NoMgt.TestManual(ProcurementSetup."Notice of Award");
                    END;
                     "No. Series":=''
                END;
            end;
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Evaluation Report,Professional Opinion,Notice of Award';
            OptionMembers = "Evaluation Report","Professional Opinion","Notice of Award";
            Editable = false;
        }
        field(3; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Final Evaluation Report ID"; Code[30])
        {
            TableRelation = "Bid Tabulation Header".Code where("Document Type" = const("Evaluation Report"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Procurement.SuggestProffesionOpinion(Rec);
            end;
        }
        field(6; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Tender Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Raised By"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; Name; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Tender Committee Role"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Member,Chairperson,Secretary,Consultant';
            OptionMembers = Member,Chairperson,Secretary,Consultant;
            Editable = false;
        }
        field(11; "Designation/Title"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Annual Procurement Plan ID"; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(13; "Procurement Plan Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Financial Year Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Procurement Plan Line No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Procurement Plan Entry No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Available Procurement Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Available Procurement Budget (LCY)';
        }
        field(18; "Budget Narration"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(20; "Evaluation Completion Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(21; "Appointed Bid Opening Comm"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Appointed Bid Opening Committee';
            Editable = false;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Appointed Bid Opening Com","Appointed Bid Opening Comm");
                BidCommitte.SETRANGE(Type,BidCommitte.Type::"Bid Opening");
                BidCommitte.SETRANGE("Document No.",Code);
                IF BidCommitte.FINDSET THEN BEGIN
                  BidCommitte.DELETEALL;
                END;


                IFSTenderCommitte.RESET;
                IFSTenderCommitte.SETRANGE("Document No.","Appointed Bid Opening Comm");
                IF IFSTenderCommitte.FINDSET THEN BEGIN
                REPEAT

                BidCommitte.INIT;
                BidCommitte."Document No.":=Code;
                BidCommitte."Line No":=IFSTenderCommitte."Line No";
                BidCommitte."Appointed Bid Opening Com":="Appointed Bid Opening Comm";
                BidCommitte."Role Type":=IFSTenderCommitte.Role;
                BidCommitte.Type:=BidCommitte.Type::"Bid Opening";
                BidCommitte."Member No.":=IFSTenderCommitte."Member No.";
                BidCommitte."Member Name":=IFSTenderCommitte."Member Name";
                /*IF BidCommitte."Role Type"=BidCommitte."Role Type"::Chairperson THEN BEGIN
                "Evaluation Lead":=BidCommitte."Member No.";
                "Evaluation Lead Name":=BidCommitte."Member Name";
                END;*/
                BidCommitte.Designation:=IFSTenderCommitte.Designation;
                BidCommitte."ID/Passport No":=IFSTenderCommitte."ID/Passport No";
                BidCommitte."Tax Registration (PIN) No.":=IFSTenderCommitte."Tax Registration (PIN) No.";
                BidCommitte.Email:=IFSTenderCommitte."Member Email";
                BidCommitte."Telephone No.":=IFSTenderCommitte."Telephone No.";
                BidCommitte."Staff  No.":=IFSTenderCommitte."Staff  No.";
                BidCommitte."IFS Code":="IFS Code";
                BidCommitte.INSERT(TRUE);

                UNTIL IFSTenderCommitte.NEXT=0;
                END;
            end;
        }
        field(22; "Appointed Bid Evaluation Com"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Appointed Bid Evaluation Committee';
            Editable = false;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Appointed Bid Opening Com","Appointed Bid Evaluation Com");
                BidCommitte.SETRANGE(Type,BidCommitte.Type::Evaluation);
                BidCommitte.SETRANGE("Document No.",Code);
                IF BidCommitte.FINDSET THEN BEGIN
                  BidCommitte.DELETEALL;
                END;


                IFSTenderCommitte.RESET;
                IFSTenderCommitte.SETRANGE("Document No.","Appointed Bid Evaluation Com");
                IF IFSTenderCommitte.FINDSET THEN BEGIN
                REPEAT

                BidCommitte.INIT;
                BidCommitte."Document No.":=Code;
                BidCommitte."Line No":=IFSTenderCommitte."Line No";
                BidCommitte."Appointed Bid Opening Com":="Appointed Bid Evaluation Com";
                BidCommitte."Role Type":=IFSTenderCommitte.Role;
                BidCommitte.Type:=BidCommitte.Type::Evaluation;
                BidCommitte."Member No.":=IFSTenderCommitte."Member No.";
                BidCommitte."Member Name":=IFSTenderCommitte."Member Name";
                /*IF BidCommitte."Role Type"=BidCommitte."Role Type"::Chairperson THEN BEGIN
                "Evaluation Lead":=BidCommitte."Member No.";
                "Evaluation Lead Name":=BidCommitte."Member Name";
                END;*/
                BidCommitte.Designation:=IFSTenderCommitte.Designation;
                BidCommitte."ID/Passport No":=IFSTenderCommitte."ID/Passport No";
                BidCommitte."Tax Registration (PIN) No.":=IFSTenderCommitte."Tax Registration (PIN) No.";
                BidCommitte.Email:=IFSTenderCommitte."Member Email";
                BidCommitte."Telephone No.":=IFSTenderCommitte."Telephone No.";
                BidCommitte."Staff  No.":=IFSTenderCommitte."Staff  No.";
                BidCommitte."IFS Code":="IFS Code";
                BidCommitte.INSERT(TRUE);

                UNTIL IFSTenderCommitte.NEXT=0;
                END;
            end;
        }
        field(23; "Primary Region"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(24; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = false;
        }
        field(25; "Professional Opinion ID"; Code[20])
        {
            TableRelation = "Bid Tabulation Header".Code where("Document Type" = const("Professional Opinion"));
            DataClassification = ToBeClassified;
        }
        field(26; "Awarded Bid No"; Code[20])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Quote));
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(27; "Awarded Bidder No."; Code[20])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(28; "Awarded Bidder Name"; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(29; "Award Tender Sum Inc Taxes"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Award Tender Sum Inc Taxes (LCY)';
            Editable = false;
        }
        field(30; "Award Acceptance Deadline"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Award Acceptance Deadline Duration';
            Description = 'Award Acceptance Deadline Duration';
            Editable = false;
        }
        field(31; "Award Acceptance Response"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Award Acceptance Response Deadline';
            Description = 'Award Acceptance Response Deadline';
            Editable = false;
        }
        field(32; "Min. Contract Holding"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Min. Contract Holding/Standstill Duration';
            Description = 'Min. Contract Holding/Standstill Duration';
            Editable = false;
        }
        field(33; "Earliest Contract Issuance Dt"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Earliest Contract Issuance Date Date';
            Editable = false;
        }
        field(34; "Bidder NoA Response Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Accepted,Declined';
            OptionMembers = " ",Accepted,Declined;
            Description = 'Bidder NoA Response Type';
        }
        field(35; "Bidder NoA Response Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "No. of Post-Award Disputes"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(37; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Cancelled';
            OptionMembers = Active,Cancelled;
            Editable = false;
        }
        field(38; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(40; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(41; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(42; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Posted By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Posted Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Financial Evaluation ID"; Code[20])
        {
            TableRelation = "Bid Evaluation Register".Code where("Evaluation Type" = const("Financial Evaluation"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Procurement.SuggestFinalEvalReport(Rec);
            end;
        }
        field(46; "General Procurement Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(47; "No of submitted bids"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Invitation For Supply No" = field("IFS Code")));
            Editable = false;
        }
        field(48; "No of Opened Bids(Tech)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Opening Register Line" where("IFS Code" = field("IFS Code"), Code = field("Bid Opening Register(Tech)")));
            Editable = false;
        }
        field(49; "No of Opened Bids(Finance)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Opening Register Line" where("IFS Code" = field("IFS Code"), Code = field("Bid Opening Register(Finance)")));
            Editable = false;
        }
        field(50; "No of Responsive(Tech)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Invitation For Supply No" = field("IFS Code"), "Passed Tech Evaluation" = const(true)));
        }
        field(51; "No of non- Responsive(Tech)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Invitation For Supply No" = field("IFS Code"), "Passed Tech Evaluation" = const(false)));
            Editable = false;
        }
        field(52; "No of Responsive(Finance)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Invitation For Supply No" = field("IFS Code"), "Awarded Bid No" = field(Code)));
            Editable = false;
        }
        field(53; "No of non- Responsive(Finance)"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Invitation For Supply No" = field("IFS Code"), "Awarded Bid No" = filter(<> 'CODE')));
            Editable = false;
        }
        field(54; "Bid Opening Register(Tech)"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(55; "Bid Opening Register(Finance)"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(56; "Procurement Officer License No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(57; "Procurement Method"; Code[20])
        {
            TableRelation = "Solicitation Type";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        IFS: Record "Standard Purchase Code";
        IFSTenderCommitte: Record "IFS Tender Committee Member";
        BidCommitte: Record "Bid Evaluation Committee";
        Bids: Record "Purchase Header";
        Bidevaluationscore: Record "Bid Evaluation Score Entry";
        BidSCoreGuide: Record "Bid Score Requirement";
        LineNo: Integer;
        BidScore: Record "Bid Score Guide";
        BidEvaluationCriteria: Record "Bid Evaluation Criteria Group";
        EvaluationCriteria: Record "Bid Score Criteria Group";
        BidEvalScore: Record "Bid Evaluation Score Guide";
        BidEvaluationregister: Record "Bid Evaluation Register";
        BidOpening: Record "Bid Opening Register";
        Procurement: Codeunit "Procurement Processing";

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN
        ProcurementSetup.GET;
        IF "Document Type"="Document Type"::"Evaluation Report" THEN BEGIN
        ProcurementSetup.TESTFIELD("Final Evaluation Report Nos");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Final Evaluation Report Nos";
            if NoMgt.AreRelated(ProcurementSetup."Final Evaluation Report Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Final Evaluation Report Nos");
        END;
        IF "Document Type"="Document Type"::"Professional Opinion" THEN BEGIN
        ProcurementSetup.TESTFIELD("Proffesional Opinion Nos");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Proffesional Opinion Nos";
            if NoMgt.AreRelated(ProcurementSetup."Proffesional Opinion Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Proffesional Opinion Nos");
        END;
        IF "Document Type"="Document Type"::"Notice of Award" THEN BEGIN
        ProcurementSetup.TESTFIELD("Notice of Award");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Notice of Award";
            if NoMgt.AreRelated(ProcurementSetup."Notice of Award", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Notice of Award");
        END;
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}
