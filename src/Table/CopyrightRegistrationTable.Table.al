table 56022 "Copyright Registration Table"
{
    LookupPageId = "Copyright Reg Application List";
    DrillDownPageId = "Copyright Reg Application List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                IF "No." <> xRec."No." THEN BEGIN
                  SalesSetup.GET;
                  NoSeriesMgt.TestManual(SalesSetup."Copyright Registration Nos.");

                  "No. Series" := '';
                END;

                "Customer Type":="Customer Type"::"Copyright Applicant"
            end;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
                  "Search Name" := Name;
            end;
        }
        field(3; "Search Name"; Code[50])
        {
            Caption = 'Search Name';
        }
        field(4; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(5; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(6; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(7; City; Text[30])
        {
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                //PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(8; Contact; Text[50])
        {
            Caption = 'Contact';

            trigger OnValidate()
            begin
                /*IF RMSetup.GET THEN
                  IF RMSetup."Bus. Rel. Code for Customers" <> '' THEN
                    IF (xRec.Contact = '') AND (xRec."Primary Contact No." = '') THEN BEGIN
                      MODIFY;
                      UpdateContFromCust.OnModify(Rec);
                      UpdateContFromCust.InsertNewContactPerson(Rec,FALSE);
                      MODIFY(TRUE);
                    END
                */
            end;
        }
        field(9; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(10; "Telex No."; Text[20])
        {
            Caption = 'Telex No.';
        }
        field(21; "Customer Posting Group"; Code[10])
        {
            TableRelation = "Customer Posting Group";
            Caption = 'Customer Posting Group';
        }
        field(35; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
        }
        field(88; "Gen. Bus. Posting Group"; Code[10])
        {
            TableRelation = "Gen. Business Posting Group";
            Caption = 'Gen. Bus. Posting Group';

            trigger OnValidate()
            begin
                /*IF xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group" THEN
                  IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN
                    VALIDATE("VAT Bus. Posting Group",GenBusPostingGrp."Def. VAT Bus. Posting Group");
                    */
            end;
        }
        field(91; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(92; County; Text[30])
        {
            Caption = 'County';
        }
        field(102; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            Caption = 'E-Mail';
        }
        field(107; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'No. Series';
            Editable = false;
        }
        field(110; "VAT Bus. Posting Group"; Code[10])
        {
            TableRelation = "VAT Business Posting Group";
            Caption = 'VAT Bus. Posting Group';
        }
        field(58000; Type; Option)
        {
            OptionCaption = 'Person,Company';
            OptionMembers = Person,Company;
            Description = 'Person/Company';
        }
        field(58001; "Customer Category"; Code[10])
        {
            TableRelation = "Applicant category setup";
            Caption = 'Applicant Category';
            Description = 'Customer/Author/Publisher/Licensee';
        }
        field(58002; "Customer Type"; Option)
        {
            Caption = 'Applicant Type';
            OptionCaption = 'Customer,Copyright Applicant';
            OptionMembers = Customer,"Copyright Applicant";
            Description = 'Customer/Applicant';
        }
        field(58003; "Company Reg No"; Code[20])
        {
        }
        field(58004; "ID. No."; Code[20])
        {
        }
        field(58005; "P.I.N"; Code[11])
        {

            trigger OnValidate()
            begin
                /*
                IF "P.I.N"<>'' THEN BEGIN
                StrPIN:=COPYSTR("P.I.N",1,11);

                IF STRLEN("P.I.N")<>11 THEN BEGIN
                ERROR('Invalid PIN number. Please enter the correct PIN number.');
                END;
                END;

                mystr:="P.I.N";
                  i := 1;
                  WHILE (mystr[i] IN ['0'..'9']) AND (i<= STRLEN(mystr)) DO
                    i := i+1;

                   j := 1;
                  WHILE (mystr[j] IN ['0'..'9']) AND (j<= STRLEN(mystr)) DO
                    j := j+1;


                      IF (i<>1) AND (i<>11) THEN
                  ERROR('P.I.N Must Start & End with character');
                      {IF j<>11 THEN
                  ERROR('P.I.N Must Start & End with character');}
                  */
            end;
        }
        field(58006; Title; Code[20])
        {
            TableRelation = Salutation.Code;
        }
        field(58007; Status; Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(58008; "Captured by"; Code[30])
        {
        }
        field(58009; Invoiced; Boolean)
        {
        }
        field(58010; "Registration Date"; Date)
        {
        }
        field(58011; "Created By"; Code[30])
        {
        }
        field(58012; "Copyright Title"; Text[100])
        {
        }
        field(58013; "Copyright Work Category"; Code[20])
        {
            TableRelation = "Copyright Works Categories";

            trigger OnValidate()
            begin
                IF CopyrightCategory.GET("Copyright Work Category") THEN
                  "Copyright Category Description":=FORMAT(CopyrightCategory.Description);
            end;
        }
        field(58014; "Copyright Work SubCategory"; Code[20])
        {
            TableRelation = "Copyright Works Sub-Categories".Code where("Category Code" = field("Copyright Work Category"));

            trigger OnValidate()
            begin

                IF CopyrightSubCategory.GET("Copyright Work SubCategory","Copyright Work Category") THEN
                  "Copyright SubCategory Desc":=CopyrightSubCategory.Description;
            end;
        }
        field(58015; "Copyright Category Description"; Text[50])
        {
            Editable = false;
        }
        field(58016; "Copyright SubCategory Desc"; Text[50])
        {
            Editable = false;
        }
        field(58017; "Date of Fixation/Reduction"; Date)
        {
        }
        field(58018; Language; Code[10])
        {
            TableRelation = Language;
        }
        field(58019; "Copyright Work Abstract"; Blob)
        {
        }
        field(58020; "Agent First Name"; Text[50])
        {
            Caption = 'Agent First Name';

            trigger OnValidate()
            begin
                //IF (Surname = UPPERCASE(xRec."First Name")) OR (Surname = '') THEN
                //  Surname := "First Name";
                //"First Name":=UPPERCASE("First Name");
            end;
        }
        field(58021; "Agent Surname"; Code[50])
        {
            Caption = 'Agent Surname';

            trigger OnValidate()
            begin
                //Surname:=UPPERCASE(Surname);
            end;
        }
        field(58022; "Agent Middle Name"; Text[50])
        {
            Caption = 'Agent Middle Name';

            trigger OnValidate()
            begin
                //"Middle Name":=UPPERCASE("Middle Name");
            end;
        }
        field(58023; "Agent Address"; Text[50])
        {
            Caption = 'Agent Address';
        }
        field(58024; "Agent Address 2"; Text[50])
        {
            Caption = 'Agent Address 2';
        }
        field(58025; "Agent City"; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Agent City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(58026; "Agent Contact"; Text[50])
        {
            Caption = 'Agent Contact';
        }
        field(58027; "Agent Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Agent Phone No.';
        }
        field(58028; "Agent ID. No."; Code[20])
        {
        }
        field(58029; "Agent P.I.N"; Code[11])
        {

            trigger OnValidate()
            begin
                /*
                IF "P.I.N"<>'' THEN BEGIN
                StrPIN:=COPYSTR("P.I.N",1,11);

                IF STRLEN("P.I.N")<>11 THEN BEGIN
                ERROR('Invalid PIN number. Please enter the correct PIN number.');
                END;
                END;

                mystr:="P.I.N";
                  i := 1;
                  WHILE (mystr[i] IN ['0'..'9']) AND (i<= STRLEN(mystr)) DO
                    i := i+1;

                   j := 1;
                  WHILE (mystr[j] IN ['0'..'9']) AND (j<= STRLEN(mystr)) DO
                    j := j+1;


                      IF (i<>1) AND (i<>11) THEN
                  ERROR('P.I.N Must Start & End with character');
                      {IF j<>11 THEN
                  ERROR('P.I.N Must Start & End with character');}
                  */
            end;
        }
        field(58030; "Author First Name"; Text[50])
        {
            Caption = 'Author First Name';

            trigger OnValidate()
            begin
                //IF (Surname = UPPERCASE(xRec."First Name")) OR (Surname = '') THEN
                //  Surname := "First Name";
                //"First Name":=UPPERCASE("First Name");
            end;
        }
        field(58031; "Author Surname"; Code[50])
        {
            Caption = 'Author  Surname';

            trigger OnValidate()
            begin
                //Surname:=UPPERCASE(Surname);
            end;
        }
        field(58032; "Author Middle Name"; Text[50])
        {
            Caption = 'Author Middle Name';

            trigger OnValidate()
            begin
                //"Middle Name":=UPPERCASE("Middle Name");
            end;
        }
        field(58033; "Author Postal Address"; Text[50])
        {
            Caption = 'Author Address';
        }
        field(58034; "Author Physical Address"; Text[50])
        {
            Caption = 'Author Address';
        }
        field(58035; "Author City"; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Author City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(58036; "Author Contact"; Text[50])
        {
            Caption = 'Author Contact';
        }
        field(58037; "Author Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Author Phone No.';
        }
        field(58038; "Author ID. No."; Code[20])
        {
        }
        field(58039; "Author P.I.N"; Code[11])
        {
        }
        field(58040; "Prod/Pub Name"; Text[50])
        {
            Caption = 'Prod/Pub Name';
        }
        field(58041; "Prod/Pub ID No/Company Reg No"; Code[30])
        {
            Caption = 'Prod/Pub ID No/Company Reg No';
        }
        field(58042; "Prod/Pub P.I.N"; Code[11])
        {
        }
        field(58043; "Assignment/License Date"; Date)
        {
            Caption = 'Assignment/License Date';
        }
        field(58044; "1st Country of Production"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = '1st Country of Production';
        }
        field(58045; ISBN; Code[20])
        {
            Caption = 'ISBN';
        }
        field(58046; "Production Category"; Option)
        {
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Production Category';
            OptionCaption = 'Self-Produced,Label/Record Company';
            OptionMembers = "Self-Produced","Label/Record Company";

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(58047; "Prod/Pub Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Prod/Pub Phone No.';
        }
        field(58048; "Prod/Pub Email"; Text[80])
        {
        }
        field(58049; "Applicant Account"; Code[50])
        {
            TableRelation = Customer where("Customer Type" = filter(Trade));

            trigger OnValidate()
            begin

                IF Customer.GET("Applicant Account")THEN BEGIN

                  Name:=Customer.Name;
                  Address:=Customer.Address;
                  "Address 2":=Customer."Address 2";
                  City:=Customer.City;
                  Contact:=Customer.Contact;
                  "Phone No.":=Customer."Phone No.";
                  "Telex No.":=Customer."Telex No.";
                  "Customer Posting Group":=Customer."Customer Posting Group";
                  "Country/Region Code":=Customer."Country/Region Code";
                  "Gen. Bus. Posting Group":=Customer."Gen. Bus. Posting Group";
                  County:=Customer.County;
                  "Post Code":=Customer."Post Code";
                  "E-Mail":=Customer."E-Mail";
                  "VAT Bus. Posting Group":=Customer."VAT Bus. Posting Group";
                  Type:=Customer.Type;
                  "Customer Category":=Customer."Customer Category";
                  "Customer Type":=Customer."Customer Type";
                  "Company Reg No":=Customer."Company Reg No";
                  "ID. No.":=Customer."ID. No.";
                  "P.I.N":=Customer."P.I.N";
                  Title:=Customer.Title;
                  "Registration Date":=TODAY;
                  "Captured by":=USERID;
                  "Created By":=USERID;
                  END;
            end;
        }
        field(58050; "Receipt No"; Code[20])
        {
            TableRelation = "Receipts Header1"."No." where(Posted = const(true));

            trigger OnValidate()
            begin
                IF Rcpt.GET("Receipt No") THEN BEGIN
                  Rcpt.CALCFIELDS(Amount);
                  copyrightSetup.GET();
                 IF copyrightSetup."Copyright Amount"<>Rcpt.Amount THEN BEGIN
                   ERROR('Receipt amount should be equal to copyright registration amount');
                   END ELSE BEGIN
                     objCopyright.RESET;
                     objCopyright.SETRANGE(objCopyright."Receipt No", "Receipt No");
                     IF objCopyright.FINDSET THEN BEGIN
                       ERROR('There is another copyright registered with the selected receipt');
                       END ELSE
                       BEGIN
                  "Receipt Amount":=Rcpt.Amount;
                     END;
                      END;
                  END;
            end;
        }
        field(58051; "Receipt Amount"; Decimal)
        {
            Editable = false;
        }
        field(58052; "Payemnt Reference No"; Code[30])
        {
        }
        field(58053; Portal; Boolean)
        {
        }
        field(58056; authorPostCode; Code[20])
        {
            TableRelation = "Post Code".Code;

            trigger OnValidate()
            begin
                PostCode.RESET;
                PostCode.SETRANGE(PostCode.Code, authorPostCode);
                IF PostCode.FINDSET THEN
                "Author City":= PostCode.City;
            end;
        }
        field(69020; "Applicant First Name"; Text[50])
        {
        }
        field(69021; "Applicant Middle Name"; Text[50])
        {
        }
        field(69022; "Applicant Last Name"; Text[50])
        {
        }
        field(69023; "Applicant Physical Location"; Text[250])
        {
        }
        field(69024; "Agent Post Code"; Code[10])
        {
        }
        field(69025; "Agent Email"; Text[50])
        {
        }
        field(69026; "Agent Telephone"; Code[20])
        {
        }
        field(69027; "Author Stage Name"; Text[50])
        {
        }
        field(69028; "Author Full Name"; Text[250])
        {
        }
        field(69029; "Author Telephone"; Text[30])
        {
        }
        field(69030; "Author Email"; Text[100])
        {
        }
        field(69031; "Prod/Pub Telephone"; Text[30])
        {
        }
        field(69032; "Producer Address"; Text[30])
        {
        }
        field(69033; "Producer Post Code"; Code[10])
        {
        }
        field(69034; "Producer City"; Text[30])
        {
        }
        field(69035; CopyrightRegistrationNumber; Text[50])
        {
        }
        field(69036; AgentPhysicalAddress; Text[230])
        {
        }
        field(69037; CopyrightApplicationNo; Text[30])
        {
        }
        field(69038; ApplicationDate; Date)
        {
        }
        field(69039; AuthorId; Code[10])
        {
        }
        field(69040; AuthorFullName; Text[100])
        {
        }
        field(69041; AuthorPhysicalAddress; Text[250])
        {
        }
        field(69042; Submitted; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        SalesSetup: Record "Copyright Setup";
        CommentLine: Record "Comment Line";
        SalesOrderLine: Record "Sales Line";
        CustBankAcc: Record "Customer Bank Account";
        ShipToAddr: Record "Ship-to Address";
        PostCode: Record "Post Code";
        GenBusPostingGrp: Record "Gen. Business Posting Group";
        ShippingAgentService: Record "Shipping Agent Services";
        ItemCrossReference: Record "Item Cross Reference";
        RMSetup: Record "Marketing Setup";
        SalesPrice: Record "Sales Price";
        SalesLineDisc: Record "Sales Line Discount";
        SalesPrepmtPct: Record "Sales Prepayment %";
        ServContract: Record "Service Contract Header";
        ServHeader: Record "Service Header";
        ServiceItem: Record "Service Item";
        PaymentToleranceMgt: Codeunit "Payment Tolerance Management";
        NoSeriesMgt: Codeunit "No. Series";
        MoveEntries: Codeunit MoveEntries;
        UpdateContFromCust: Codeunit "CustCont-Update";
        DimMgt: Codeunit DimensionManagement;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        InsertFromContact: Boolean;
        CopyrightCategory: Record "Copyright Works Categories";
        CopyrightSubCategory: Record "Copyright Works Sub-Categories";
        Customer: Record Customer;
        Text000: Label 'You cannot delete %1 %2 because there is at least one outstanding Sales %3 for this customer.';
        Text002: Label 'Do you wish to create a contact for %1 %2?';
        Text003: Label 'Contact %1 %2 is not related to customer %3 %4.';
        Text004: Label 'post';
        Text005: Label 'create';
        Text006: Label 'You cannot %1 this type of document when Customer %2 is blocked with type %3';
        Text007: Label 'You cannot delete %1 %2 because there is at least one not cancelled Service Contract for this customer.';
        Text008: Label 'Deleting the %1 %2 will cause the %3 to be deleted for the associated Service Items. Do you want to continue?';
        Text009: Label 'Cannot delete customer.';
        Text010: Label 'The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3. Enter another code.';
        Text011: Label 'Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?';
        Text012: Label 'You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.';
        Text013: Label 'You cannot delete %1 %2 because there is at least one outstanding Service %3 for this customer.';
        Text014: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        Text015: Label 'You cannot delete %1 %2 because there is at least one %3 associated to this customer.';
        AllowPaymentToleranceQst: Label 'Do you want to allow payment tolerance for entries that are currently open?';
        RemovePaymentRoleranceQst: Label 'Do you want to remove payment tolerance from entries that are currently open?';
        Rcpt: Record "Receipts Header1";
        Literary: Text;
        Books: Text;
        copyrightSetup: Record "Copyright Setup";
        receiptHeader: Record "Receipts Header1";
        receiptLine: Record "Receipt Lines1";
        objCopyright: Record "Copyright Registration Table";

    procedure AssistEdit(OldCust: Record "Copyright Registration Table"): Boolean
    var
        Cust: Record "Copyright Registration Table";
    begin
        WITH Cust DO BEGIN
          Cust := Rec;
          SalesSetup.GET;
          SalesSetup.TESTFIELD("Copyright Registration Nos.");
          IF NoSeriesMgt.LookupRelatedNoSeries(SalesSetup."Copyright Registration Nos.", OldCust."No. Series", "No. Series") THEN BEGIN
            "No." := NoSeriesMgt.GetNextNo("No. Series");
            Rec := Cust;
            EXIT(TRUE);
          END;
        END;
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::Customer,"No.",FieldNumber,ShortcutDimCode);
        MODIFY;
    end;

    procedure ShowContact()
    var
        ContBusRel: Record "Contact Business Relation";
        Cont: Record Contact;
    begin
        /*IF "No." = '' THEN
          EXIT;

        ContBusRel.SETCURRENTKEY("Link to Table","No.");
        ContBusRel.SETRANGE("Link to Table",ContBusRel."Link to Table"::Customer);
        ContBusRel.SETRANGE("No.","No.");
        IF NOT ContBusRel.FINDFIRST THEN BEGIN
          IF NOT CONFIRM(Text002,FALSE,TABLECAPTION,"No.") THEN
            EXIT;
          UpdateContFromCust.InsertNewContact(Rec,FALSE);
          ContBusRel.FINDFIRST;
        END;
        COMMIT;

        Cont.SETCURRENTKEY("Company Name","Company No.",Type,Name);
        Cont.SETRANGE("Company No.",ContBusRel."Contact No.");
        PAGE.RUN(PAGE::"Contact List",Cont);
        */
    end;

    procedure SetInsertFromContact(FromContact: Boolean)
    begin
        InsertFromContact := FromContact;
    end;

    procedure CheckBlockedCustOnDocs(Cust2: Record Customer; DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; Shipment: Boolean; Transaction: Boolean)
    begin
        WITH Cust2 DO BEGIN
          IF ((Blocked = Blocked::All) OR
              ((Blocked = Blocked::Invoice) AND (DocType IN [DocType::Quote,DocType::Order,DocType::Invoice,DocType::"Blanket Order"])) OR
              ((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::"Blanket Order"]) AND
               (NOT Transaction)) OR
              ((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::Invoice,DocType::"Blanket Order"]) AND
               Shipment AND Transaction))
          THEN
            CustBlockedErrorMessage(Cust2,Transaction);
        END;
    end;

    procedure CheckBlockedCustOnJnls(Cust2: Record Customer; DocType: Option " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund; Transaction: Boolean)
    begin
        WITH Cust2 DO BEGIN
          IF (Blocked = Blocked::All) OR
             ((Blocked = Blocked::Invoice) AND (DocType IN [DocType::Invoice,DocType::" "]))
          THEN
            CustBlockedErrorMessage(Cust2,Transaction)
        END;
    end;

    procedure CustBlockedErrorMessage(Cust2: Record Customer; Transaction: Boolean)
    var
        "Action": Text[30];
    begin
        IF Transaction THEN
          Action := Text004
        ELSE
          Action := Text005;
        ERROR(Text006,Action,Cust2."No.",Cust2.Blocked);
    end;

    procedure DisplayMap()
    var
        MapPoint: Record "Online Map Setup";
        MapMgt: Codeunit "Online Map Management";
    begin
        IF MapPoint.FINDFIRST THEN
          MapMgt.MakeSelection(DATABASE::Customer,GETPOSITION)
        ELSE
          MESSAGE(Text014);
    end;

    procedure SetStyle(): Text
    begin
        /*IF CalcAvailableCredit < 0 THEN
          EXIT('Unfavorable');
        EXIT('');
        */
    end;

    procedure HasValidDDMandate(Date: Date): Boolean
    var
        SEPADirectDebitMandate: Record "SEPA Direct Debit Mandate";
    begin
        EXIT(SEPADirectDebitMandate.GetDefaultMandate("No.",Date) <> '');
    end;

    procedure CreateAndShowNewInvoice()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader.SETRANGE("Sell-to Customer No.","No.");
        SalesHeader.INSERT(TRUE);
        COMMIT;
        //PAGE.RUNMODAL(PAGE::"",SalesHeader)
    end;

    procedure CreateAndShowNewCreditMemo()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader."Document Type" := SalesHeader."Document Type"::"Credit Memo";
        SalesHeader.SETRANGE("Sell-to Customer No.","No.");
        SalesHeader.INSERT(TRUE);
        COMMIT;
        //PAGE.RUNMODAL(PAGE::"Mini Sales Credit Memo",SalesHeader)
    end;

    procedure CreateAndShowNewQuote()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader."Document Type" := SalesHeader."Document Type"::Quote;
        SalesHeader.SETRANGE("Sell-to Customer No.","No.");
        SalesHeader.INSERT(TRUE);
        COMMIT;
        //PAGE.RUNMODAL(PAGE:://"Mini Sales Quote",SalesHeader)
    end;

    local procedure UpdatePaymentTolerance(UseDialog: Boolean)
    begin
        /*IF "Block Payment Tolerance" THEN BEGIN
          IF UseDialog THEN
            IF NOT CONFIRM(RemovePaymentRoleranceQst,FALSE) THEN
              EXIT;
          PaymentToleranceMgt.DelTolCustLedgEntry(Rec);
        /  IF UseDialog THEN
            IF NOT CONFIRM(AllowPaymentToleranceQst,FALSE) THEN
              EXIT;
          PaymentToleranceMgt.CalcTolCustLedgEntry(Rec);
        END;
        */
    end;

    procedure GetBillToCustomerNo(): Code[20]
    begin
        /*IF "Bill-to Customer No." <> '' THEN
          EXIT("Bill-to Customer No.");
        EXIT("No.");
        */
    end;

    trigger OnInsert()
    begin
        SalesSetup.GET();
         IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := SalesSetup."Copyright Registration Nos.";
              if NoSeriesMgt.AreRelated(SalesSetup."Copyright Registration Nos.", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(SalesSetup."Copyright Registration Nos.");

        "Created By":=USERID;
    end;
}
