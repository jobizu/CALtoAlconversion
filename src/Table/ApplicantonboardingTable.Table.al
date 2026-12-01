table 56024 "Applicant onboarding Table"
{

    fields
    {
        field(1; "No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF "No."<>xRec."No." THEN
                     NoSeriesMgt.TestManual(CopyrightSetup."Applicant Nos");
            end;
        }
        field(2; "Applicant Category"; Option)
        {
            OptionCaption = 'Individuals,Company';
            OptionMembers = Individuals,Company;
        }
        field(3; "Applicant Name"; Text[60])
        {
        }
        field(4; "Phone No"; Text[30])
        {
        }
        field(5; "E-Mail"; Text[30])
        {
        }
        field(6; "ID/Passport No"; Code[30])
        {
        }
        field(7; "P.I.N"; Code[20])
        {
        }
        field(8; "Company Registration No"; Code[20])
        {
        }
        field(9; "Date Created"; Date)
        {
            Editable = false;
        }
        field(10; "Time Created"; Time)
        {
            Editable = false;
        }
        field(11; "Created By"; Code[22])
        {
            Editable = false;
        }
        field(12; "No. Series"; Code[10])
        {
        }
        field(13; "Search Name"; Code[50])
        {
            Caption = 'Search Name';
        }
        field(14; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(15; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(16; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(17; City; Text[30])
        {
            Enabled = false;
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                //PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(18; Contact; Text[50])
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
        field(19; "Telex No."; Text[20])
        {
            Caption = 'Telex No.';
        }
        field(20; "Customer Posting Group"; Code[10])
        {
            InitValue = 'COPYRIGHT';
            TableRelation = "Customer Posting Group";
            Caption = 'Customer Posting Group';
        }
        field(21; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
        }
        field(22; "Gen. Bus. Posting Group"; Code[10])
        {
            InitValue = 'COPYRIGHT';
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
        field(23; "Post Code"; Code[20])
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
        field(24; County; Text[30])
        {
            Caption = 'County';
        }
        field(25; "VAT Bus. Posting Group"; Code[10])
        {
            TableRelation = "VAT Business Posting Group";
            Caption = 'VAT Bus. Posting Group';
        }
        field(26; Type; Option)
        {
            OptionCaption = 'Person,Company';
            OptionMembers = Person,Company;
            Description = 'Person/Company';
        }
        field(27; "Customer Category"; Option)
        {
            Caption = 'Applicant Category';
            OptionCaption = ',Author,Producer/Publisher,Licensee/Assignee';
            OptionMembers = " ",Author,"Producer/Publisher","Licensee/Assignee";
            Description = 'Customer/Author/Publisher/Licensee';
        }
        field(28; "Customer Type"; Option)
        {
            Caption = 'Applicant Type';
            OptionCaption = 'Customer,Copyright Applicant';
            OptionMembers = Customer,"Copyright Applicant";
            Description = 'Customer/Applicant';
        }
        field(29; Title; Code[20])
        {
            TableRelation = Salutation.Code;
        }
        field(30; Status; Option)
        {
            OptionCaption = 'Open,Pending,Approved';
            OptionMembers = Open,Pending,Approved;
        }
        field(31; "Captured by"; Code[30])
        {
        }
        field(32; Created; Boolean)
        {
        }
        field(33; "Registration Date"; Date)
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
        NoSeriesMgt: Codeunit "No. Series";
        CopyrightSetup: Record "Copyright Setup";
        SalesSetup: Record "Sales & Receivables Setup";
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
        MoveEntries: Codeunit MoveEntries;
        UpdateContFromCust: Codeunit "CustCont-Update";
        DimMgt: Codeunit DimensionManagement;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        InsertFromContact: Boolean;
        Individuals: Label 'Individuals';

    trigger OnInsert()
    begin
        CopyrightSetup.GET();

         IF "No."='' THEN
          if "No." = '' then begin
              "No. Series" := CopyrightSetup."Applicant Nos";
              if NoSeriesMgt.AreRelated(CopyrightSetup."Applicant Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              "No." := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(CopyrightSetup."Applicant Nos");
         "Created By":=USERID;
         "Date Created":=TODAY;
         "Time Created":=TIME;
    end;

    trigger OnModify()
    begin
         TESTFIELD("Applicant Name");
         IF ("Applicant Category"  = "Applicant Category"::Individuals) THEN BEGIN
           TESTFIELD("ID/Passport No");

         END;
        IF ("Applicant Category"  = "Applicant Category"::Company) THEN BEGIN
           TESTFIELD("Company Registration No");
            TESTFIELD("P.I.N");
         END;
         //Machira
    end;
}
