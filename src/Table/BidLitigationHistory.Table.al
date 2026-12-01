table 70166 "Bid Litigation History"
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
            Caption = 'Entry No.';
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'No.';
        }
        field(4; "Vendor No."; Text[100])
        {
            TableRelation = Vendor;
            Caption = 'Name';
        }
        field(5; "Dispute Matter"; Text[100])
        {
            Caption = 'Dispute Matter';
        }
        field(6; "Other Dispute Party"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Dispute Amount LCY"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Category of Matter"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Litigation,Arbitration,Mediation';
            OptionMembers = " ",Litigation,Arbitration,Mediation;
        }
        field(9; Year; Code[10])
        {
            TableRelation = "Calendar Year Code".Code;
            DataClassification = ToBeClassified;
        }
        field(10; "Award Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Pending verdict,Won,Lost';
            OptionMembers = " ","Pending verdict",Won,Lost;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Entry No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Document Type", "No.", Field5050, "Dispute Amount LCY", Field91, Year)
        {
        }
        fieldgroup(Brick; "Document Type", "No.", Field5050, "Dispute Amount LCY", Year, Field140)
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
