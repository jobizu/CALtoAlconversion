table 70098 "Procurement Plan"
{

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(2; Description; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Corporate Strategic Plan ID"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Financial Budget ID"; Code[10])
        {
            TableRelation = "G/L Budget Name";
            DataClassification = ToBeClassified;
        }
        field(5; "Financial Year Code"; Code[20])
        {
            TableRelation = "Financial Year Code";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                YearCodes.RESET;
                YearCodes.SETRANGE(Code,"Financial Year Code");
                IF YearCodes.FINDSET THEN
                  BEGIN
                    "Start Date":=YearCodes."Starting Date";
                    "End Date":=YearCodes."Ending Date";
                  END;
            end;
        }
        field(6; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Created By"; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Date Created"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Time Created"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Plan Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Functional,Consolidated';
            OptionMembers = Functional,Consolidated;
        }
        field(12; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
        }
        field(13; "No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'No. Series';
            Editable = false;
        }
        field(14; "Echequer Job ID"; Code[20])
        {
            TableRelation = Job."No.";
            DataClassification = ToBeClassified;
        }
        field(15; "Total Budget (Goods)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Total Actual Costs" where("Procurement Type" = const('GOODS'), "Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(16; "Total Budget (Works)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Line Budget Cost" where("Procurement Type" = const('WORKS'), "Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(17; "Total Budget (Services)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Line Budget Cost" where("Procurement Type" = const('SERVICES'), "Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(18; "Total Budgeted Spend"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Line Budget Cost" where("Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(19; "Total Actual (Works)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Total Actual Costs" where("Procurement Type" = const('WORKS'), "Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(20; "Total Actual (Services)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Total Actual Costs" where("Procurement Type" = const('SERVICES'), "Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(21; "Total Actual Spend"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Total Actual Costs" where("Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(22; "Spend %"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = average("Procurement Plan Entry"."Total Actual Costs" where("Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(23; "Department Filter"; Code[10])
        {
            FieldClass = FlowFilter;
        }
        field(24; "Budget Plan Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Total Actual (Goods)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Total Actual Costs" where("Procurement Type" = const('GOODS'), "Procurement Plan ID" = field(Code)));
            Editable = false;
        }
        field(36; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            Caption = 'Department';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;

                PurchaseReqDet.VALIDATE(PurchaseReqDet."No."); */
            end;
        }
        field(37; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                 END;*/
            end;
        }
        field(38; "Global Dimension 3 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 3 Code';
            CaptionClass = '1,2,3';

            trigger OnValidate()
            begin
                Dimen:="Global Dimension 3 Code";
                Dimen:=COPYSTR(Dimen, 1, 3);
                "Global Dimension 2 Code":=Dimen;
                Dimens:="Global Dimension 3 Code";
                Dimens:=COPYSTR(Dimens, 1 , 1);
                "Global Dimension 1 Code":=Dimens;

                /*PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 3 Code":="Global Dimension 3 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;

                 END;

                {IF "Global Dimension 2 Code" = '' THEN
                  EXIT;
                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");

                }  */
            end;
        }
        field(39; "Consolidated Procurement Plan"; Code[20])
        {
            TableRelation = "Procurement Plan".Code where("Plan Type" = const(Consolidated));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                plan.RESET;
                plan.SETRANGE("Consolidated Procurement Plan",plan.Code);
                 IF plan.FIND('-') THEN
                   "Corporate Strategic Plan ID":= plan."Corporate Strategic Plan ID";
                   "Document Date":=TODAY;
                   "Date Created":=TODAY;
                   "Financial Budget ID":= plan."Financial Budget ID";
                   "Financial Year Code":= plan."Financial Year Code";
                   "Start Date":= plan."Start Date";
                   "End Date":= plan."End Date";
                   "Time Created":=TIME;



            end;
        }
        field(40; "Planning Responsibility Center"; Code[20])
        {
            TableRelation = "Responsibility Center".Code;
            DataClassification = ToBeClassified;
        }
        field(41; "Total PRN Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Purchase Requisition"), Status = const(Released), Comment = const('No'), "Procurement Plan ID" = field(Code)));
        }
        field(42; "Total Contract Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Blanket Order"), Status = const(Released), "Procurement Plan ID" = field(Code)));
        }
        field(43; "Total PO Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = const("Order"), Status = const(Released), "Procurement Plan ID" = field(Code), "Blanket Order No." = const('')));
        }
        field(44; "Total Purchase Commitments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Purchase Line".Amount where("Document Type" = filter("Purchase Requisition" | "Order" | "Blanket Order"), Status = const(Released), "Procurement Plan ID" = field(Code)));
        }
        field(45; "Total Purchase Invoices"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70015'
            // CalcFormula = sum("Purch. Inv. Line".Amount where(Field70015 = field(Code)));
        }
        field(46; "Total Purchase Credit Memos"; Decimal)
        {
            FieldClass = FlowField;
            // BC29: Reference 'Field70015'
            // CalcFormula = sum("Purch. Cr. Memo Line".Amount where(Field70015 = field(Code)));
        }
        field(47; "Total Actual Costs"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(48; "Available Procurement Budget"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnValidate()
            begin
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID","Global Dimension 1 Code","Global Dimension 2 Code");
            end;

            trigger OnLookup()
            begin
                ShowDocDim;
            end;
        }
        field(481; Blocked; Boolean)
        {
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
        PurchSetup: Record "Procurement Setup";
        NoSeriesMgt: Codeunit "No. Series";
        YearCodes: Record "Financial Year Code";
        Dimen: Text;
        Dimens: Text;
        PostCode: Record "Post Code";
        DimMgt: Codeunit DimensionManagement;
        plan: Record "Procurement Plan";

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1 %2','',Code),
            "Global Dimension 1 Code","Global Dimension 2 Code");

        /*IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF PurchLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;*/
    end;

    trigger OnInsert()
    begin

        IF Code = '' THEN BEGIN

          PurchSetup.GET;
          PurchSetup.TESTFIELD("Procument Plan Nos");
          if Code = '' then begin
              "No. Series" := PurchSetup."Procument Plan Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Procument Plan Nos", xRec.Code) then
                  "No. Series" := xRec.Code;
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Procument Plan Nos");
        END;
        "Created By":=USERID;
        "Date Created":=TODAY;
        "Time Created":=TIME;
        "Document Date":=TODAY;

        /*"End Date":=TIME;
        "Start Date":=TODAY;*/
    end;
}
