table 70034 "Contract Milestones"
{

    fields
    {
        field(1; "Contract Header"; Code[20])
        {
            TableRelation = "Contract Management Header";
        }
        field(2; "Line No"; Integer)
        {
        }
        field(4; "Milestone Description"; Text[30])
        {
        }
        field(5; "Milestone No"; Code[30])
        {
        }
        field(6; Status; Option)
        {
            OptionCaption = 'Open,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(7; "Date of Approval"; Date)
        {
        }
        field(8; "Approved By"; Code[80])
        {
        }
        field(9; "LPO Generated"; Boolean)
        {
        }
        field(50000; "Milestone Amount"; Decimal)
        {
        }
        field(50001; "Approval Path"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Document No." = field("Contract Header")));
        }
    }
    keys
    {
        key(Key1; "Contract Header", "Line No")
        {
            Clustered = true;
        }
    }

    var
        milestoneheader: Record "Contract Milestones";

    trigger OnInsert()
    begin
        milestoneheader.RESET;
        milestoneheader.SETFILTER(milestoneheader."Contract Header","Contract Header");
        IF milestoneheader.FINDLAST THEN BEGIN
           "Line No":=milestoneheader."Line No"+10;
        END;
    end;
}
