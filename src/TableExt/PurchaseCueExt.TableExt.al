tableextension 50086 "Purchase Cue Ext" extends "Purchase Cue"
{
    fields
    {
        field(57000; "Approved PRNs"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Purchase Requisition"), Status = filter(Released)));

            trigger OnValidate()
            begin
                /*IF UserSetup.GET(USERID) THEN BEGIN
                IF UserSetup."Procurement Manager"=FALSE THEN BEGIN
                IF UserSetup."Procurement officer" =FALSE THEN BEGIN
                  SETRANGE("User ID Filter",USERID);
                SETRANGE("User ID Filter",USERID);END ELSE BEGIN
                FILTERGROUP(2);
                SETRANGE("User ID Filter",USERID);
                FILTERGROUP(0)
                  END;
                END;
                END;
                //SetSecurityFilterOnRespCenter;

                */
                 IF UserSetup.GET(USERID) THEN BEGIN
                    IF (UserSetup."Procurement Manager"=FALSE) AND (UserSetup."Procurement officer"=FALSE) THEN
                  SETRANGE("User ID Filter",USERID);
                  END;

                IF UserSetup.GET(USERID) THEN BEGIN
                    IF UserSetup."Procurement officer"=TRUE THEN
                    SETRANGE("User ID Filter",USERID);
                  END;


                //SetSecurityFilterOnRespCenter;

                //JobQueueActive := PurchasesPayablesSetup.JobQueueActive;
            end;
        }
        field(57001; "Pending PRNs"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Purchase Requisition"), Status = filter("Pending Approval")));
        }
        field(57003; "Requests to Approve"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Approver ID" = field("User ID Filter"), Status = filter(Open)));
            Caption = 'Requests to Approve';
        }
        field(57004; "Requests Sent for Approval"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Sender ID" = field("User ID Filter"), Status = filter(Open)));
            Caption = 'Requests Sent for Approval';
        }
        field(57005; "Open PRNS"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Purchase Requisition"), Status = filter(Open)));
        }
        field(57006; "Open S11"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Store Requisition"), Status = filter(Open)));
        }
        field(57007; "Pending S11"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Store Requisition"), Status = filter(Open | "Pending Approval")));
        }
        field(57008; "Approved S11"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Store Requisition"), Status = filter(Released)));
        }
        field(57009; "Issued S11"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Store Requisition"), Status = filter(Released), "Fully Issued" = const(true)));
        }
        field(57010; "Archived PRNs"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Purchase Requisition"), Status = filter("In Progress")));
        }
        field(57011; "Approved POs"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Order"), Status = filter(Released)));
        }
        field(50111; "Registry Files Assigned"; Integer)
        {
            // Field ID 111 in the C/AL database (outside the extension ID range).
            FieldClass = FlowField;
            CalcFormula = count("File Receiving Header" where("Assigned To" = field("User ID Filter"), Status = const(Assigned)));
        }
    }

    var
        UserSetup: Record "User Setup";
}
