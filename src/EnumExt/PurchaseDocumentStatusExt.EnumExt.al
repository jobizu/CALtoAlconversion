// Option value that was added to the standard Status option of Purchase Header (table 38)
// in the C/AL database. C/AL ordinal: In Progress = 4.
// Existing data must be remapped during data upgrade (4 -> 50000).
enumextension 50001 "Purchase Document Status Ext" extends "Purchase Document Status"
{
    value(50000; "In Progress")
    {
        Caption = 'In Progress';
    }
}
