table 65047 "Grants Cue"
{

    fields
    {
        field(1; "Primary Key"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
            Editable = false;
        }
        field(3; "User ID Filter"; Code[50])
        {
            FieldClass = FlowFilter;
            Caption = 'User ID Filter';
        }
        field(4; "Grant Proposal-Approved"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Approval Status" = const(Released), "Document Date" = field("Date Filter")));
        }
        field(5; "Grant Proposal-InProgress"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Approval Status" = filter(Open | "Pending Approval"), "Document Date" = field("Date Filter")));
        }
        field(6; "Grant Proposal-Succesful"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Application Status" = const(Won), "Document Date" = field("Date Filter")));
        }
        field(7; "Grant Proposal-NotSuccesful"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Application Status" = const(Lost), "Document Date" = field("Date Filter")));
        }
        field(8; "Project-Ongoing"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Document Type" = const(Project), Status = const(Open)));
        }
        field(9; "Project Closed"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Document Type" = const(Project), Status = const(Completed)));
        }
        field(10; "Funding Accouncement-Open"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Funding Opportunity" where(Status = const(Open), "Application date" = field("Date Filter")));
        }
        field(11; "Funding Accouncement-Closed"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Funding Opportunity" where(Status = const(Closed), "Application date" = field("Date Filter")));
        }
        field(12; "Anouncement Amount(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Funding Opportunity"."Opportunity Amount(LCY)" where("Application date" = field("Date Filter"), Status = const(Open)));
        }
        field(13; "Successfull Proposals(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Grant Funding Application"."Awarded Grant Amount (LCY)" where("Application Status" = const(Won), "Document Date" = field("Date Filter")));
        }
        field(14; "UnSuccessful Proposals(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Grant Funding Application"."Requested Grant Amount(LCY)" where("Application Status" = const(Lost), "Document Date" = field("Date Filter")));
        }
        field(15; "Requests to Approve"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Approver ID" = field("User ID Filter"), Status = filter(Open)));
            Caption = 'Requests to Approve';
        }
    }
    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}
