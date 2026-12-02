table 70178 "Bid Evaluation Register"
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

                    ProcurementSetup.TESTFIELD("Bid Opening Nos");
                    NoMgt.TestManual(ProcurementSetup."Bid Opening Nos");
                     "No. Series":=''
                END;
            end;
        }
        field(2; "Evaluation Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Preliminary Evaluation,Technical Evaluation,Financial Evaluation,Due Dilligence';
            OptionMembers = "Preliminary Evaluation","Technical Evaluation","Financial Evaluation","Due Dilligence";
            Editable = false;
        }
        field(3; "Evaluator Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Evaluation Committee,Individual Evaluator';
            OptionMembers = "Evaluation Committee","Individual Evaluator";
            Editable = false;
        }
        field(4; "Evaluation Lead"; Code[20])
        {
            TableRelation = Resource."No.";
            DataClassification = ToBeClassified;
        }
        field(5; "Evaluation Lead Name"; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Bid No."; Code[30])
        {
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Quote), "Invitation For Supply No" = field("IFS Code"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Bids.RESET;
                Bids.SETRANGE("No.","Bid No.");
                IF Bids.FINDSET THEN BEGIN
                  IF "Evaluation Type"="Evaluation Type"::"Preliminary Evaluation" THEN
                  Description:='Preliminary Evaluation: '+"Bid No."
                  ELSE IF "Evaluation Type"="Evaluation Type"::"Technical Evaluation" THEN
                  Description:='Technical Evaluation: '+"Bid No."
                  ELSE
                  Description:='Financial Evaluation: '+"Bid No.";
                  "Vendor No.":=Bids."Buy-from Vendor No.";
                  "Bidder Name":=Bids."Buy-from Vendor Name";
                  END;
                VALIDATE("Bid Scoring Document No.");
            end;
        }
        field(7; "Vendor No."; Code[30])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(8; "Bidder Name"; Text[80])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; Description; Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(10; "Evaluation Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Evaluation Venue"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "IFS Code"; Code[30])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IFS.RESET;
                IFS.SETRANGE(Code,"IFS Code");
                IF IFS.FINDSET THEN BEGIN
                  VALIDATE("Appointed Bid Evaluation Commi",IFS."Bid Evaluation Committe");
                  "Primary Region":=IFS."Requesting Region";
                 "Bid Envelop Type":=IFS."Bid Envelop Type";
                 VALIDATE("Bid Scoring Document No.",IFS."Bid Scoring Template");
                 //VALIDATE("Bid Scoring Document No.");
                 "Bid Opening Register No.":=IFS."Bid Opening Register";
                 //Description:='Preliminary Evaluation: '+"Bid No.";
                 "Bid Opening Date":=IFS."Bid Opening Date";
                 "Appointed Bid Evaluation Commi":=IFS."Bid Evaluation Committe";
                 "Evaluation Venue":=IFS."Bid Opening Venue";
                 "Tender Evaluation Deadline":=CALCDATE(ProcurementSetup."Default Tender Evaluation Peri","Bid Opening Date");
                 "Document Status":="Document Status"::Active;
                 "Evaluation Date":=TODAY;
                 "Purchaser Code":=IFS."Purchaser Code";
                 IF "Evaluation Type"="Evaluation Type"::"Financial Evaluation" THEN
                 Description:='Financial Evaluation: '+"IFS Code";
                 "Finance Opening Register No.":=IFS."Finance Opening Register";
                 "Finance Opening Date":=IFS."Finance Bid Opening Date";
                END;
            end;
        }
        field(13; "Bid Scoring Document No."; Code[30])
        {
            TableRelation = "Bid Scoring Template".Code;
            DataClassification = ToBeClassified;
            Description = '30';
            Editable = false;

            trigger OnValidate()
            begin
                Bidevaluationscore.RESET;
                IF Bidevaluationscore.FINDLAST THEN
                LineNo:=Bidevaluationscore."Line No";

                Bidevaluationscore.RESET;
                Bidevaluationscore.SETRANGE("Bid Scoring Document No.","Bid Scoring Document No.");
                Bidevaluationscore.SETRANGE(Code,Code);
                IF Bidevaluationscore.FINDSET THEN BEGIN
                  Bidevaluationscore.DELETEALL;

                  END;

                BidEvaluationCriteria.RESET;
                BidEvaluationCriteria.SETRANGE("Template ID","Bid Scoring Document No.");
                BidEvaluationCriteria.SETRANGE("Document No",Code);
                IF BidEvaluationCriteria.FINDSET THEN BEGIN
                  BidEvaluationCriteria.DELETEALL;
                  END;

                BidEvalScore.RESET;
                BidEvalScore.SETRANGE("Template ID","Bid Scoring Document No.");
                BidEvalScore.SETRANGE("Document No",Code);
                IF BidEvalScore.FINDSET THEN BEGIN
                  BidEvalScore.DELETEALL;
                  END;

                BidSCoreGuide.RESET;
                BidSCoreGuide.SETRANGE("Template ID","Bid Scoring Document No.");
                BidSCoreGuide.SETRANGE("Evaluation Type","Evaluation Type");
                IF BidSCoreGuide.FINDSET THEN BEGIN
                  REPEAT
                  Bidevaluationscore.INIT;
                  Bidevaluationscore.Code:=Code;
                  Bidevaluationscore."Line No":=LineNo+1;;
                  Bidevaluationscore."Bid No.":="Bid No.";
                  Bidevaluationscore."Vendor No.":="Vendor No.";
                  Bidevaluationscore."Criteria Group":=BidSCoreGuide."Criteria Group ID";
                  Bidevaluationscore."Requirement ID":=BidSCoreGuide."Requirement ID";
                  Bidevaluationscore."Evaluation Requirement":=BidSCoreGuide."Evaluation Requirement";
                  Bidevaluationscore."Rating Type":=BidSCoreGuide."Rating Type";
                  Bidevaluationscore."Target Qty":=BidSCoreGuide."Target Qty";
                  Bidevaluationscore."Target Value/KPI":=BidSCoreGuide."Target Value";
                  Bidevaluationscore."Unit of Measure":=BidSCoreGuide."Unit of Measure";
                  //Bidevaluationscore."Response Value":=Bid
                  //Bidevaluationscore."Bid Response Actual Qty":=BidSCoreGuide.
                  //Bidevaluationscore."Score %":=
                  Bidevaluationscore."Assigned Weight %":=BidSCoreGuide."Assigned Weight %";
                  //Bidevaluationscore."Weighted Line Score":=BidSCoreGuide.
                  Bidevaluationscore."Equipment Type":=BidSCoreGuide."Equipment Type";
                  Bidevaluationscore."Desired Perfomance Direction":=BidSCoreGuide."Desired Perfomance Direction";
                  Bidevaluationscore."Bid Scoring Document No.":="Bid Scoring Document No.";
                  Bidevaluationscore.INSERT(TRUE);
                  LineNo+=1;
                UNTIL BidSCoreGuide.NEXT=0;
                END;

                //add bid evaluation criteria
                EvaluationCriteria.RESET;
                EvaluationCriteria.SETRANGE("Template ID","Bid Scoring Document No.");
                EvaluationCriteria.SETRANGE("Evaluation Type","Evaluation Type");
                IF EvaluationCriteria.FINDSET THEN BEGIN
                  REPEAT
                    BidEvaluationCriteria.INIT;
                    BidEvaluationCriteria."Template ID":=EvaluationCriteria."Template ID";
                    BidEvaluationCriteria."Criteria Group ID":=EvaluationCriteria."Criteria Group ID";
                    BidEvaluationCriteria."Document No":=Code;
                    BidEvaluationCriteria."Evaluation Type":=EvaluationCriteria."Evaluation Type";
                    BidEvaluationCriteria.Description:=EvaluationCriteria.Description;
                    BidEvaluationCriteria."Total Weight %":=EvaluationCriteria."Total Weight %";
                    BidEvaluationCriteria.INSERT(TRUE);
                    UNTIL EvaluationCriteria.NEXT=0;
                  END;

                //add Bid Evaluation Score Guide
                  BidScore.RESET;
                  BidScore.SETRANGE("Template ID","Bid Scoring Document No.");
                  BidScore.SETRANGE("Evaluation Type","Evaluation Type");
                  IF BidScore.FINDSET THEN BEGIN
                    REPEAT
                    BidEvalScore.INIT;
                    BidEvalScore."Template ID":=BidScore."Template ID";
                    BidEvalScore."Criteria Group ID":=BidScore."Criteria Group ID";
                    BidEvalScore."Requirement ID":=BidScore."Requirement ID";
                    BidEvalScore."Entry No":=BidScore."Entry No";
                    BidEvalScore."Response Value":=BidScore."Response Value";
                    BidEvalScore."Document No":=Code;
                    BidEvalScore."Target Qty":=BidScore."Target Qty";
                    BidEvalScore."Rating Type":=BidScore."Rating Type";
                    BidEvalScore."Evaluation Type":=BidScore."Evaluation Type";
                    BidEvalScore."Desired Perfomance Direction":=BidScore."Desired Perfomance Direction";
                    BidEvalScore."Min Bid Value":=BidScore."Min Bid Value";
                    BidEvalScore."Max Bid Value":=BidScore."Max Bid Value";
                    BidEvalScore."Min Date Value":=BidScore."Min Date Value";
                    BidEvalScore."Max Date Value":=BidScore."Max Date Value";
                    BidEvalScore."Score %":=BidScore."Score %";
                    BidEvalScore.INSERT(TRUE);
                    UNTIL BidScore.NEXT=0;
                    END;
            end;
        }
        field(14; "Bid Scoring Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Bid Score Template,Bid Score Voucher';
            OptionMembers = "Bid Score Template","Bid Score Voucher";
        }
        field(15; "Bid Opening Register No."; Code[30])
        {
            TableRelation = "Bid Opening Register".Code;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(17; "Tender Evaluation Deadline"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(18; "Appointed Bid Evaluation Commi"; Code[30])
        {
            TableRelation = "IFS Tender Committee"."Document No.";
            DataClassification = ToBeClassified;
            Description = 'Appointed Bid Evaluation Committee';

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Appointed Bid Opening Com","Appointed Bid Evaluation Commi");
                BidCommitte.SETRANGE("Document No.",Code);
                IF BidCommitte.FINDSET THEN BEGIN
                  BidCommitte.DELETEALL;
                END;

                UserSetup.GET(USERID);
                IFSTenderCommitte.RESET;
                IFSTenderCommitte.SETRANGE("Document No.","Appointed Bid Evaluation Commi");
                IF IFSTenderCommitte.FINDSET THEN BEGIN
                REPEAT

                BidCommitte.INIT;
                BidCommitte."Document No.":=Code;
                BidCommitte."Line No":=IFSTenderCommitte."Line No";
                BidCommitte."Appointed Bid Opening Com":="Appointed Bid Evaluation Commi";
                BidCommitte."Role Type":=IFSTenderCommitte.Role;

                BidCommitte."Member No.":=IFSTenderCommitte."Member No.";
                BidCommitte."Member Name":=IFSTenderCommitte."Member Name";
                IF  "Evaluator Category"="Evaluator Category"::"Evaluation Committee" THEN BEGIN
                IF BidCommitte."Role Type"=BidCommitte."Role Type"::Chairperson THEN BEGIN
                "Evaluation Lead":=BidCommitte."Member No.";
                "Evaluation Lead Name":=BidCommitte."Member Name";
                END;
                END ELSE BEGIN
                "Evaluation Lead":=UserSetup."User Employee No.";
                "Evaluation Lead Name":=UserSetup."Employee Name";
                END;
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
        field(19; "Primary Region"; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(20; "Bid Envelop Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = '1-Envelop,2-Envelop';
            OptionMembers = "1-Envelop","2-Envelop";
            Editable = false;
        }
        field(21; "Final Opening Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Purchaser Code"; Code[20])
        {
            TableRelation = "Salesperson/Purchaser";
            DataClassification = ToBeClassified;
        }
        field(23; "Preliminary Evaluation Score"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Responsive,Non-Responsive';
            OptionMembers = " ",Responsive,"Non-Responsive";
        }
        field(24; "Weighted Technical Eval Score"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Weighted Technical Evaluation  Score';
        }
        field(25; "Technical Evaluation  Decision"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
        field(26; "Weighted Financial Eval Score"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Weighted Financial Evaluation  Score';
        }
        field(27; "Award Decision"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Award,Unsuccesful';
            OptionMembers = " ",Award,Unsuccesful;
        }
        field(28; "Tender Evaluation Comm Remarks"; Text[80])
        {
            DataClassification = ToBeClassified;
            Description = 'Tender Evaluation Committee Remarks';
        }
        field(29; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Cancelled';
            OptionMembers = Active,Cancelled;
        }
        field(30; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(32; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(33; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(34; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Posted By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Posted Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Preliminary Evaluation No"; Code[20])
        {
            TableRelation = "Bid Evaluation Register".Code where("Evaluation Type" = const("Preliminary Evaluation"), "Preliminary Evaluation Score" = const(Responsive));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidEvaluationregister.RESET;
                BidEvaluationregister.SETRANGE(Code,"Preliminary Evaluation No");
                IF BidEvaluationregister.FINDSET THEN BEGIN
                  VALIDATE("IFS Code",BidEvaluationregister."IFS Code");
                  VALIDATE("Bid No.",BidEvaluationregister."Bid No.");
                  END;
            end;
        }
        field(38; "No of Passed Requirements"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Evaluation Score Entry" where(Code = field(Code), "Evaluation Results" = const(Pass)));
            Editable = false;
        }
        field(39; "No of Failed Requirements"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Evaluation Score Entry" where(Code = field(Code), "Evaluation Results" = const(Fail)));
            Editable = false;
        }
        field(40; "Finance Opening Register No."; Code[30])
        {
            TableRelation = "Bid Opening Register".Code;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(41; "Finance Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(42; "Tech Evaluation Ranking"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Due Dilgence Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Due Diligence Rating"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'Due Diligence Assessment Rating';
        }
        field(45; "Due Diligence Report ID"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pass,Fail';
            OptionMembers = " ",Pass,Fail;
        }
        field(46; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = false;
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
        UserSetup: Record "User Setup";
        Emp: Record Employee;

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("Bid Opening Nos");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Bid Opening Nos";
            if NoMgt.AreRelated(ProcurementSetup."Bid Opening Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Bid Opening Nos");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Evaluation Date":=TODAY;
        "Created Time":=TIME;
        IF "Evaluator Category"="Evaluator Category"::"Individual Evaluator" THEN BEGIN
          Emp.RESET;
          Emp.SETRANGE("User ID",USERID);
          IF Emp.FINDSET THEN BEGIN
          BidCommitte.RESET;
          BidCommitte.SETRANGE("Member No.",Emp."No.");
          BidCommitte.SETRANGE("Role Type",BidCommitte."Role Type"::Secretary);
          IF BidCommitte.FINDSET THEN BEGIN
            ERROR('Below Role Type %1 is not allowed to do review ',BidCommitte."Role Type"::Secretary);
            END;
            END;
          END;
    end;
}
