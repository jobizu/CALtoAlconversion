tableextension 50042 "Customer Bank Account Ext" extends "Customer Bank Account"
{
    fields
    {
        field(50000; "Bank Type"; Option)
        {
            OptionMembers = Salary,Imprest;
        }
    }
}
