tableextension 50059 "Job Planning Line Ext" extends "Job Planning Line"
{
    fields
    {
        field(65001; "Budget Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Original,Revised,Suplementary';
            OptionMembers = Original,Revised,Suplementary;
            Description = 'Added for Project Procurement Plan';
        }
        field(65002; "Job Budget Templates"; Code[100])
        {
            TableRelation = "Job Budget Templates";
            DataClassification = ToBeClassified;
            Description = 'Added for Project Procurement Plan';
        }
    }
}
