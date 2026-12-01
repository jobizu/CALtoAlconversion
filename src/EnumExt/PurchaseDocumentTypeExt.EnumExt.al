// Option values that were added to the standard "Document Type" option of
// Purchase Header / Purchase Line (table 38/39) in the C/AL database.
// C/AL ordinals: Store Requisition = 6, Purchase Requisition = 7, IEC Materials = 13.
// Extension enum values must use IDs from the app's ID range, so existing data
// must be remapped during data upgrade (6 -> 50000, 7 -> 50001, 13 -> 50002).
enumextension 50000 "Purchase Document Type Ext" extends "Purchase Document Type"
{
    value(50000; "Store Requisition")
    {
        Caption = 'Store Requisition';
    }
    value(50001; "Purchase Requisition")
    {
        Caption = 'Purchase Requisition';
    }
    value(50002; "IEC Materials")
    {
        Caption = 'IEC Materials';
    }
}
