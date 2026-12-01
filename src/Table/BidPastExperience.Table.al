table 70162 "Bid Past Experience"
{
    Caption = 'Contact';

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(2; "No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
            Caption = 'No.';
        }
        field(3; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(4; "Vendor No."; Code[30])
        {
            TableRelation = Vendor;
            Caption = 'Vendor No.';
        }
        field(5; "Client Name"; Code[100])
        {
            Caption = 'Search Name';
        }
        field(6; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(7; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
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
        field(8; "Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(10; "Nationality ID"; Code[10])
        {
        }
        field(11; "Citizenship Type"; Option)
        {
            TableRelation = Territory;
            Caption = 'Citizenship Type';
            OptionCaption = ',Birth,Naturalization,Registration';
            OptionMembers = " ",Birth,Naturalization,Registration;
        }
        field(12; "Date of Birth"; Date)
        {
        }
        field(13; "Entity Ownership %"; Decimal)
        {
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(14; "Share Types"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'ORDINARY,PREFERENCE,OTHER';
            OptionMembers = ORDINARY,PREFERENCE,OTHER;
        }
        field(15; "No. of Shares"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Nominal Value/Share"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Total Nominal Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Ownership Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Caption = 'Country/Region Code';
        }
        field(20; "Post Code"; Code[20])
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
        field(21; County; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(22; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            DataClassification = ToBeClassified;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(23; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "No. Series"; Code[10])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(25; "Primary Contact Person"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Primary Contact Designation"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Primary Contact Tel"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Primary Contact Email"; Text[80])
        {
            DataClassification = ToBeClassified;

            trigger OnLookup()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("Primary Contact Email");
            end;
        }
        field(29; "Assignment/Project Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Project Scope Summary"; Text[250])
        {
            DataClassification = ToBeClassified;
            Description = 'Scope of Goods/Works/Services Offered';
        }
        field(31; "Delivery Location"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Contract Ref No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Assignment Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Assignment End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Assignment Value LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(36; "Assignment Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Ongoing,Completed,Cancelled';
            OptionMembers = " ",Ongoing,Completed,Cancelled;
        }
        field(37; "Project Completion % (Value)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(38; "Project Completion % (Work)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Project Completion % (Work Done)';
            Description = 'Project Completion % (Work Done)';
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Document Type", "No.", Field5050, City, Field91, "Phone No.")
        {
        }
        fieldgroup(Brick; "Document Type", "No.", Field5050, City, "Phone No.", Field140)
        {
        }
    }

    var
        CannotDeleteWithOpenTasksErr: Label 'You cannot delete contact %1 because there are one or more tasks open.';
        Text001: Label 'You cannot delete the %2 record of the %1 because the contact is assigned one or more unlogged segments.';
        Text002: Label 'You cannot delete the %2 record of the %1 because one or more opportunities are in not started or progress.';
        Text003: Label '%1 cannot be changed because one or more interaction log entries are linked to the contact.';
        CannotChangeWithOpenTasksErr: Label '%1 cannot be changed because one or more tasks are linked to the contact.';
        Text006: Label '%1 cannot be changed because one or more opportunities are linked to the contact.';
        Text007: Label '%1 cannot be changed because there are one or more related people linked to the contact.';
        RelatedRecordIsCreatedMsg: Label 'The %1 record has been created.';
        Text010: Label 'The %2 record of the %1 is not linked with any other table.';
        RMSetup: Record "Marketing Setup";
        Salesperson: Record "Salesperson/Purchaser";
        PostCode: Record "Post Code";
        DuplMgt: Codeunit DuplicateManagement;
        NoSeriesMgt: Codeunit "No. Series";
        UpdateCustVendBank: Codeunit "CustVendBank-Update";
        CampaignMgt: Codeunit "Campaign Target Group Mgt";
        ContChanged: Boolean;
        SkipDefaults: Boolean;
        Text012: Label 'You cannot change %1 because one or more unlogged segments are assigned to the contact.';
        Text019: Label 'The %2 record of the %1 already has the %3 with %4 %5.';
        CreateCustomerFromContactQst: Label 'Do you want to create a contact as a customer using a customer template?';
        Text021: Label 'You have to set up formal and informal salutation formulas in %1  language for the %2 contact.';
        Text022: Label 'The creation of the customer has been aborted.';
        Text033: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        SelectContactErr: Label 'You must select an existing contact.';
        AlreadyExistErr: Label '%1 %2 already has a %3 with %4 %5.';
        HideValidationDialog: Boolean;
        PrivacyBlockedPostErr: Label 'You cannot post this type of document because contact %1 is blocked due to privacy.';
        PrivacyBlockedCreateErr: Label 'You cannot create this type of document because contact %1 is blocked due to privacy.';
        PrivacyBlockedGenericErr: Label 'You cannot use contact %1 because they are marked as blocked due to privacy.';
        ParentalConsentReceivedErr: Label 'Privacy Blocked cannot be cleared until Parental Consent Received is set to true for minor contact %1.';
        ProfileForMinorErr: Label 'You cannot use profiles for contacts marked as Minor.';

    trigger OnDelete()
    var
        Task: Record "To-do";
        SegLine: Record "Segment Line";
        ContIndustGrp: Record "Contact Industry Group";
        ContactWebSource: Record "Contact Web Source";
        ContJobResp: Record "Contact Job Responsibility";
        ContMailingGrp: Record "Contact Mailing Group";
        ContProfileAnswer: Record "Contact Profile Answer";
        RMCommentLine: Record "Rlshp. Mgt. Comment Line";
        ContAltAddr: Record "Contact Alt. Address";
        ContAltAddrDateRange: Record "Contact Alt. Addr. Date Range";
        InteractLogEntry: Record "Interaction Log Entry";
        Opp: Record Opportunity;
        Cont: Record Contact;
        ContBusRel: Record "Contact Business Relation";
        IntrastatSetup: Record "Intrastat Setup";
        CampaignTargetGrMgt: Codeunit "Campaign Target Group Mgt";
        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
    begin
    end;
}
