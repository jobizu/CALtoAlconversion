report 99099 "ChangeLog Report"
{
    Caption = 'ChangeLog Report';
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Change Log Entry"; "Change Log Entry")
        {
            RequestFilterFields = "Date and Time", "Type of Change", "User ID";
            column(EntryNo_ChangeLogEntry; "Change Log Entry"."Entry No.")
            {
            }
            column(DateandTime_ChangeLogEntry; "Change Log Entry"."Date and Time")
            {
            }
            column(UserID_ChangeLogEntry; "Change Log Entry"."User ID")
            {
            }
            column(TableNo_ChangeLogEntry; "Change Log Entry"."Table No.")
            {
            }
            column(TableCaption_ChangeLogEntry; "Change Log Entry"."Table Caption")
            {
            }
            column(FieldCaption_ChangeLogEntry; "Change Log Entry"."Field Caption")
            {
            }
            column(TypeofChange_ChangeLogEntry; "Change Log Entry"."Type of Change")
            {
            }
            column(OldValue_ChangeLogEntry; "Change Log Entry"."Old Value")
            {
            }
            column(NewValue_ChangeLogEntry; "Change Log Entry"."New Value")
            {
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ChangeLogReport.rdlc';
        }
    }
}
