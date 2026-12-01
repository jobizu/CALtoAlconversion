tableextension 50049 "Jobs Setup Ext" extends "Jobs Setup"
{
    fields
    {
        field(50000; "Current Year Budget Start Date"; Date)
        {

            trigger OnValidate()
            begin
                //Ushindi
                "Current Year Budget End Date":=CALCDATE('12M-1D',"Current Year Budget Start Date");
                //Ushindi
            end;
        }
        field(50001; "Current Year Budget End Date"; Date)
        {
        }
        field(50002; "Default Jobs Dimension"; Code[20])
        {
            TableRelation = Dimension;
        }
        field(65001; "Budget Plan Nos"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
            Caption = 'Budget Plan Nos';
        }
        field(65002; "Billable Nos"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
    }
}
