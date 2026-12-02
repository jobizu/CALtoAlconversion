table 70045 "Disposal Requisition Header"
{
    // BC29: Page 'Missing Page 51511209' is missing
    // LookupPageId = "Missing Page 51511209";
    // BC29: Page 'Missing Page 51511209' is missing
    // DrillDownPageId = "Missing Page 51511209";

    fields
    {
        field(1; "No."; Code[22])
        {
        }
        field(2; "Employee Code"; Code[50])
        {
            TableRelation = Employee;
            Editable = true;

            trigger OnValidate()
            begin
                 /*IF Empl.GET("Employee Code") THEN
                 "Employee Name":=Empl."First Name"+' '+Empl."Last Name"
                 ELSE
                 "Employee Name":='';
                 MODIFY;

                IF Empl.GET("Employee Code") THEN
                BEGIN
                 "Global Dimension 1 Code":=Empl."Global Dimension 1 Code";
                 "Global Dimension 2 Code":=Empl."Global Dimension 2 Code";
                END;
                */


                 IF Empl.GET("Employee Code") THEN
                 BEGIN
                  "Employee Name":=Empl."First Name"+ ' '+Empl."Middle Name"+ ' '+Empl."Last Name";
                  "Global Dimension 1 Code":=Empl."Global Dimension 1 Code";
                  "Global Dimension 2 Code":=Empl."Global Dimension 2 Code";
                 END ELSE BEGIN
                 "Employee Name":='';
                 MODIFY;
                END;
            end;
        }
        field(3; "Employee Name"; Text[50])
        {
        }
        field(5; Reason; Text[100])
        {
        }
        field(6; "Requisition Date"; Date)
        {
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment,Rejected';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment",Rejected,Archived;
            Editable = true;
        }
        field(10; "Raised by"; Code[50])
        {
        }
        field(14; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(18; "Purchase?"; Boolean)
        {
        }
        field(20; "MA Approval"; Boolean)
        {
        }
        field(21; Rejected; Boolean)
        {
        }
        field(22; "Process Type"; Option)
        {
            OptionMembers = " ",Direct,RFQ,RFP,Tender;
        }
        field(23; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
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
        field(37; Ordered; Boolean)
        {
        }
        field(38; User; Code[50])
        {
            TableRelation = User;
        }
        field(39; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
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
        field(40; "Global Dimension 3 Code"; Code[20])
        {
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
        field(41; "Procurement Plan"; Code[10])
        {
            TableRelation = "Procurement Header".No where(Status = const(Approved));
        }
        field(42; "Purchaser Code"; Code[10])
        {
        }
        field(43; "Document Type"; Option)
        {
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Purchase Requisition,Store Requisition,Imprest,Claim-Accounting,Appointment,Payment Voucher';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Purchase Requisition","Store Requisition",Imprest,"Claim-Accounting",Appointment,"Payment Voucher";
        }
        field(44; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
        }
        field(45; "Date of Use"; Date)
        {
        }
        field(46; "Requisition Type"; Option)
        {
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Purchase Requisition,Store Requisition,Imprest,Claim-Accounting,Appointment,Payment Voucher';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",None,"Purchase Requisition","Store Requisition",Imprest,"Claim-Accounting",Appointment,"Payment Voucher";
        }
        field(47; Posted; Boolean)
        {
        }
        field(48; "No of Approvals"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Table ID" = const(70019), "Document No." = field("No.")));
        }
        field(49; "Global Dimension 4 Code"; Code[20])
        {
            CaptionClass = '1,2,4';
        }
        field(50; "Purchase Type"; Code[30])
        {
        }
        field(51; "Language Code (Default)"; Code[10])
        {
        }
        field(52; Attachment; Option)
        {
            OptionMembers = No,Yes;
        }
        field(53; "Posted By"; Code[50])
        {
            TableRelation = "User Setup";
        }
        field(54; "Date Posted"; Date)
        {
        }
        field(55; Issued; Boolean)
        {
            Editable = false;
        }
        field(56; "Issued By"; Code[50])
        {
        }
        field(57; Received; Boolean)
        {
        }
        field(58; "Received By"; Code[50])
        {
        }
        field(59; "Date Issued"; DateTime)
        {
        }
        field(60; "Date Received"; DateTime)
        {
        }
        field(61; Supplier; Text[100])
        {
        }
        field(62; "Supplier Code"; Code[20])
        {
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                IF Vend.GET ("Supplier Code") THEN
                Supplier:=Vend.Name;
            end;
        }
        field(63; "Amount LCY"; Decimal)
        {
        }
        field(64; "FSC Code"; Code[10])
        {
        }
        field(65; Total; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Requisition Lines1".Amount where("Requisition No" = field("No.")));
        }
        field(66; "Activity No"; Code[10])
        {
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Employee Code")
        {
        }
        key(Key3; "Employee Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Raised by", "Employee Code", "Employee Name")
        {
        }
    }

    var
        Empl: Record Employee;
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        UsersRec: Record "User Setup";
        PurchLine: Record "Requisition Lines1";
        Vend: Record Vendor;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseRecLine: Record "Requisition Lines1";
        Text000: Label 'Please Select the Supplier';
        Text001: Label 'Purchase Order No %1 has been created';
        Dimen: Text;
        Dimens: Text;

    procedure PurchLinesExist(): Boolean
    begin
        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Requisition No","No.");
        EXIT(PurchLine.FINDFIRST);
    end;

    procedure QuantityExist(): Boolean
    begin
        PurchLine.RESET;
        PurchLine.SETRANGE("Requisition No","No.");
        IF PurchLine.FIND('-') THEN
           REPEAT
            IF PurchLine.Quantity<=0 THEN
              EXIT(FALSE)
             ELSE
              EXIT(TRUE);
           UNTIL
           PurchLine.NEXT=0;
    end;

    procedure LocationCodeExist() LocationExist: Boolean
    begin
        PurchLine.RESET;
        PurchLine.SETRANGE("Requisition No","No.");
        IF PurchLine.FIND('-') THEN
           REPEAT
            IF PurchLine."Location Code"='' THEN
              LocationExist:=FALSE
             ELSE
              LocationExist:=TRUE;
           UNTIL
           PurchLine.NEXT=0;
        EXIT(LocationExist);
    end;

    procedure CreatePurchaseOrder(var PurchaseRec: Record "Requisition Header1")
    begin

        WITH PurchaseRec DO BEGIN

        IF PurchaseRec."Supplier Code" = '' THEN
        ERROR(Text000);


        //Purchase Header
        PurchaseHeader.INIT;
        PurchaseHeader."Document Type":=PurchaseHeader."Document Type"::Order;
        PurchaseHeader."No.":='';
        PurchaseHeader."Buy-from Vendor No.":=PurchaseRec."Supplier Code";
        PurchaseHeader.VALIDATE(PurchaseHeader."Buy-from Vendor No.");
        //IF NOT PurchaseHeader.GET(PurchaseHeader."No.") THEN
        PurchaseHeader.INSERT(TRUE);


        PurchaseRecLine.RESET;
        PurchaseRecLine.SETRANGE("Requisition No",PurchaseRec."No.");
        IF PurchaseRecLine.FIND('-') THEN BEGIN
        REPEAT
        //Purchase Lines
        PurchaseLine.RESET;
        PurchaseLine.SETRANGE(PurchaseLine."Document Type",PurchaseLine."Document Type"::Order);
        PurchaseLine.SETRANGE(PurchaseLine."Document No.",PurchaseHeader."No.");
        PurchaseLine.SETRANGE(PurchaseLine."Line No.",PurchaseRecLine."Line No");
        PurchaseLine.SETRANGE(PurchaseLine."Buy-from Vendor No.",PurchaseRec."Supplier Code");
        IF NOT PurchaseLine.FINDFIRST THEN BEGIN
        PurchaseLine.INIT;
        PurchaseLine."Document Type":=PurchaseLine."Document Type"::Order;
        PurchaseLine."Document No.":=PurchaseHeader."No.";
        PurchaseLine."Line No.":=PurchaseRecLine."Line No";//PurchaseLine.VALIDATE(PurchaseLine."No.");
        PurchaseLine."Buy-from Vendor No.":=PurchaseRec."Supplier Code";
        PurchaseLine.Type:=PurchaseRecLine.Type;
        PurchaseLine."No.":=PurchaseRecLine.No;
        PurchaseLine.Description:=PurchaseRecLine.Description;
        PurchaseLine."Unit of Measure":=PurchaseRecLine."Unit of Measure";
        PurchaseLine.Quantity:=PurchaseRecLine.Quantity;
        PurchaseLine."Direct Unit Cost":=PurchaseRecLine."Unit Cost";
        PurchaseLine.VALIDATE(PurchaseLine."Direct Unit Cost");
        PurchaseLine."Location Code":=PurchaseRecLine."Location Code";
        PurchaseLine."Procurement Plan":=PurchaseRecLine."Procurement Plan";
        PurchaseLine."Procurement Plan Item":=PurchaseRecLine."Procurement Plan Item";
        IF NOT PurchaseLine.GET(PurchaseLine."Document Type"::Order,PurchaseHeader."No.",PurchaseRecLine."Line No") THEN
        PurchaseLine.INSERT(TRUE);
        END;
        UNTIL PurchaseRecLine.NEXT = 0;
        //CODEUNIT.RUN(CODEUNIT::"Purch.-Quote to Order",PurchaseHeader);
        END;

        MESSAGE(Text001,PurchaseHeader."No.");


        END;
    end;

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
        IF "Requisition Type"="Requisition Type"::"Purchase Requisition" THEN
        BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("Purchase Req No");
          if "No." = '' then begin
              "No. Series" := PurchSetup."Purchase Req No";
              if NoSeriesMgt.AreRelated(PurchSetup."Purchase Req No", xRec."No.") then
                  "No. Series" := xRec."No.";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Purchase Req No");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
        END;

        IF "Requisition Type"="Requisition Type"::"Store Requisition" THEN
        BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD(PurchSetup."Store Requisition Nos.");
          if "No." = '' then begin
              "No. Series" := PurchSetup."Store Requisition Nos.";
              if NoSeriesMgt.AreRelated(PurchSetup."Store Requisition Nos.", xRec."No.") then
                  "No. Series" := xRec."No.";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."Store Requisition Nos.");
          //NoSeriesMgt.InitSeries(SalesSetup."File Movement Numbers",xRec."File Movement Code",0D,"File Movement Code","No. Series");
        END;


        END;

        "Raised by":=USERID;
        "Date of Use":=TODAY;
        IF UsersRec.GET(USERID) THEN
        BEGIN
        IF Empl.GET(UsersRec."User Employee No.") THEN
        BEGIN
        "Employee Code":=Empl."No.";
        "Employee Name":=Empl."First Name"+' '+Empl."Last Name";
         "Global Dimension 1 Code":=Empl."Global Dimension 1 Code";
         "Global Dimension 2 Code":=Empl."Global Dimension 2 Code";

        "Procurement Plan":=PurchSetup."Effective Procurement Plan";
        END;
        END;

        "Requisition Date":=TODAY;
        "Procurement Plan":=PurchSetup."Effective Procurement Plan";
    end;

    trigger OnModify()
    begin
        //IF Status<>Status::Open THEN
         //ERROR('You cannot modify a document that is already approved or pending approval');
    end;

    trigger OnDelete()
    begin
        IF Status<>Status::Open THEN
        ERROR('You cannot delete a document that is already approved or pending approval');
    end;
}
