page 59028 "Fuel Card"
{
    DeleteAllowed = false;
    SourceTable = "Fuel Card";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field("Registration No."; "Registration No.")
                {
                    LookupPageId = "Fleet Vehicles List";
                }
                field(Make; Make)
                {
                    Editable = false;
                }
                field(Model; Model)
                {
                    Enabled = false;
                }
                field("Fuel Card No."; "Fuel Card No.")
                {
                    Enabled = true;
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Posted; Posted)
                {
                    Editable = false;
                }
                field("Total Allocated Limit"; "Total Allocated Limit")
                {
                    Editable = false;
                    LookupPageId = "Limit Types";
                }
                field("Total Amount Spend"; "Total Amount Spend")
                {
                    Editable = false;
                }
                field("Total Balance"; "Total Balance")
                {
                    Editable = false;
                }
                field("Allocated vehicle Limit"; "Allocated vehicle Limit")
                {
                    Editable = false;
                }
                field("Total Amt Spend per Vehicle"; "Total Amt Spend per Vehicle")
                {
                    Enabled = false;
                    Editable = false;
                }
                field("Vehicle Balance"; "Vehicle Balance")
                {
                    Enabled = true;
                    Editable = false;
                }
                field(lowerlimit; lowerlimit)
                {
                    Editable = false;
                }
            }
            part(Control1000000015; "Fuel Card Lines")
            {
                SubPageLink = "No." = field(No);
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Send Request Approval")
            {
                Promoted = true;
                Image = Approval;

                trigger OnAction()
                begin
                    IF Status<>Status::Open THEN
                    ERROR('Status must be open');
                    //ApprovalMgt.SendFuelCardApprovalRequest(Rec)
                     Status:=Status::Approved;
                     MODIFY;
                     MESSAGE('Document Approved Successfully');
                end;
            }
            action("Cancel  Request Approval")
            {
                Promoted = true;
                Image = approval;

                trigger OnAction()
                begin
                    //ApprovalMgt.CancelFuelCardRequest(Rec,TRUE,TRUE);
                end;
            }
            action("Fuel Post")
            {
                Caption = 'Post';
                Promoted = true;
                Image = Post;

                trigger OnAction()
                begin
                    IF Status<>Status::Approved THEN
                    ERROR('Approval Status MUST be Approved');

                    IF Posted=TRUE THEN
                    ERROR('This Fuel Card Record is Already Posted %1',No);
                    //check if amount to be posted is greator than allocated amount.
                    CALCFIELDS(check);
                    CheckLimit:="Total Amount Spend"+check;
                    IF CheckLimit>"Total Allocated Limit" THEN
                    ERROR('You are not allowed to post Reciept amount(s) that is greater than amount allocated');
                    //check if lower lower limit has been exceeded.
                    IF "Total Balance"<lowerlimit THEN
                    MESSAGE('Remaining balance is%1,Please reoder,your limit of Ksh. %2,has been passed',"Total Balance",lowerlimit);
                    //Check if vehicle limit has been exceeded.
                     lowercheck:="Total Amt Spend per Vehicle"+check;
                     IF lowercheck>"Allocated vehicle Limit" THEN BEGIN
                    IF CONFIRM('The amount spend for this vehicle is more than allocated amount,Do you still want to Post?',TRUE)=FALSE THEN
                    EXIT;
                    END;
                    //enter data to Detailed ledger entry table
                    FuelCard.RESET;
                    FuelCard.SETRANGE(FuelCard.No,No);
                    IF FuelCard.FIND('-') THEN BEGIN
                    FuelCardLines.RESET;
                    FuelCardLines.SETRANGE(FuelCardLines."No.",No);
                    IF FuelCardLines.FIND('-') THEN
                    REPEAT
                     DetailedFD.INIT;
                     DetailedFD.Line:=DetailedFD.Line+1;
                     DetailedFD.No:=FuelCardLines."No.";
                     DetailedFD."Reciept No":=FuelCardLines."Reciept No";
                     DetailedFD.Amount:=FuelCardLines.Amount;
                     DetailedFD."Date of Filling":=FuelCardLines."Date of Filling";
                     DetailedFD."Date of posting":=TODAY;
                     DetailedFD.Driver:=FuelCardLines.Driver;
                     DetailedFD."Driver Names":=FuelCardLines."Driver Names";
                     DetailedFD.RegNo:=FuelCardLines."Vehicle RegNo";
                     DetailedFD.Make:=FuelCardLines."vehicle Make";
                     DetailedFD.Posted:=TRUE;
                     IF DetailedFD.Amount<>0 THEN
                     DetailedFD.INSERT;
                    UNTIL FuelCardLines.NEXT=0;
                    Posted:=TRUE;
                    MESSAGE('Fuel card record posted successfully');
                    END;
                end;
            }
        }
    }

    var
        DetailedFD: Record "Fuel Card Entries";
        FuelCardLines: Record "Vehicle Fuel Card Lines";
        FuelCard: Record "Fuel Card";
        CheckLimit: Decimal;
        LowerLimit: Record "Limit Types";
        lowercheck: Decimal;
        ApprovalMgt: Codeunit "Approvals Mgmt.";

    trigger OnOpenPage()
    begin
        /*IF "Total Amount Spend">"Allocated vehicle Limit" THEN BEGIN
        ERROR('Total amount spend can not be more that allocated amount');
        END;*/
    end;

    trigger OnAfterGetRecord()
    begin

        CALCFIELDS("Total Amount Spend");
        "Total Balance":="Total Allocated Limit"-"Total Amount Spend";
         CALCFIELDS("Total Amt Spend per Vehicle");
         "Vehicle Balance":="Allocated vehicle Limit"-"Total Amt Spend per Vehicle";
         CALCFIELDS(check);
    end;
}
