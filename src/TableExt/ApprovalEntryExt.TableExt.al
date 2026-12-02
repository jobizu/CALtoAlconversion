tableextension 50093 "Approval Entry Ext" extends "Approval Entry"
{
    fields
    {
        field(50000; "Original Approver ID"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(50001; "From Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(50002; "To Date"; Date)
        {
            DataClassification = CustomerContent;
        }
    }
}
