table 70046 "Disposal Requisition Lines"
{
    // BC29: Page 'Missing Page 51511172' is missing
    // LookupPageId = "Missing Page 51511172";
    // BC29: Page 'Missing Page 51511172' is missing
    // DrillDownPageId = "Missing Page 51511172";

    fields
    {
        field(1; "Requisition No"; Code[22])
        {

            trigger OnValidate()
            begin


                IF ReqHeader.GET("Requisition No") THEN
                BEGIN
                 "Procurement Plan":=ReqHeader."Procurement Plan";
                 "Global Dimension 1 Code":=ReqHeader."Global Dimension 1 Code";
                 "Global Dimension 2 Code":=ReqHeader."Global Dimension 2 Code";
                 "FN Code":=ReqHeader."Global Dimension 4 Code";
                 "Cost Centre Code":=ReqHeader."Global Dimension 3 Code";
                END;
            end;
        }
        field(2; "Line No"; Integer)
        {

            trigger OnValidate()
            begin

                IF ReqHeader.GET("Requisition No") THEN
                BEGIN
                "Procurement Plan":=ReqHeader."Procurement Plan";
                 "Global Dimension 1 Code":=ReqHeader."Global Dimension 1 Code";
                 "Global Dimension 2 Code":=ReqHeader."Global Dimension 2 Code";
                 "FN Code":=ReqHeader."Global Dimension 4 Code";
                 "Cost Centre Code":=ReqHeader."Global Dimension 3 Code";
                END;
            end;
        }
        field(3; Type; Option)
        {
            OptionCaption = ' ,Non Stock,Item,Asset,Maintenance';
            OptionMembers = " ","Non Stock",Item,Asset,Maintenance;
        }
        field(4; No; Code[10])
        {
            TableRelation = if (Type = const("Non Stock")) "G/L Account" else if (Type = const(Item)) Item else if (Type = const(Asset)) "Fixed Asset" else if (Type = const(Maintenance)) "G/L Account";

            trigger OnValidate()
            begin
                TESTFIELD("Procurement Plan Item");

                 IF Type=Type::Item THEN
                 BEGIN
                 IF ItemRec.GET(No) THEN
                 BEGIN
                 Inventory.RESET;
                 Inventory.SETRANGE(Inventory."Invt. Posting Group Code",ItemRec."Inventory Posting Group");
                 IF Inventory.FIND('-') THEN BEGIN
                 GLlines.RESET;
                 GLlines.SETRANGE(GLlines."G/L Account No.",Inventory."Inventory Account");
                  IF GLlines.FIND('-') THEN BEGIN
                GLlines.CALCSUMS(GLlines.Amount);
                "Actual Expense":=GLlines.Amount;
                END;
                 ReqHeader.RESET;
                 ReqHeader.SETRANGE(ReqHeader."No.","Requisition No");
                 IF ReqHeader.FIND('-')THEN BEGIN
                 BudgetLines.RESET;
                 BudgetLines.SETRANGE(BudgetLines."G/L Account No.",Inventory."Inventory Account");
                 BudgetLines.SETRANGE(BudgetLines."Budget Name","Procurement Plan");
                 BudgetLines.SETRANGE(BudgetLines."Global Dimension 1 Code",ReqHeader."Global Dimension 1 Code");
                 BudgetLines.SETRANGE(BudgetLines."Global Dimension 2 Code",ReqHeader."Global Dimension 2 Code");
                 BudgetLines.SETRANGE(BudgetLines."Budget Dimension 1 Code",ReqHeader."Global Dimension 3 Code");
                 BudgetLines.SETRANGE(BudgetLines."Budget Dimension 2 Code",ReqHeader."Global Dimension 4 Code");
                 IF BudgetLines. FIND('-')  THEN
                 BudgetLines.CALCSUMS(BudgetLines.Amount);
                 Budgeted:=BudgetLines.Amount;
                 "Approved Budget Amount":=Budgeted;
                 "Budget Line":=Inventory."Inventory Account";

                 Description:=ItemRec.Description;
                 "Unit of Measure":=ItemRec."Base Unit of Measure";

                 ItemRec.CALCFIELDS(ItemRec.Inventory);
                 "Quantity in Store":=ItemRec.Inventory;
                  "Unit Cost":=ItemRec."Unit Price";

                 END;
                 END;
                 END;
                 END;

                IF Type=Type::"Non Stock" THEN BEGIN
                  IF GLAccount.GET(No) THEN
                  Description:=GLAccount.Name;
                  "Budget Line":=No;
                END;
                IF Type=Type::Asset THEN BEGIN
                  IF GLAccount.GET(No) THEN
                  Description:=GLAccount.Name;
                  "Budget Line":=No;
                END;
                IF Type=Type::Maintenance THEN
                BEGIN
                 IF GLAccount.GET(No) THEN
                  Description:=GLAccount.Name;
                  "Budget Line":=No;
                END;
            end;
        }
        field(5; Description; Text[250])
        {
        }
        field(6; Quantity; Decimal)
        {

            trigger OnValidate()
            begin
                 IF ReqHeader.GET("Requisition No") THEN
                 BEGIN
                 IF ReqHeader."Requisition Type"=ReqHeader."Requisition Type"::"Store Requisition" THEN
                 BEGIN
                 IF Type=Type::Item THEN
                 BEGIN
                 IF ItemRec.GET(No) THEN
                 BEGIN
                  Description:=ItemRec.Description;
                  ItemRec.CALCFIELDS(ItemRec.Inventory);
                  "Quantity in Store":=ItemRec.Inventory;

                 END;

                 END;
                 //END;
                 //END;
                 "Quantity Approved":=Quantity;

                  VALIDATE("Unit Cost");
                  VALIDATE(Amount);

                 IF "Quantity in Store"<Quantity THEN
                   ERROR('Quantity in store of %1 of Stock Item %2 is less than that requisitioned of %3',"Quantity in Store",Description,Quantity);
                 /*
                   BEGIN
                   IF CONFIRM(Text002,FALSE,"Quantity in Store",Description,Quantity) THEN
                     GeneratePR;
                 END;
                 */
                END;
                //UNTIL RequsitionLines.NEXT=0;
                  END;
                // added by Debbie
                Amount:=Quantity*"Unit Cost";
                /*
                ProcurementPlan.RESET;
                ProcurementPlan.SETRANGE(ProcurementPlan."Plan Year","Procurement Plan");
                ProcurementPlan.SETRANGE(ProcurementPlan."Plan Item No","Procurement Plan Item");
                ProcurementPlan.CALCSUMS(ProcurementPlan."Requisition Items");
                IF (ProcurementPlan."Requisition Items"+Amount)>ProcurementPlan."Estimated Cost" THEN
                 ERROR('Requisitioned amounts have exceeded the amount budgeted for the Procurement Plan Item %1',Procurement Plan Item);
                */

                ReqHeader.RESET;
                 IF ReqHeader.GET("Requisition No") THEN
                 BEGIN

                 "Requisition Date":=ReqHeader."Requisition Date";
                 "Requisition Type":=ReqHeader."Requisition Type";
                 END;
            end;
        }
        field(7; "Unit of Measure"; Code[10])
        {
            TableRelation = "Unit of Measure";
        }
        field(8; "Unit Cost"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "No of Days" <> 0 THEN
                Amount:=Quantity*"Unit Cost"*"No of Days"
                ELSE
                Amount:=Quantity*"Unit Cost";
                VALIDATE(Amount);
            end;
        }
        field(9; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                CALCFIELDS("Approved Budget Amount","Actual Expense"); //,"Commitment Amount"
                "Available amount":="Approved Budget Amount"-"Commitment Amount"-"Actual Expense";
                IF ReqHeader.GET("Requisition No") THEN BEGIN
                   IF ReqHeader."Currency Code" <> '' THEN BEGIN
                    ExchangeR:=CurrExchRate.ExchangeRate(WORKDATE,ReqHeader."Currency Code");
                   "Amount LCY":=CurrExchRate.ExchangeAmtFCYToLCY(WORKDATE,ReqHeader."Currency Code",Amount,ExchangeR);
                    END;
                    IF ReqHeader."Currency Code" = '' THEN BEGIN
                   "Amount LCY":= Amount;
                    END;
                IF (ReqHeader."Requisition Type"=ReqHeader."Requisition Type"::Quote) OR (ReqHeader."Requisition Type"=ReqHeader."Requisition Type"::"Purchase Requisition") THEN BEGIN
                IF (Amount>"Available amount") THEN
                BEGIN
                ERROR('This amount is above the available amount and therefore your requisition will be rejected');
                "Requisition Status":="Requisition Status"::Rejected;

                END;
                END;
                END;
            end;
        }
        field(10; "Procurement Plan"; Code[10])
        {
            TableRelation = "Procurement Header".No where(Status = const(Approved));
        }
        field(11; "Procurement Plan Item"; Code[10])
        {
            TableRelation = "Procurement Plan 1"."Plan Item No" where("Plan Year" = field("Procurement Plan"));

            trigger OnValidate()
            begin

                 ProcurementPlan.RESET;
                 ProcurementPlan.SETRANGE(ProcurementPlan."Plan Item No","Procurement Plan Item");
                IF ProcurementPlan.FIND('-') THEN BEGIN
                IF ProcurementPlan."Procurement Type"=ProcurementPlan."Procurement Type"::Goods THEN BEGIN
                  Type:=Type::Item;
                  No:=ProcurementPlan."No.";
                END;
                IF ProcurementPlan."Procurement Type"<>ProcurementPlan."Procurement Type"::Service THEN BEGIN
                 Type:=Type::"Non Stock";
                 No:=ProcurementPlan."Source of Funds";
                END;
                  "Budget Line":=ProcurementPlan."Source of Funds";
                   Description:=ProcurementPlan."Item Description";
                  "Unit of Measure":=ProcurementPlan."Unit of Measure";
                  "Unit Cost":=ProcurementPlan."Unit Cost";
                   Budgeted:=BudgetLines.Amount;
                 "Approved Budget Amount":=ProcurementPlan."Estimated Cost";

                END;
            end;
        }
        field(12; "Budget Line"; Code[10])
        {
        }
        field(13; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Department';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                DimMngmt.ValidateShortcutDimValues(1,"Global Dimension 1 Code","Dimension Set ID");

                /*
                PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 1 Code":="Global Dimension 1 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                END;

                PurchaseReqDet.VALIDATE(PurchaseReqDet."No.");
                */
            end;
        }
        field(14; "Amount LCY"; Decimal)
        {
        }
        field(15; Select; Boolean)
        {
        }
        field(16; "Request Generated"; Boolean)
        {
        }
        field(17; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                DimMngmt.ValidateShortcutDimValues(2,"Global Dimension 2 Code","Dimension Set ID");

                /*
                PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN  BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 2 Code":="Global Dimension 2 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;
                 END;
                 */
            end;
        }
        field(22; "Process Type"; Option)
        {
            OptionMembers = " ",Direct,RFQ,RFP,Tender;
        }
        field(23; "Quantity Approved"; Decimal)
        {
            Editable = true;
        }
        field(24; "Quantity in Store"; Decimal)
        {
            Editable = false;
        }
        field(25; "Approved Budget Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Procurement Plan 1"."Estimated Cost" where("Plan Year" = field("Procurement Plan"), "Plan Item No" = field("Procurement Plan Item")));
            Editable = false;

            trigger OnValidate()
            begin
                "Available amount":="Approved Budget Amount"-"Actual Expense"-"Commitment Amount";
            end;
        }
        field(26; "Commitment Amount"; Decimal)
        {
            FieldClass = Normal;
            Editable = false;
        }
        field(27; "Actual Expense"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("G/L Entry".Amount where("G/L Account No." = field(No)));
            Editable = false;
        }
        field(28; "Available amount"; Decimal)
        {
            Editable = false;
        }
        field(29; "Requisition Status"; Option)
        {
            OptionMembers = " ",Approved,Rejected;
        }
        field(30; "Requisition Date"; Date)
        {
        }
        field(31; "Requisition Type"; Option)
        {
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Purchase Requisition,Store Requisition,Imprest,Claim-Accounting,Appointment,Payment Voucher';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Purchase Requisition","Store Requisition",Imprest,"Claim-Accounting",Appointment,"Payment Voucher";
        }
        field(32; "Location Code"; Code[20])
        {
            TableRelation = Location;
        }
        field(33; "Issued Quantity"; Decimal)
        {
        }
        field(34; "FN Code"; Code[10])
        {

            trigger OnValidate()
            begin
                DimMngmt.ValidateShortcutDimValues(4,"FN Code","Dimension Set ID");
            end;
        }
        field(35; "Cost Centre Code"; Code[10])
        {

            trigger OnValidate()
            begin
                Dimen:="Cost Centre Code";
                Dimen:=COPYSTR(Dimen, 1, 3);
                "Global Dimension 2 Code":=Dimen;
                Dimens:="Cost Centre Code";
                Dimens:=COPYSTR(Dimens, 1 , 1);
                "Global Dimension 1 Code":=Dimens;

                DimMngmt.ValidateShortcutDimValues(1,"Global Dimension 1 Code","Dimension Set ID");
                DimMngmt.ValidateShortcutDimValues(2,"Global Dimension 2 Code","Dimension Set ID");
                DimMngmt.ValidateShortcutDimValues(3,"Cost Centre Code","Dimension Set ID");
            end;
        }
        field(36; "FSC Code"; Code[10])
        {

            trigger OnValidate()
            begin
                DimMngmt.ValidateShortcutDimValues(5,"FSC Code","Dimension Set ID");
            end;
        }
        field(37; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
        field(50001; "No of Days"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Requisition No", "Line No")
        {
            Clustered = true;
        }
    }

    var
        ReqHeader: Record "Requisition Header1";
        ProcurementPlan: Record "Procurement Plan 1";
        ItemRec: Record Item;
        RequsitionLines: Record "Requisition Lines1";
        Mail: Codeunit Mail;
        "Employee Name": Text[30];
        CompInfo: Record "Company Information";
        GLAccount: Record "G/L Account";
        Text000: Label 'The Purchases & Payables Setup doesnt exist';
        Text001: Label 'Generating a Purchase Requisition based on the store requisition';
        Text002: Label 'Quantity in store of %1 of Stock Item %2 is less than that requisitioned of %3 do you want to generate a purchase requisition?';
        GLlines: Record "G/L Entry";
        Budget: Record "G/L Budget Name";
        BudgetLines: Record "G/L Budget Entry";
        Inventory: Record "Inventory Posting Setup";
        TotalUsed: Decimal;
        Budgeted: Decimal;
        ExchangeR: Decimal;
        CurrencyExchage: Record "Currency Exchange Rate";
        CurrExchRate: Record "Currency Exchange Rate";
        Dimen: Text;
        Dimens: Text;
        DimMngmt: Codeunit DimensionManagement;

    procedure GeneratePR()
    var
        PRHeader: Record "Requisition Header1";
        PRLines: Record "Requisition Lines1";
        NoSeriesMgt: Codeunit "No. Series";
        PPSetup: Record "Purchases & Payables Setup";
        UsersRec: Record "User Setup";
        Emp: Record Employee;
        window: Dialog;
    begin
        window.OPEN(Text001);
        IF NOT PPSetup.GET THEN
         ERROR(Text000);
        PPSetup.TESTFIELD("Purchase Req No");
        PRHeader.INIT;
        PRHeader."Requisition Type":=PRHeader."Requisition Type"::"Purchase Requisition";
        PRHeader."No.":=NoSeriesMgt.GetNextNo(PPSetup."Purchase Req No", TODAY);
        IF UsersRec.GET(USERID) THEN
        BEGIN
        IF Emp.GET(UsersRec."User Employee No.") THEN
        BEGIN
        PRHeader."Employee Code":=Emp."No.";
        PRHeader."Employee Name":=Emp."First Name"+' '+Emp."Last Name";
        PRHeader."Global Dimension 1 Code":=Emp."Global Dimension 1 Code";
        PRHeader."Global Dimension 2 Code":=Emp."Global Dimension 2 Code";
        END;
        END;
        PRHeader."Procurement Plan":=PPSetup."Effective Procurement Plan";
        PRHeader."Requisition Date":=TODAY;
        PRHeader."Raised by":=USERID;

        IF NOT PRHeader.GET(PRHeader."No.") THEN
         PRHeader.INSERT;
        window.CLOSE;
        PAGE.RUN(51511171);
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMngmt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
    end;

    procedure LookupShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMngmt.LookupDimValueCode(FieldNumber,ShortcutDimCode);
        DimMngmt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
    end;

    procedure ShowDimensions()
    begin

        "Dimension Set ID" :=
          DimMngmt.EditDimensionSet(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Requisition No","Line No"),
            "Global Dimension 1 Code","Global Dimension 2 Code");
    end;

    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    begin
        DimMngmt.GetShortcutDimensions("Dimension Set ID",ShortcutDimCode);
    end;

    trigger OnInsert()
    begin

        IF ReqHeader.GET("Requisition No") THEN
        BEGIN
         "Procurement Plan":=ReqHeader."Procurement Plan";
         "Global Dimension 1 Code":=ReqHeader."Global Dimension 1 Code";
        IF ReqHeader.Status<>ReqHeader.Status::Open THEN
        ERROR('You cannot add more lines at this stage');

        END;
    end;

    trigger OnModify()
    begin
        /*
        IF ReqHeader.GET("Requisition No") THEN
        BEGIN
         IF ReqHeader.Status<>ReqHeader.Status::Open THEN
          ERROR('You cannot edit the requisition lines at this stage');
        END;
        */
    end;

    trigger OnDelete()
    begin

        IF ReqHeader.GET("Requisition No") THEN
        BEGIN
         IF ReqHeader.Status<>ReqHeader.Status::Open THEN
          ERROR('You cannot delete the requisition lines at this stage');
        END;
    end;
}
