tableextension 50087 "Job Cue Ext" extends "Job Cue"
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
        field(50010; "Active Employees"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where(Status = filter(Active)));
        }
        field(50011; "Terminated Employees"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where(Status = const(Terminated)));
        }
        field(50012; "Inactive Employees"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where(Status = const(Inactive)));
        }
        field(50016; "Approved Leave"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Posted = const(false), Status = const(Released)));
        }
        field(50017; "Posted Approved Leave"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Posted = const(true)));
        }
        field(50018; "Suspended Employees"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Seconded Employees"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where("Employement Terms" = filter(Seconded)));
        }
        field(50021; "Imprest memo Surr-A"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Imprest memo Surr-p"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Leave Application-Inprocess"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Status = filter(Open | "Pending Approval"), "User ID" = field("User ID Filter")));
        }
        field(50025; "Leave Application-Approved"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Status = const(Released)));
        }
        field(50027; "Requests to Approve"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Approver ID" = field("User ID Filter"), Status = const(Open)));
            Caption = 'Requests to Approve';
        }
        field(50028; "Requests Sent for Approval"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Sender ID" = field("User ID Filter"), Status = filter(Open)));
            Caption = 'Requests Sent for Approval';
        }
        field(50033; "Salary Vouchers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Payroll Header" where(Status = filter(Open | "Pending Approval")));
        }
        field(50034; "Approved Salary Vouchers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Payroll Header" where(Status = const(Released)));
        }
        field(50035; Visitors; Integer)
        {
            FieldClass = Normal;
        }
        field(50036; "Deployed Employees"; Integer)
        {
            FieldClass = Normal;
        }
        field(50038; "Asigned ICT Requests"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("ICT Helpdesk" where(Status = const(Pending)));
        }
        field(50039; "Pending ICT Requests"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("ICT Helpdesk" where(Status = const(Open)));
        }
        field(50040; "HOD ICT Requests"; Integer)
        {
            FieldClass = Normal;
        }
        field(50041; "Pending Approval Leave"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("HR Leave Application" where(Status = filter("Pending Approval")));
        }
        field(50111; "Registry Files Assigned"; Integer)
        {
            // Field ID 111 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("File Receiving Header" where("Assigned To" = field("User ID Filter"), Status = const(Assigned)));
        }
    }
}
