table 70084 "Request For Information"
{
    Caption = 'Request For Information';

    fields
    {
        field(1; Code; Code[22])
        {
            Description = 'Link to  No Series on the E-Procurement Setup Table (Different No. Series shall be defined for different Request for Information e.g. IFP,EOI';
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Tender Summary"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Primary Target Vendor Cluster"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Suppliers,Consultants,Contractors,Suppliers consultants contractors';
            OptionMembers = " ",Suppliers,Consultants,Contractors,"Suppliers consultants contractors";
            Description = 'This is used for categorization of the prequalifications since the different supplier clusters may have different sets of unique requirements. NB: We separate Contractors because of the dedicated Contractors Portal used during Project execution';
        }
        field(6; "Document Date"; Date)
        {
        }
        field(7; "External Document No"; Code[50])
        {
            DataClassification = ToBeClassified;
            Description = 'For external references such as Memo etc';
        }
        field(8; "Period Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Indicate the Prequalification Start Date (To define period of prequalification of the vendor)';
        }
        field(9; "Period End Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'Indicate the Prequalification End Date (To define period of prequalification of the vendor)';
        }
        field(10; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = true;
        }
        field(11; Name; Text[100])
        {
            Caption = 'Name';
            Description = 'Used to record submission details of the Procuring entity such as Name, Office, Address etc';
        }
        field(12; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(13; Address; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Address';
        }
        field(14; "Address 2"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Address 2';
        }
        field(15; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",County,"Country/Region Code");
            end;
        }
        field(16; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",County,"Country/Region Code");
            end;
        }
        field(17; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Caption = 'Country/Region Code';

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City,"Post Code",County,"Country/Region Code",xRec."Country/Region Code");
            end;
        }
        field(18; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            DataClassification = ToBeClassified;
            Caption = 'Phone No.';

            trigger OnValidate()
            var
                Char: DotNet "System.Char";
                i: Integer;
            begin
                FOR i := 1 TO STRLEN("Phone No.") DO
                  IF Char.IsLetter("Phone No."[i]) THEN
                    ERROR(PhoneNoCannotContainLettersErr);
            end;
        }
        field(19; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            DataClassification = ToBeClassified;
            Caption = 'Email';
            Description = 'Copy default Procurement Email from E-Procurement Setup Table';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(20; "Tender Box Location Code"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Tender Box Location Code';
        }
        field(21; "Prequalification Charge Code"; Code[30])
        {
            TableRelation = "Bid Charges Schedule".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Prequalification Charges Schedule Table. Used to define all charges that a potential vendor/bidder should pay in advance before submission of the IFP. It should be defaulted from the E-Procurement Setup Table';

            trigger OnValidate()
            begin
                RFIfee.RESET;
                RFIfee.SETRANGE(Code,"Prequalification Charge Code");
                IF RFIfee.FINDSET THEN BEGIN
                  "Charge Amount (LCY)":=RFIfee.Amount
                  END;
            end;
        }
        field(22; Published; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'To determine IFPs that have been published to the E-Procurement portal';
        }
        field(23; "Created by"; Code[50])
        {
        }
        field(24; "Submission Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'To determine earliest Date when potential bidders can submit their prequalification proposals';
        }
        field(25; "Submission Start Time"; Time)
        {
            DataClassification = ToBeClassified;
            Description = 'To determine earliest Time when potential bidders can submit their prequalification proposals';
        }
        field(26; "Submission End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Submission End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "No. of Submission"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("RFI Response" where("RFI Document No." = field(Code)));
            Description = 'Calcfield that counts the total number of submissions made against a specific IFP';
            Editable = false;
        }
        field(29; "Enforce Mandatory E-Receipt"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'When this is enforced, the system will require that all IFP receipts are processed on the system in advance, and each submission will only proceed once the user has selected a valid E-Receipt No. If not enforced, the user shall be allowed to put the payment reference only, which shall be validated later on by Back-office operations';
        }
        field(30; "Procurement Document Template"; Code[10])
        {
            TableRelation = "Procurement Document Template"."Template ID";
            DataClassification = ToBeClassified;
        }
        field(31; "Display Scoring Criteria Vendo"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'When this is enabled for the IFP, the selected Scoring Criteria shall be available in the portal based on the selected scoring template. The default Display Scoring Criteria to Vendors field in the E-Procurement Setup shall generally be inherited for all IFPs and other Solicitation Types';
        }
        field(32; "RFI Scoring Template"; Code[10])
        {
            TableRelation = "Bid Scoring Template";
            DataClassification = ToBeClassified;
        }
        field(33; "Created Date/Time"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Summarized Terms & Conditions"; Text[250])
        {
            DataClassification = ToBeClassified;
            Description = 'BLOB field that shall include T&C applicable to the IFP.';
        }
        field(35; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(36; "Global Dimension 1 Code"; Code[20])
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
        field(37; "Global Dimension 2 Code"; Code[20])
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
        field(38; "Global Dimension 3 Code"; Code[20])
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
        field(39; County; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(40; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Invitation For Registration,EOI Invitation';
            OptionMembers = " ","Invitation For Prequalification","EOI Invitation";
        }
        field(41; "Assigned Procurement Officer"; Code[20])
        {
            TableRelation = "Salesperson/Purchaser".Code where("Role Type" = const("Procurement Officer"));
            DataClassification = ToBeClassified;
        }
        field(42; "Procurement Type"; Code[30])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(43; "Solicitation Type"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(44; Region; Code[30])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Region));
            DataClassification = ToBeClassified;
        }
        field(45; "Charge Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(46; "Charge Bank Code"; Code[20])
        {
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Bank.RESET;
                Bank.SETRANGE("No.","Charge Bank Code");
                IF Bank.FINDSET THEN BEGIN
                  "Bank Name":=Bank.Name;
                  "Account Holder Name":=Bank.Name;
                  "Charge Bank Branch":=Bank."Bank Branch Name";
                  "Charge Bank A/C No":=Bank."Bank Account No.";
                  END;
            end;
        }
        field(47; "Bank Name"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(48; "Account Holder Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(49; "Charge Bank Branch"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50; "Charge Bank A/C No"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(51; "Date/Time Published"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(52; "RFI Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Published,Submissions Closed,Canceled,Evaluation Stage,Closed';
            OptionMembers = Draft,Published,"Submissions Closed",Canceled,"Evaluation Stage",Closed;
        }
        field(53; "Evaluation Committee"; Code[10])
        {
            TableRelation = "IFS Tender Committee"."Document No.";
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
        field(481; Constituency; Code[50])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // ResponsibilityCenter.RESET;
                // ResponsibilityCenter.SETRANGE(Code,Constituency);
                // IF ResponsibilityCenter.FINDSET THEN
                //  "Constituency description":=ResponsibilityCenter.Name;
            end;
        }
        field(5796; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
        }
        field(5797; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Main IFP,Sub IFP';
            OptionMembers = "Main IFP","Sub IFP";
        }
        field(5798; "Linked to IFP No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5799; "Responsibility Center descr"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5800; "Constituency description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70000; "Opening Committee"; Code[10])
        {
            TableRelation = "IFS Tender Committee"."Document No.";
            DataClassification = ToBeClassified;
        }
        field(70001; "Applicable to All Regions"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Single Location,All Location';
            OptionMembers = " ","Single Location","All Location";

            trigger OnValidate()
            begin
                // //IF CONFIRM('Are you Sure To apply to all Regions?')=TRUE THEN
                // IF "Applicable to All Regions"="Applicable to All Regions"::"All Location" THEN BEGIN
                //
                // RFIResp.RESET;
                // RFIResp.SETRANGE("Document No",Code);
                // IF RFIResp.FINDSET THEN
                //  RFIResp.DELETEALL;
                // RFIPrequalificationCategory.RESET;
                // RFIPrequalificationCategory.SETRANGE("Document No",Code);
                // IF RFIPrequalificationCategory.FINDSET THEN BEGIN
                //  REPEAT
                //    ResponsibilityCenter.RESET;
                //    ResponsibilityCenter.SETRANGE("Operating Unit Type",ResponsibilityCenter."Operating Unit Type"::Region);
                //    IF ResponsibilityCenter.FINDSET THEN BEGIN
                //       REPEAT
                //       // RFIPrequalificationCategory.TESTFIELD("Prequalification Category ID");
                //        RFIResp.INIT;
                //        RFIResp."Document Type":=RFIPrequalificationCategory."Document Type";
                //        RFIResp."Document No":=RFIPrequalificationCategory."Document No";
                //        RFIResp."Procurement Category":=RFIPrequalificationCategory."Prequalification Category ID";
                //        RFIResp."Operating Unit Type":=RFIResp."Operating Unit Type"::Region;
                //        RFIResp."Entry No":=RFIResp."Entry No"+100;
                //        RFIResp."Responsibility Center ID":=ResponsibilityCenter.Code;
                //        RFIResp.Description:=ResponsibilityCenter.Name;
                //        RFIResp.INSERT:=TRUE;
                //        UNTIL ResponsibilityCenter.NEXT=0;
                //      END;
                //    UNTIL RFIPrequalificationCategory.NEXT=0;
                //  END;
                //  //MESSAGE('Applied Successfully');
                // END;
                // IF "Applicable to All Regions"="Applicable to All Regions"::"Single Location" THEN BEGIN
                //   TESTFIELD("Responsibility Centre");
                // RFIResp.RESET;
                // RFIResp.SETRANGE("Document No",Code);
                // IF RFIResp.FINDSET THEN
                //  RFIResp.DELETEALL;
                // RFIPrequalificationCategory.RESET;
                // RFIPrequalificationCategory.SETRANGE("Document No",Code);
                // IF RFIPrequalificationCategory.FINDSET THEN BEGIN
                //    REPEAT
                //    //RFIPrequalificationCategory.TESTFIELD("Prequalification Category ID");
                //        RFIResp.INIT;
                //        RFIResp."Document Type":=RFIPrequalificationCategory."Document Type";
                //        RFIResp."Document No":=RFIPrequalificationCategory."Document No";
                //        RFIResp."Procurement Category":=RFIPrequalificationCategory."Prequalification Category ID";
                //        RFIResp."Operating Unit Type":=RFIResp."Operating Unit Type"::Region;
                //        RFIResp."Entry No":=RFIResp."Entry No"+100;
                //        RFIResp."Responsibility Center ID":="Responsibility Centre";
                //        RFIResp.Description:="Responsibility Center descr";
                //        RFIResp.INSERT:=TRUE;
                //    UNTIL RFIPrequalificationCategory.NEXT=0;
                //  END;
                //  IF "Applicable to All Regions"="Applicable to All Regions"::" " THEN BEGIN
                //      RFIResp.RESET;
                //      RFIResp.SETRANGE("Document No",Code);
                //      IF RFIResp.FINDSET THEN
                //        RFIResp.DELETEALL;
                //      MODIFY(TRUE);
                //          END;
                // // MESSAGE('Applied Successfully');
                //
                //
                //  END;
            end;
        }
        field(70002; "Registration Period"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(70003; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Draft,Submitted,Evaluation,Closed,Cancelled,Opened';
            OptionMembers = Draft,Submitted,Evaluation,Closed,Cancelled,Opened;
        }
        field(70004; "Invitation Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(70005; "Invitation Opening Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(70006; "Procurement Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction,Public Private Partnership';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction","Public Private Partnership";
        }
        field(70007; "Invitation for Supply No."; Code[50])
        {
            TableRelation = "Standard Purchase Code".Code where("Procurement Method" = field("Procurement Method"), "Invitation Notice Type" = const("Two Stage Tender"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // StandardPurchaseCode.RESET;
                // StandardPurchaseCode.SETRANGE(Code,"Invitation for Supply No.");
                // IF StandardPurchaseCode.FINDSET THEN
                //  "Tender Name":=StandardPurchaseCode."Tender Name";
                //  Description:='Expression of Interest for '+StandardPurchaseCode."Tender Name";
                //  "Tender Summary":='Expression of Interest for '+StandardPurchaseCode."Tender Name";
            end;
        }
        field(70008; "Tender Name"; Text[2000])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Document Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Status, Field2, Description)
        {
        }
    }

    var
        Empl: Record Employee;
        PurchSetup: Record "Procurement Setup";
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
        PostCode: Record "Post Code";
        PhoneNoCannotContainLettersErr: Label 'You cannot enter letters in this field.';
        Bank: Record "Bank Account";
        DimMgt: Codeunit DimensionManagement;
        CompanyInfo: Record "Company Information";
        RFIfee: Record "Bid Charges Schedule";

    procedure PurchLinesExist(): Boolean
    begin
        PurchLine.RESET;
        //PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Requisition No",Code);
        EXIT(PurchLine.FINDFIRST);
    end;

    procedure QuantityExist(): Boolean
    begin
        PurchLine.RESET;
        PurchLine.SETRANGE("Requisition No",Code);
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
        PurchLine.SETRANGE("Requisition No",Code);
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

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet2(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Document Type",Code),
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

         IF "Document Type"="Document Type"::"Invitation For Prequalification" THEN BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("IFP Nos.");
          if Code = '' then begin
              "No. Series" := PurchSetup."IFP Nos.";
              if NoSeriesMgt.AreRelated(PurchSetup."IFP Nos.", xRec.Code) then
                  "No. Series" := xRec.Code;
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."IFP Nos.");
          END ELSE BEGIN
          PurchSetup.GET;
          PurchSetup.TESTFIELD("EOI No. Series");
          if Code = '' then begin
              "No. Series" := PurchSetup."EOI No. Series";
              if NoSeriesMgt.AreRelated(PurchSetup."EOI No. Series", xRec.Code) then
                  "No. Series" := xRec.Code;
              Code := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(PurchSetup."EOI No. Series");
            END;
        END;


        "Created by":=USERID;
        "Created Date/Time":=CURRENTDATETIME;

        //Company info Details
        CompanyInfo.GET;
        Name:=CompanyInfo.Name;
        Address:=CompanyInfo.Address;
        "Address 2":=CompanyInfo."Address 2";
        "Post Code":=CompanyInfo."Post Code";
        City:=CompanyInfo.City;
        "Country/Region Code":=CompanyInfo."Country/Region Code";
        "Phone No.":=CompanyInfo."Phone No.";
        "E-Mail":=CompanyInfo."E-Mail";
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
