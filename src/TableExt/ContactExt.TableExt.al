tableextension 50060 "Contact Ext" extends Contact
{
    fields
    {
        field(50100; password; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50101; "KRA PIN"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50102; "Tax Compliance Certificate No"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50103; "Director 1 Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50104; "Director 2 Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50105; "Director 3 Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50106; "Group"; Code[100])
        {
            TableRelation = "Stakeholder Group".Code;
            DataClassification = ToBeClassified;
        }
        field(50107; "Sub-Group"; Code[100])
        {
            TableRelation = "Stakeholder Sub-Group".Code where("Stakeholder Group" = field("Group"));
            DataClassification = ToBeClassified;
        }
        field(50108; "Parent Contact ID"; Code[50])
        {
            TableRelation = Contact;
            DataClassification = ToBeClassified;
        }
        field(50109; "Entity Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Organization,Individual';
            OptionMembers = Organization,Individual;
        }
        field(50110; UserVerified; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50111; "ID Number"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50112; "Portal Request"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50113; "onboarded Year"; Code[10])
        {
            TableRelation = "G/L Budget Name".Name;
            DataClassification = ToBeClassified;
        }
        field(50114; RecordType; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' recruitment,procurement';
            OptionMembers = recruitment,procurement;
            Description = '// Amos --> Added this to help distinguish the account creation requests raised from different portals';
        }
    }
}
