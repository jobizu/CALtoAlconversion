tableextension 50046 "Sales & Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Receivable Payment Posting"; Option)
        {
            OptionMembers = Direct,Batch;
        }
        field(50001; "Receivable Batch Account"; Code[20])
        {
            TableRelation = "G/L Account"."No.";

            trigger OnValidate()
            begin
                /*
                //check the type of account selected by the user
                GLAcc.RESET;
                GLAcc.GET("Receivable Batch Account");

                IF GLAcc."Direct Posting"=FALSE THEN
                  BEGIN
                    ERROR('Selected account must be Direct Posting');
                  END;

                IF GLAcc."Account Type"<>GLAcc."Account Type"::Posting THEN
                  BEGIN
                    ERROR('Only Account(s) of type Posting can be selected');
                  END;
                 */
            end;
        }
        field(50002; "ICT Helpdesk Nos."; Code[20])
        {
            TableRelation = "No. Series";
        }
        field(50003; "Disposal No."; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(50150; "Delegation Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
    }
}
