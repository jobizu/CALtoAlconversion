table 59016 "Status Change Permisions"
{
    // BC29: Page 'Missing Page 39004327' is missing
    // LookupPageId = "Missing Page 39004327";
    // BC29: Page 'Missing Page 39004327' is missing
    // DrillDownPageId = "Missing Page 39004327";

    fields
    {
        field(1; "User ID"; Code[50])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'User ID';
            NotBlank = true;

            trigger OnValidate()
            var
                UserMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.ValidateUserID("User ID");
            end;

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
                //BC14Compatibility.LookupUserID("User ID");
            end;
        }
        field(2; Function; Option)
        {
            OptionCaption = 'Account Status,Standing Order,Discounting Cheque,Inter Teller Approval,Discounting Loan,Fosa Loan Appraisal,Discounting Shares,Discounting Dividends,Loan External EFT,Overide Defaulters,BOSA Account Status,Fosa Loan Approval,PV Approval,PV Verify,PV Cancel,ATM Approval,Petty Cash Approval,Bosa Loan Approval,Bosa Loan Appraisal,Atm card ready,Audit Approval,Finance Approval,Replace Guarantors,Account Opening,Mpesa Change,Edit,NameEdit,Stop Cheque,Reverse Entries,Charge Statement,BBFview,LimitChange,Loan Variation,Replace Guarantors-BOSA,Super Permission,Disable ATM';
            OptionMembers = "Account Status","Standing Order","Discounting Cheque","Inter Teller Approval","Discounting Loan","Fosa Loan Appraisal","Discounting Shares","Discounting Dividends","Loan External EFT","Overide Defaulters","BOSA Account Status","Fosa Loan Approval","PV Approval","PV Verify","PV Cancel","ATM Approval","Petty Cash Approval","Bosa Loan Approval","Bosa Loan Appraisal","Atm card ready","Audit Approval","Finance Approval","Replace Guarantors","Account Opening","Mpesa Change",Edit,NameEdit,"Stop Cheque","Reverse Entries","Charge Statement",BBFview,LimitChange,"Loan Variation","Replace Guarantors-BOSA","Super Permission","Disable ATM";
            NotBlank = false;
        }
    }
    keys
    {
        key(Key1; Function, "User ID")
        {
            Clustered = true;
        }
    }

    var
        BC14Compatibility: Codeunit "BC14 Compatibility";
        UserMgt: Codeunit "User Setup Management";
        Text001: Label 'You do not have permissions to change or edit this page.Please contact administrator';

    trigger OnModify()
    begin

        /*StatusPermissions.RESET;
        StatusPermissions.SETRANGE(StatusPermissions."User ID",USERID);
        StatusPermissions.SETRANGE(StatusPermissions."Function",StatusPermissions."Function"::"Super Permission");
        IF StatusPermissions.FIND('-') = FALSE THEN
        ERROR(Text001);*/
    end;
}
