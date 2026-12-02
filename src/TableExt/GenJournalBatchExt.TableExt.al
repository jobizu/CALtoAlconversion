tableextension 50035 "Gen. Journal Batch Ext" extends "Gen. Journal Batch"
{
    fields
    {
        field(50000; "User ID"; Code[50])
        {
            TableRelation = User;
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'User ID';

            trigger OnValidate()
            var
                LoginMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.ValidateUserID("User ID");
            end;

            trigger OnLookup()
            var
                LoginMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.LookupUserID("User ID");
            end;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
}
