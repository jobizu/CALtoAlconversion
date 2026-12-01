table 70159 "Bid Key Staff"
{
    Caption = 'IFS Key Staff';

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
            Caption = 'Response No';
        }
        field(3; "Staff No."; Code[40])
        {
            DataClassification = ToBeClassified;
            Caption = 'Staff No.';
        }
        field(4; "Staff Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Nationality; Code[50])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Caption = 'Country/Region Code';
        }
        field(6; "Proposed Project Role ID"; Code[50])
        {
            TableRelation = "Project Role Code"."Project Role Code";
            DataClassification = ToBeClassified;
            Description = 'This is the role of each staff on the Project. The system shall apply a filter on the IFS Key Staff Table, for the relevant IFS No, Staff Category, before the user can select the designation (Mapped to Project Role Field)';
        }
        field(7; "Required Project Role"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Staff Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Management/Executive Staff,Technical Staff,Consultant,Project Mgt Staff,Site/Delivery Staff,Support Staff,Other';
            OptionMembers = " ","Management/Executive Staff","Technical Staff",Consultant,"Project Mgt Staff","Site/Delivery Staff","Support Staff",Other;
        }
        field(9; Profession; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Date of Birth"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Years with Firm"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            DataClassification = ToBeClassified;
            Caption = 'Phone No.';
        }
        field(13; "E-Mail"; Text[80])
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
        field(14; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(15; "Entry No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Staff No.", "Entry No.")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}
