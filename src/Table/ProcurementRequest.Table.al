table 70002 "Procurement Request"
{
    Caption = 'Procurement Request';
    LookupPageId = "Procurement Requests";
    DrillDownPageId = "Procurement Requests";

    fields
    {
        field(1; No; Code[50])
        {
        }
        field(2; Title; Text[250])
        {
        }
        field(3; "Requisition No"; Code[20])
        {
            TableRelation = "Purchase Header" where(Status = const(Released), "Document Type" = const("Purchase Requisition"));

            trigger OnValidate()
            begin
                RequisitionLines.RESET;
                 RequisitionLines.SETRANGE(RequisitionLines."Requisition No","Requisition No");
                 IF RequisitionLines.FIND('-') THEN
                 BEGIN
                 REPEAT
                   RFQLines.INIT;
                   RFQLines."Requisition No":=No;
                   RFQLines."Line No":=RFQLines."Line No"+1000;
                   RFQLines.Type:=RequisitionLines.Type;
                   RFQLines.No:=RequisitionLines."Requisition No";
                   RFQLines.Description:=RequisitionLines.Description;
                   RFQLines.Quantity:=RequisitionLines.Quantity;
                   RFQLines."Unit of Measure":=RequisitionLines."Unit of Measure";
                   RFQLines."Unit Price":=RequisitionLines."Unit Cost";
                   RFQLines.Amount:=RequisitionLines.Amount;
                   RFQLines."Procurement Plan":=RequisitionLines."Procurement Plan";
                   RFQLines."Procurement Plan Item":=RequisitionLines."Procurement Plan Item";
                   RFQLines."Budget Line":=RequisitionLines."Procurement Plan Item";
                   RFQLines."Global Dimension 1 Code":=RequisitionLines."Global Dimension 1 Code";
                   RFQLines."Amount LCY":=RequisitionLines."Amount LCY";
                   IF NOT RFQLines.GET(RFQLines."Requisition No",RFQLines."Line No") THEN
                   RFQLines.INSERT;
                  // MESSAGE('INSERT');
                 UNTIL RequisitionLines.NEXT=0;
                 END;

                  ReqTechnicalSpecs.RESET;
                  ReqTechnicalSpecs.SETRANGE(ReqTechnicalSpecs."Requisition No","Requisition No");
                  IF ReqTechnicalSpecs.FIND('-') THEN
                  BEGIN
                   REPEAT
                    TenderTechnicalSpecs.INIT;
                    TenderTechnicalSpecs."Requisition No":=No;
                    TenderTechnicalSpecs."Line No":=ReqTechnicalSpecs."Line No";
                    TenderTechnicalSpecs.Type:=ReqTechnicalSpecs.Type;
                    TenderTechnicalSpecs.No:=ReqTechnicalSpecs.No;
                    TenderTechnicalSpecs.Description:=ReqTechnicalSpecs.Description;
                    TenderTechnicalSpecs.Specification:=ReqTechnicalSpecs.Specification;
                    TenderTechnicalSpecs.Remarks:=ReqTechnicalSpecs.Remarks;
                    TenderTechnicalSpecs.INSERT;
                   UNTIL ReqTechnicalSpecs.NEXT=0;
                  END;

                  ReqMandatoryRequirements.RESET;
                  ReqMandatoryRequirements.SETRANGE(ReqMandatoryRequirements."Tender No","Requisition No");
                  IF ReqMandatoryRequirements.FIND('-') THEN
                  BEGIN
                   REPEAT
                    TenderMandatoryRequirements.INIT;
                    TenderMandatoryRequirements."Tender No":=No;
                    TenderMandatoryRequirements.Specification:=ReqMandatoryRequirements.Specification;
                    TenderMandatoryRequirements.Type:=ReqMandatoryRequirements.Type;
                    TenderMandatoryRequirements.No:=ReqMandatoryRequirements.No;
                    TenderMandatoryRequirements.Description:=ReqMandatoryRequirements.Description;
                    TenderMandatoryRequirements.Remarks:=ReqMandatoryRequirements.Remarks;
                    TenderMandatoryRequirements.INSERT;
                   UNTIL ReqMandatoryRequirements.NEXT=0;
                  END;
            end;
        }
        field(4; "Procurement Plan No"; Code[20])
        {
            TableRelation = "Procurement Plan 1";

            trigger OnValidate()
            begin
                IF "Process Type"="Process Type"::RFQ THEN
                BEGIN
                "Document No":='KEMRI/RFQ/'+COPYSTR(No,4,3)+'/'+"Procurement Plan No";
                END;

                IF "Process Type"="Process Type"::RFP THEN
                BEGIN
                  "Document No":='KEMRI/RFP/'+COPYSTR(No,4,3)+'/'+"Procurement Plan No";
                END;
                IF "Process Type"="Process Type"::EOI THEN
                BEGIN
                  "Document No":='KEMRI/'+No+'/'+"Procurement Plan No";
                END;

                IF "Process Type"="Process Type"::Direct THEN
                BEGIN
                  "Document No":='KEMRI/DIR/'+COPYSTR(No,4,3)+'/'+"Procurement Plan No";
                END;

                IF "Process Type"="Process Type"::"Specially Permitted" THEN
                BEGIN
                  "Document No":='KEMRI/SP/'+COPYSTR(No,4,3)+'/'+"Procurement Plan No";
                END;
            end;
        }
        field(5; "Creation Date"; Date)
        {
            Editable = false;
        }
        field(6; "User ID"; Code[30])
        {
            Editable = false;
        }
        field(7; "Procurement Method"; Code[20])
        {
            TableRelation = "Procurement Plan 1";
        }
        field(8; "No.Series"; Code[100])
        {
        }
        field(9; "Process Type"; Option)
        {
            OptionCaption = ' ,Direct,RFQ,RFP,Tender,Low Value,Specially Permitted,EOI';
            OptionMembers = " ",Direct,RFQ,RFP,Tender,"Low Value","Specially Permitted",EOI;
        }
        field(10; "Procurement Plan Item"; Code[20])
        {
            TableRelation = "Procurement Plan 1"."Plan Item No" where("Plan Year" = field("Procurement Plan No"));
        }
        field(11; "Supplier Category"; Code[20])
        {
            TableRelation = "Supplier Category";

            trigger OnValidate()
            begin
                /*IF "Supplier Category" <>''THEN BEGIN
                PreQualified.RESET;
                PreQualified.SETRANGE(PreQualified.Category,"Supplier Category");
                PreQualified.SETRANGE(PreQualified."Fiscal Year","Procurement Plan No");
                IF PreQualified.FIND('-') THEN BEGIN
                REPEAT
                  Category.RESET;
                  Category.SETRANGE(Category."Reference No.",No);
                  Category.SETRANGE(Category."Supplier Name",PreQualified.Name);
                  IF Category.FINDSET =FALSE THEN BEGIN
                Category.INIT;
                Category."Reference No.":=No;
                Category."Supplier Name":=PreQualified.Name;
                Category."Supplier Category":=PreQualified.Category;
                Category.Awarded:=FALSE;
                Category.INSERT;
                END;
                UNTIL PreQualified.NEXT=0;
                END;
                END;*/
            end;
        }
        field(12; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");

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
        field(13; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Global Dimension 3 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                /*
                PurchaseReqDet.RESET;
                PurchaseReqDet.SETRANGE(PurchaseReqDet."Requistion No.","Requisition No.");

                IF PurchaseReqDet.FIND('-') THEN BEGIN
                REPEAT
                PurchaseReqDet."Global Dimension 3 Code":="Global Dimension 3 Code";
                PurchaseReqDet.MODIFY;
                UNTIL PurchaseReqDet.NEXT=0;

                 END;

                {
                IF "Global Dimension 2 Code" = '' THEN
                  EXIT;
                GetGLSetup;
                ValidateDimValue(GLSetup."Global Dimension 2 Code","Global Dimension 2 Code");

                }
                */
            end;
        }
        field(14; "Tender Opening Date"; Date)
        {
        }
        field(15; "Tender Status"; Option)
        {
            OptionCaption = ' ,New Tender,Retender,Approved,Cancelled,Postponed';
            OptionMembers = " ","New Tender",Retender,Approved,Cancelled,Postponed;
        }
        field(16; "Tender Closing Date"; Date)
        {
        }
        field(18; Addedum; Text[30])
        {
        }
        field(19; SiteView; DateTime)
        {
        }
        field(20; Status; Option)
        {
            OptionCaption = 'Open,Pending Approval,Released,Canceled,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Canceled,Rejected;
        }
        field(21; "Return Date"; Date)
        {
            Editable = true;

            trigger OnValidate()
            begin


                Validity:="Return Date"-"Issued Date";
                "Validity Period":=FORMAT(Validity) +' '+'Days';
            end;
        }
        field(22; "Return Time"; Time)
        {
        }
        field(23; "Tender Type"; Option)
        {
            OptionCaption = ' ,Open National,Open International,Restricted';
            OptionMembers = " ","Open National","Open International",Restricted;

            trigger OnValidate()
            begin

                IF "Process Type"="Process Type"::Tender THEN
                BEGIN
                 IF "Tender Type"="Tender Type"::"Open National" THEN
                 // "Document No":='KEMRI/NT/'+No+'/'+"Procurement Plan No"
                    "Document No":=No+'/'+"Procurement Plan No"
                 ELSE IF "Tender Type"="Tender Type"::"Open International" THEN
                   "Document No":='KEMRI/OI/'+No+'/'+"Procurement Plan No"
                 ELSE IF "Tender Type"="Tender Type"::Restricted THEN
                   "Document No":='KEMRI/RT/'+No+'/'+"Procurement Plan No"
                 ELSE
                   "Document No":='';
                END;
            end;
        }
        field(24; "Document No"; Code[30])
        {
        }
        field(25; "No of Tender Documents"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Bidders where("Ref No." = field(No)));
            Editable = false;
        }
        field(26; "Extended Date"; Date)
        {
        }
        field(27; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
        }
        field(28; "Tender Amount"; Decimal)
        {
        }
        field(29; "Validity Period"; Text[30])
        {

            trigger OnValidate()
            begin
                /*
                IF "Tender Opening Date"<>0DT THEN BEGIN
                  "Return Date":=CALCDATE("Validity Period",DT2DATE("Tender Opening Date"));

                END;
                */
            end;
        }
        field(30; "Issued Date"; Date)
        {
        }
        field(31; Closed; Boolean)
        {
        }
        field(32; "RFQ Sent"; Boolean)
        {
        }
        field(33; "Vendor No"; Code[30])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(34; "Procurement Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Request Lines".Amount where("Requisition No" = field(No)));
        }
        field(35; "Generate Multiple LPO"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Approval Status"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Document No." = field(No)));
        }
        field(37; "Tender Committee"; Code[30])
        {
            TableRelation = "Tender Commitee Appointment1";
            DataClassification = ToBeClassified;
        }
        field(38; "Tender Number"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50000; "Minutes Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Evaluation Started?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Technical started?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Financial Started?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Technical Score"; Integer)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                 IF ("Technical Score">100) OR ("Technical Score"<0 )THEN BEGIN
                    ERROR('Score can only be between 0 and 100!!!');
                 END;
                "Financial Score":=100-"Technical Score";
            end;
        }
        field(50005; "Financial Score"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Award Started"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; minutesbeforeproceedtoaward; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; minutesafterproceedtoaward; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Awarded?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Successful Bidder"; Text[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Bidders.Name where("Ref No." = field(No), "Recommended Winner" = const(true)));
        }
        field(50011; "Select Bidder Vendor No"; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(50012; "Selected Bidder Name"; Text[250])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field("Select Bidder Vendor No")));
        }
        field(50013; "No. Series"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Evaluation Admin"; Code[40])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
        field(50015; "Mandatory started?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Mandatory in progress?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "Technical in Progress?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "Financial in Progress?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Awarding in Progress?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "LPO Generated"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "Current Budget"; Code[20])
        {
            TableRelation = "G/L Budget Name";
            DataClassification = ToBeClassified;
        }
        field(50022; "TOR Attached"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Approval Path"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Document No." = field(No)));
        }
        field(50024; "TOR File Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Quotation Pending Opening"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "Opening Person 1"; Code[30])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF ((("Opening Person 1"<>'') AND ("Opening Person 2"<>'')) AND ("Opening Person 3"<>'')) THEN BEGIN
                   "Quotation Evaluation":=TRUE;
                   MESSAGE('Moved to Quotation Evalutaion...');
                END;
            end;
        }
        field(50027; "Opening Person 2"; Code[30])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF ((("Opening Person 1"<>'') AND ("Opening Person 2"<>'')) AND ("Opening Person 3"<>'')) THEN BEGIN
                   "Quotation Evaluation":=TRUE;
                   MESSAGE('Moved to Quotation Evalutaion...');
                END;
            end;
        }
        field(50028; "Opening Person 3"; Code[30])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF ((("Opening Person 1"<>'') AND ("Opening Person 2"<>'')) AND ("Opening Person 3"<>'')) THEN BEGIN
                   "Quotation Evaluation":=TRUE;
                   MESSAGE('Moved to Quotation Evalutaion...');
                END;
            end;
        }
        field(50029; "Asigned User"; Code[50])
        {
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
        field(50030; "Quotation Evaluation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50031; "In Financial?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50032; "In Technical?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50033; "In Award?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50034; "Pending LPO?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50035; "Minutes File"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50036; "Quotation Finished?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50037; "Technical Minutes"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50038; "Does Not Require TOR"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50039; "Justification Memo"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50040; "Direct?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50061; "PO Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,LSO,LPO';
            OptionMembers = " ",LSO,LPO;

            trigger OnValidate()
            begin
                //Decision := Decision::Order;
            end;
        }
        field(50062; "Opening Committee"; Code[50])
        {
            TableRelation = "Tender Commitee Appointment1"."Appointment No";
            DataClassification = ToBeClassified;
        }
        field(50063; "Evaluation Committee"; Code[50])
        {
            TableRelation = "Tender Commitee Appointment1"."Appointment No";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
        key(Key2; Title)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(test; No, Title)
        {
        }
    }

    var
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        RequisitionHeader: Record "Requisition Header1";
        RequisitionLines: Record "Requisition Lines1";
        RFQLines: Record "Procurement Request Lines";
        CurrExchRate: Record "Currency Exchange Rate";
        Validity: Integer;
        Category: Record "Supplier Selection1";
        PreQualified: Record "Prequalified Suppliers1";
        ReqTechnicalSpecs: Record "Tender Specifications";
        ReqMandatoryRequirements: Record "Tender Mandatory Requirements";
        TenderTechnicalSpecs: Record "Tender Specifications";
        TenderMandatoryRequirements: Record "Tender Mandatory Requirements";
        Text001: Label 'Purchase Order No %1 has been Created';
        PurchLine: Record "Procurement Request Lines";

    procedure CreatePurchaseOrder(var PurchaseRec: Record "Procurement Request"; var Lineno: Integer; var Amountbd: Decimal)
    var
        reqlines: Record "Procurement Request Lines";
        PurchaseHeader: Record "Purchase Header";
        vend: Record Vendor;
        PurchaseRecLine: Record "Purchase Line";
        PurchaseLine: Record "Purchase Line";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        reqlines.RESET;
        IF reqlines.GET(PurchaseRec.No,Lineno) THEN BEGIN

        END;

        //WITH PurchaseRec DO BEGIN


        IF PurchaseRec."Vendor No" = '' THEN
           ERROR('Wrong Vendor No!!!');


        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';

        PurchSetup.RESET;
        PurchSetup.GET;
        //NoSeriesMgt.InitSeries(PurchSetup."Order Nos.",PurchaseHeader."No. Series",TODAY,PurchaseHeader."No.",PurchaseHeader."No. Series");

        PurchaseHeader."Buy-from Vendor No.":=PurchaseRec."Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        IF vend.GET(PurchaseRec."Vendor No") THEN
        PurchaseHeader."Supplier Type":=vend."Supplier Type 1";


        PurchaseHeader."Requisition No":=PurchaseRec."Requisition No";
        //PurchaseHeader.VALIDATE(PurchaseHeader."Requisition No");
        PurchaseHeader."Contract No.":=PurchaseRec.No;
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        //error('x1...');
        PurchaseHeader.INSERT(TRUE);


        //{                      //error(
                                  reqlines.RESET;
                                  IF reqlines.GET(PurchaseRec.No,Lineno) THEN BEGIN
                                  //error('%1..%2',PurchaseRec.No,Lineno);
                                  //Purchase Lines
                                  PurchaseLine.RESET;
                                  PurchaseLine.INIT;
                                  PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
                                  PurchaseLine."Document No.":=PurchaseHeader."No.";
                                  PurchaseLine."Line No.":=Lineno;//PurchaseLine.VALIDATE(PurchaseLine."No.");
                                  PurchaseLine."Buy-from Vendor No.":=PurchaseRec."Vendor No";
                                  PurchaseLine.Type:=reqlines.Type;
                                  PurchaseLine."No.":=reqlines.No;//PurchaseRecLine.No;
                                  PurchaseLine.VALIDATE(PurchaseLine."No.");
                                  PurchaseLine.Description:=reqlines.Description;
                                  PurchaseLine."Unit of Measure":=PurchaseRecLine."Unit of Measure";
                                  PurchaseLine.Quantity:=reqlines.Quantity;
                                  PurchaseLine.VALIDATE(PurchaseLine.Quantity);
                                  PurchaseLine."Qty. to Receive":=reqlines.Quantity;
                                  PurchaseLine."Direct Unit Cost":=Amountbd;//PurchaseRecLine."Unit Price";
                                  PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
                                  PurchaseLine."Location Code":=PurchaseRecLine."Location Code";
                                  //PurchaseLine."Contract No":=PurchaseRec."Contract No.";
                                  //IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",PurchaseRecLine."Line No") THEN
                                  PurchaseLine."Activity Type":=reqlines."Activity Type";
                                  PurchaseLine.Activity:=reqlines.Activity;
                                  PurchaseLine."Current Budget":=reqlines."Current Budget";
                                  PurchaseLine.INSERT(TRUE);

                                  END;

                                  MESSAGE(Text001,PurchaseHeader."No.");

        //}
    end;

    procedure PurchLinesExist(): Boolean
    begin
        PurchLine.RESET;
        PurchLine.SETRANGE("Requisition No",No);
        EXIT(NOT PurchLine.ISEMPTY);
    end;

    procedure CreatePurchaseOrderRFQ(var PurchaseRec: Record "Procurement Request"; var Lineno: Integer; var Amountbd: Decimal; var TenderBids: Record "Tender Bids")
    var
        reqlines: Record "Procurement Request Lines";
        PurchaseHeader: Record "Purchase Header";
        vend: Record Vendor;
        PurchaseRecLine: Record "Purchase Line";
        PurchaseLine: Record "Purchase Line";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        reqlines.RESET;
        IF reqlines.GET(PurchaseRec.No,Lineno) THEN BEGIN

        END;

        //WITH PurchaseRec DO BEGIN


        IF PurchaseRec."Vendor No" = '' THEN
           ERROR('Wrong Vendor No!!!');


        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';

        PurchSetup.RESET;
        PurchSetup.GET;
        //NoSeriesMgt.InitSeries(PurchSetup."Order Nos.",PurchaseHeader."No. Series",TODAY,PurchaseHeader."No.",PurchaseHeader."No. Series");

        PurchaseHeader."Buy-from Vendor No.":=PurchaseRec."Vendor No";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        IF vend.GET(PurchaseRec."Vendor No") THEN
        PurchaseHeader."Supplier Type":=vend."Supplier Type 1";


        PurchaseHeader."Requisition No":=PurchaseRec."Requisition No";
        //PurchaseHeader.VALIDATE(PurchaseHeader."Requisition No");
        PurchaseHeader."Contract No.":=PurchaseRec.No;
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        //error('x1...');
        PurchaseHeader.INSERT(TRUE);


        //{                      //error(
                                  reqlines.RESET;
                                  IF reqlines.GET(PurchaseRec.No,Lineno) THEN BEGIN
                                  //error('%1..%2',PurchaseRec.No,Lineno);
                                  //Purchase Lines
                                 // reqlines.CALCFIELDS(Specifications);
                                  PurchaseLine.RESET;
                                  PurchaseLine.INIT;
                                  PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
                                  PurchaseLine."Document No.":=PurchaseHeader."No.";
                                  PurchaseLine."Line No.":=Lineno;//PurchaseLine.VALIDATE(PurchaseLine."No.");
                                  PurchaseLine."Buy-from Vendor No.":=PurchaseRec."Vendor No";
                                  PurchaseLine.Type:=reqlines.Type;
                                  IF TenderBids."Item No"='' THEN
                                  PurchaseLine."No.":=reqlines.No //PurchaseRecLine.No;
                                  ELSE
                                  PurchaseLine."No.":=TenderBids."Item No";
                                  PurchaseLine.VALIDATE(PurchaseLine."No.");
                                  PurchaseLine.Description:=reqlines.Description;
                                  PurchaseLine.Specifications:=reqlines.Specifications;
                                  PurchaseLine."Job No.":=reqlines."Job No."; //****Hunaina 28.11.2019 Job No from RFQ to PO
                                  PurchaseLine."Job Task No.":=reqlines."Job Task No."; //****Hunaina 28.11.2019 Job Task No from RFQ to PO
                                  PurchaseLine."Unit of Measure":=PurchaseRecLine."Unit of Measure";
                                  //PurchaseLine.Quantity:=reqlines.Quantity;
                                  PurchaseLine.Quantity:=TenderBids.Quantity;
                                  PurchaseLine.VALIDATE(PurchaseLine.Quantity);
                                  PurchaseLine."Direct Unit Cost":=TenderBids."Unit Price";
                                  PurchaseLine."Qty. to Receive":=TenderBids.Quantity;
                                  //PurchaseLine."Direct Unit Cost":=Amountbd;//PurchaseRecLine."Unit Price";
                                  PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
                                  PurchaseLine."Location Code":=PurchaseRecLine."Location Code";
                                  //PurchaseLine."Contract No":=PurchaseRec."Contract No.";
                                  //IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",PurchaseRecLine."Line No") THEN
                                  PurchaseLine."Activity Type":=reqlines."Activity Type";
                                  PurchaseLine.Activity:=reqlines.Activity;
                                  PurchaseLine."Current Budget":=reqlines."Current Budget";
                                  PurchaseLine.INSERT(TRUE);

                                  END;

                                  MESSAGE(Text001,PurchaseHeader."No.");

        //}
    end;

    trigger OnInsert()
    begin

        IF No = '' THEN BEGIN

          //MESSAGE('No is empty');

        TESTFIELD("Process Type");

          IF "Process Type"="Process Type"::RFQ THEN
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Request for Quotation Nos.");
          if No = '' then begin
              "No.Series" := PurchSetup."Request for Quotation Nos.";
              if NoSeriesMgt.AreRelated(PurchSetup."Request for Quotation Nos.", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Request for Quotation Nos.");
          //NoSeriesMgt.InitSeries(DefaultNoSeriesCode,OldNoSeriesCode,NewDate,NewNo,NewNoSeriesCode)

          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::RFP THEN
         // MESSAGE('%1',PurchSetup."Direct Prcmnt Nos");
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Request for Proposals Nos.");
          if No = '' then begin
              "No.Series" := PurchSetup."Request for Proposals Nos.";
              if NoSeriesMgt.AreRelated(PurchSetup."Request for Proposals Nos.", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Request for Proposals Nos.");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::EOI THEN
         // MESSAGE('%1',PurchSetup."Direct Prcmnt Nos");
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Expression of Interest Nos.");
          if No = '' then begin
              "No.Series" := PurchSetup."Expression of Interest Nos.";
              if NoSeriesMgt.AreRelated(PurchSetup."Expression of Interest Nos.", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Expression of Interest Nos.");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;


          IF "Process Type"="Process Type"::Tender THEN
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Tenders Nos");
          if No = '' then begin
              "No.Series" := PurchSetup."Tenders Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Tenders Nos", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Tenders Nos");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::Direct THEN
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Direct Prcmnt Nos");
          if No = '' then begin
              "No.Series" := PurchSetup."Direct Prcmnt Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Direct Prcmnt Nos", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Direct Prcmnt Nos");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::"Specially Permitted" THEN
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Specially Permitted Prcmnt Nos");
          if No = '' then begin
              "No.Series" := PurchSetup."Specially Permitted Prcmnt Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Specially Permitted Prcmnt Nos", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Specially Permitted Prcmnt Nos");
         // NoSeriesMgt.InitSeries(DefaultNoSeriesCode,OldNoSeriesCode,NewDate,NewNo,NewNoSeriesCode)
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

          IF "Process Type"="Process Type"::"Low Value" THEN
          BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Low Value Prcmnt Nos");
          if No = '' then begin
              "No.Series" := PurchSetup."Low Value Prcmnt Nos";
              if NoSeriesMgt.AreRelated(PurchSetup."Low Value Prcmnt Nos", xRec."No.Series") then
                  "No.Series" := xRec."No.Series";
              No := NoSeriesMgt.GetNextNo("No.Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Low Value Prcmnt Nos");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
          END;

        END;

        "User ID":=USERID;
        "Creation Date":=TODAY;
    end;

    trigger OnModify()
    begin
        IF Closed=TRUE THEN
         ERROR('The Tender details cannot be edited after it has been closed!');
    end;
}
