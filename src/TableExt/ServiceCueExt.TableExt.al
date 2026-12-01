tableextension 50084 "Service Cue Ext" extends "Service Cue"
{
    fields
    {
        field(50000; "Imprest Requisition-Aproved"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where(Status = const(Released), "Document Type" = filter(Imprest), "Created By" = field("User ID Filter")));
        }
        field(50001; "Imprest Memo-Approved"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Imprest Surender-Approved"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Imprest Request-P"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where(Status = const(Released), Posted = const(true), "Document Type" = filter(Imprest), "Created By" = field("User ID Filter")));
        }
        field(50004; "Imprest Request-Inprocess"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Payments where(Status = filter(Open | "Pending Approval"), "Document Type" = filter(Imprest), "Created By" = field("User ID Filter")));
        }
        field(50005; "Imprest Surrender-P"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Imprest Surender-Inprocess"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Imprest memo-P"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Imprest Memo-inprocess"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Imprest memo surr-inprocess"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Imprest memo Surr-A"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Imprest memo Surr-p"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Leave Application-Inprocess"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Status = filter(Open | "Pending Approval")));
        }
        field(50013; "Leave Application-Approved"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Status = const(Rejected)));
        }
        field(50015; "Requests to Approve"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Approver ID" = field("User ID Filter"), Status = const(Open)));
            Caption = 'Requests to Approve';
        }
        field(50016; "Requests Sent for Approval"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Sender ID" = field("User ID Filter"), Status = filter(Open)));
            Caption = 'Requests Sent for Approval';
        }
    }
}
