tableextension 50085 "Finance Cue Ext" extends "Finance Cue"
{
    fields
    {
        field(50001; "Posted Payment Vouchers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Payment Type" = const("Payment Voucher"), Posted = const(true)));
            AccessByPermission = tabledata Payments = R;
        }
        field(50002; "Approved Payment Vouchers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Payment Type" = const("Payment Voucher"), Status = const(Released)));
        }
        field(50003; "Pending Payment Vouchers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Payment Type" = const("Payment Voucher"), Status = const("Pending Approval")));
        }
        field(50004; "Approved Surrenders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Payment Type" = const(Surrender), Status = const(Released), Posted = const(false)));
        }
        field(50005; "pending Surrenders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Payment Type" = const(Surrender), Status = const("Pending Approval")));
        }
        field(50006; "Posted Surrenders"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where("Payment Type" = const(Surrender), Posted = const(true)));
        }
        field(50007; "Customer with balance"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Customer where(Balance = filter(<> 0)));
        }
        field(50008; "Vendors with Balance"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Vendor where(Balance = filter(<> 0)));
        }
        field(50009; "Pending Fin Copyright Works"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Copyright Registration Table" where(Invoiced = const(false), Status = const(Pending)));
        }
        field(50028; "User ID Filter"; Code[50])
        {
            // Field ID 28 in the C/AL database (outside the extension ID range).
            FieldClass = FlowFilter;
            Caption = 'User ID Filter';
        }
        field(50111; "Registry Files Assigned"; Integer)
        {
            // Field ID 111 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("File Receiving Header" where("Assigned To" = field("User ID Filter"), Status = const(Assigned)));
        }
    }
}
