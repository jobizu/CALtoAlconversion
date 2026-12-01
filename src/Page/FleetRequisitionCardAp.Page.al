page 59057 "Fleet Requisition Card Ap"
{
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    SourceTable = "Transport Requisition";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Transport Requisition No"; "Transport Requisition No")
                {
                    Editable = false;
                }
                field(From; Commencement)
                {
                    Editable = CommencementEditable;
                }
                field(Destination; Destination)
                {
                    Editable = DensitationEditable;
                }
                field("Vehicle Allocated"; "Vehicle Allocated")
                {
                    Editable = VehicleEditable;
                }
                field("Driver Allocated"; "Driver Allocated")
                {
                    Editable = DriverEditable;
                    LookupPageId = "Fleet Drivers List";
                }
                field("Driver Name"; "Driver Name")
                {
                    Editable = DriverNameEditable;
                }
                field("Requested By"; "Requested By")
                {
                    Editable = Requestedby;
                }
                field(Position; Position)
                {
                    Editable = PositionEditable;
                }
                field("Vehicle Allocated by"; "Vehicle Allocated by")
                {
                    Editable = allocatedbyEditable;
                }
                field(Department; Department)
                {
                    Editable = DepartmentEditable;
                }
                field("Date of Request"; "Date of Request")
                {
                    Editable = DaterequestedEditable;
                }
                field("Time Requested"; "Time Requested")
                {
                    Editable = TimeRequestedEditable;
                }
                field("Date of Trip"; "Date of Trip")
                {
                    Editable = DateofTripEditable;
                }
                field("Time out"; "Time out")
                {
                    Editable = TimeoutEditable;
                }
                field("Time In"; "Time In")
                {
                    Editable = TimeInEditable;
                }
                field("Journey Route"; "Journey Route")
                {
                    Editable = JourneyEditable;
                }
                field("Opening Odometer Reading"; "Opening Odometer Reading")
                {
                    Visible = false;
                    Editable = openingMileageEditable;
                }
                field("Closing Odometer Reading"; "Closing Odometer Reading")
                {
                    Visible = false;
                    Editable = closingMileageEditable;
                }
                field("No of Days Requested"; "No of Days Requested")
                {
                    Editable = NoofDaysEditable;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = RespEditable;
                }
                field("Loaded to WorkTicket"; "Loaded to WorkTicket")
                {
                    Editable = loadedEditable;
                }
                field("Work Ticket No"; "Work Ticket No")
                {
                    Editable = workticketEditable;
                    LookupPageId = "Daily Work Ticket List";
                }
                field("User Id"; "User Id")
                {
                }
                field("Added On"; "Added On")
                {
                }
            }
            group(Purpose)
            {
                Editable = false;
                field("Purpose of Trip"; "Purpose of Trip")
                {
                    Editable = purposeEditable;
                }
                field(Comments; Comments)
                {
                    Editable = commentsEditable;
                }
            }
            part("Transport Requisition Staff"; "Travel Requisition Staff")
            {
                SubPageLink = "Req No" = field("Transport Requisition No");
                Editable = line;
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Send Approval Request")
            {
                Promoted = true;
                Image = SendApprovalRequest;

                trigger OnAction()
                var
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin

                    TESTFIELD(Status,Status::Open);
                    TESTFIELD( Commencement);
                    TESTFIELD(Destination );
                    TESTFIELD("Date of Trip");
                    TESTFIELD("Purpose of Trip");
                    /*
                    IF ApprovalsMgmt.CheckTransportReqApprovalsWorkflowEnabled(Rec) THEN
                    ApprovalsMgmt.OnSendTransportReqForApproval(Rec);
                    */
                end;
            }
            action("Cancel Approval Request")
            {
                Promoted = true;

                trigger OnAction()
                begin
                    /*
                    ApprovalsMgmt.OnCancelTransportReqApprovalRequest(Rec)
                    */
                end;
            }
            action("Send SMS to Driver")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Start;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                     /*IF Status<>Status::Approved THEN BEGIN
                     ERROR('The status must be approved for you to notify the driver');
                     END ELSE BEGIN

                    SMSMessages.RESET;
                    IF SMSMessages.FIND('+') THEN BEGIN
                    iEntryNo:=SMSMessages."Entry No";
                    iEntryNo:=iEntryNo+1;
                    END ELSE BEGIN
                    iEntryNo:=1;
                    END;

                    SMSMessages.INIT;
                    SMSMessages."Com:=iEntryNo;
                    SMSMessages."Global Dimension 2":="Transport Requisition No";
                    SMSMessages.Account:=TODAY;
                    SMSMessages."Committed Amount":=TIME;
                    SMSMessages."Commitment Date":='DRIVERNOT';
                    SMSMessages.User:=USERID;
                    SMSMessages."Account Name":=TRUE;
                    SMSMessages."Account No.":="Transport Requisition No";
                    SMSMessages.InvoiceNo:=SMSMessages.InvoiceNo::"0";
                    SMSMessages."Document No":='Dear '+"Driver Name"+' you have a job to '+Destination+' on '+FORMAT("Date of Trip")+' at '+FORMAT("Time Requested");
                    IF HR.GET("Driver Allocated") THEN BEGIN
                    IF HR."Cellular Phone Number"<> '' THEN
                    SMSMessages."Commitment Type":=HR."Cellular Phone Number";
                    END;
                    SMSMessages.INSERT;

                    END;
                    */

                    MESSAGE('SMS Message sent succesfully');
                end;
            }
        }
    }

    var
        TransportReqEditable: Boolean;
        CommencementEditable: Boolean;
        DensitationEditable: Boolean;
        VehicleEditable: Boolean;
        DriverEditable: Boolean;
        DriverNameEditable: Boolean;
        allocatedbyEditable: Boolean;
        DepartmentEditable: Boolean;
        DaterequestedEditable: Boolean;
        TimeRequestedEditable: Boolean;
        DateofTripEditable: Boolean;
        TimeoutEditable: Boolean;
        TimeInEditable: Boolean;
        JourneyEditable: Boolean;
        openingMileageEditable: Boolean;
        closingMileageEditable: Boolean;
        NoofDaysEditable: Boolean;
        loadedEditable: Boolean;
        workticketEditable: Boolean;
        purposeEditable: Boolean;
        authorisedEditable: Boolean;
        lines: Record "Travel Requisition Staff";
        line: Boolean;
        Requestedby: Boolean;
        PositionEditable: Boolean;
        commentsEditable: Boolean;
        RespEditable: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        SMSMessages: Record "Committment Entries";
        iEntryNo: Integer;
        HR: Record Employee;

    procedure updatecontrols()
    begin

            IF Status=Status::Open THEN BEGIN
               TransportReqEditable:=FALSE;
               CommencementEditable:=TRUE;
               DensitationEditable:=TRUE;
               VehicleEditable:=FALSE;
               DriverEditable:=FALSE;
               allocatedbyEditable:=TRUE;
               closingMileageEditable:=FALSE;
               DriverNameEditable:=FALSE;
               DepartmentEditable:=FALSE;
               loadedEditable:=FALSE;
               workticketEditable:=FALSE;
               DaterequestedEditable:=TRUE;
               TimeRequestedEditable:=TRUE;
               DateofTripEditable:=TRUE;
               TimeoutEditable:=TRUE;
               JourneyEditable:=TRUE;
               openingMileageEditable:=TRUE;
               NoofDaysEditable:=TRUE;
               purposeEditable:=TRUE;
               NoofDaysEditable:=TRUE;
               purposeEditable:=TRUE;
               Requestedby:=TRUE;
               PositionEditable:=TRUE;
               authorisedEditable:=FALSE;
              line:=TRUE;
              commentsEditable:=TRUE;
              RespEditable:=TRUE;
        END ELSE
         IF Status=Status::"Pending Approval" THEN BEGIN
              TransportReqEditable:=FALSE;
              CommencementEditable:=FALSE;
              DensitationEditable:=FALSE;
              VehicleEditable:=TRUE;
              DriverEditable:=TRUE;
              allocatedbyEditable:=FALSE;
              closingMileageEditable:=FALSE;
              DriverNameEditable:=FALSE;
              DepartmentEditable:=FALSE;
              loadedEditable:=FALSE;
              workticketEditable:=FALSE;
              DaterequestedEditable:=FALSE;
              TimeRequestedEditable:=FALSE;
              DateofTripEditable:=FALSE;
              TimeoutEditable:=FALSE;
              JourneyEditable:=FALSE;
              openingMileageEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              authorisedEditable:=FALSE;
               Requestedby:=FALSE;
               PositionEditable:=FALSE;
               commentsEditable:=FALSE;
               RespEditable:=FALSE;
               line:=FALSE;
              END ELSE
           IF Status=Status::Approved THEN BEGIN
              TransportReqEditable:=FALSE;
              CommencementEditable:=FALSE;
              DensitationEditable:=FALSE;
              VehicleEditable:=FALSE;
              DriverEditable:=FALSE;
              allocatedbyEditable:=FALSE;
              closingMileageEditable:=TRUE;
              DriverNameEditable:=FALSE;
              DepartmentEditable:=FALSE;
              loadedEditable:=TRUE;
              workticketEditable:=TRUE;
              DaterequestedEditable:=FALSE;
              TimeRequestedEditable:=FALSE;
              DateofTripEditable:=FALSE;
              TimeoutEditable:=FALSE;
              TimeInEditable:=TRUE;
              JourneyEditable:=FALSE;
              openingMileageEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              authorisedEditable:=FALSE;
               Requestedby:=FALSE;
               PositionEditable:=FALSE;
                commentsEditable:=FALSE;
                RespEditable:=FALSE;

              line:=FALSE;
              END ELSE

        IF Status=Status::Rejected THEN BEGIN
              TransportReqEditable:=FALSE;
              CommencementEditable:=FALSE;
              DensitationEditable:=FALSE;
              VehicleEditable:=FALSE;
              DriverEditable:=FALSE;
              allocatedbyEditable:=FALSE;
              closingMileageEditable:=FALSE;
              DriverNameEditable:=FALSE;
              DepartmentEditable:=FALSE;
              loadedEditable:=FALSE;
              workticketEditable:=FALSE;
              DaterequestedEditable:=FALSE;
              TimeRequestedEditable:=FALSE;
              DateofTripEditable:=FALSE;
              TimeoutEditable:=FALSE;
              TimeInEditable:=FALSE;
              JourneyEditable:=FALSE;
              openingMileageEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              authorisedEditable:=FALSE;
              line:=FALSE;
               Requestedby:=FALSE;
               PositionEditable:=FALSE;
              commentsEditable:=FALSE;
              RespEditable:=FALSE;
              END
    end;

    trigger OnAfterGetCurrRecord()
    begin
        updatecontrols();
    end;
}
