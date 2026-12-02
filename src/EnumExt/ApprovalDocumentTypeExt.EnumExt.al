enumextension 50002 "Approval Document Type Ext" extends "Approval Document Type"
{
    // Custom values of the BC14 Approval Entry "Document Type" option (C/AL ordinals 6-27).
    // BC29 uses ordinals 6 and 7 itself, so the values start at 50000: remap existing data on upgrade.

    value(50000; "Imprest Memo")
    {
        Caption = 'Imprest Memo';
    }
    value(50001; "staff Claims")
    {
        Caption = 'staff Claims';
    }
    value(50002; "Payment Voucher")
    {
        Caption = 'Payment Voucher';
    }
    value(50003; "Petty Cash")
    {
        Caption = 'Petty Cash';
    }
    value(50004; "Imprest")
    {
        Caption = 'Imprest';
    }
    value(50005; "Surrender")
    {
        Caption = 'Surrender';
    }
    value(50006; "Payroll")
    {
        Caption = 'Payroll';
    }
    value(50007; "Store Requisition")
    {
        Caption = 'Store Requisition';
    }
    value(50008; "Purchase Requisition")
    {
        Caption = 'Purchase Requisition';
    }
    value(50009; "Leave Application")
    {
        Caption = 'Leave Application';
    }
    value(50010; "Bank Transfer")
    {
        Caption = 'Bank Transfer';
    }
    value(50011; "Transport Requisition")
    {
        Caption = 'Transport Requisition';
    }
    value(50012; "Sclaims")
    {
        Caption = 'Sclaims';
    }
    value(50013; "Salary Voucher")
    {
        Caption = 'Salary Voucher';
    }
    value(50014; "Grant Funding Application")
    {
        Caption = 'Grant Funding Application';
    }
    value(50015; "Procurement")
    {
        Caption = 'Procurement';
    }
    value(50016; "Warrant Voucher")
    {
        Caption = 'Warrant Voucher';
    }
    value(50017; "Standing Imprest Surrender")
    {
        Caption = 'Standing Imprest Surrender';
    }
    value(50018; "Standing Imprest")
    {
        Caption = 'Standing Imprest';
    }
    value(50019; "File Movement")
    {
        Caption = 'File Movement';
    }
    value(50020; "RFI")
    {
        Caption = 'RFI';
    }
    value(50021; "Vend Debarment")
    {
        Caption = 'Vend Debarment';
    }
}
