page 59015 "Daily Work Ticket Card"
{
    SourceTable = "Dialy Work Ticket Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Daily Work Ticket"; "Daily Work Ticket")
                {
                    Editable = false;
                }
                field("Date of Request"; "Date of Request")
                {
                    Editable = DateofRequestEditable;
                }
                field("Driver Allocated"; "Driver Allocated")
                {
                }
                field("Driver Name"; "Driver Name")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field(Comments; Comments)
                {
                    Editable = CommentsEditable;
                }
                field(Department; Department)
                {
                    Editable = DepartmentEditable;
                }
                field("Closed by"; "Closed by")
                {
                    Editable = false;
                }
                field("Date Closed"; "Date Closed")
                {
                    Editable = DateClosedEditable;
                }
                field("Created By"; "Created By")
                {
                    Editable = false;
                }
                field("Date Created"; "Date Created")
                {
                    Editable = false;
                }
                field("Time Created"; "Time Created")
                {
                    Editable = false;
                }
            }
            part("Daily Work Ticket Lines"; "Daily Work Ticket Lines")
            {
                SubPageLink = "Daily Work Ticket" = field("Daily Work Ticket");
                Editable = lines;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Load transport Requests")
            {
                Promoted = true;

                trigger OnAction()
                begin

                    IF TicketLines.FINDLAST THEN
                       EntryN:=TicketLines.EntryNo;
                    DeleteExisting:=FALSE;
                      IF NOT CONFIRM(Text0006,FALSE) THEN
                          DeleteExisting:=FALSE
                         ELSE
                         DeleteExisting:=TRUE;
                      TransportReq.RESET;
                      TransportReq.SETRANGE(TransportReq.Status,TransportReq.Status::Approved);
                      TransportReq.SETRANGE(TransportReq."Date of Trip","Date of Request");
                      TransportReq.SETRANGE("Driver Allocated","Driver Allocated");
                      TransportReq.SETRANGE("Loaded to WorkTicket",FALSE);
                      IF TransportReq.FIND('-') THEN BEGIN
                         REPEAT
                          //Check whether entry exists
                          TicketLines.RESET;
                          TicketLines.SETRANGE(TicketLines."Transport Requisition No",TransportReq."Transport Requisition No");
                          IF TicketLines.FIND('-') THEN BEGIN
                              IF TicketLines."Daily Work Ticket"<>"Daily Work Ticket" THEN
                                 ERROR(Text0005,TicketLines."Transport Requisition No","Date of Request",TicketLines."Daily Work Ticket")
                              ELSE
                              BEGIN
                              IF DeleteExisting THEN
                                    TicketLines.DELETE;

                              END;
                          END;
                          //End Checking whether entry exists
                             EntryN+=1 ;

                          //Enter the Workticket lines
                          TicketLines2.INIT;
                          TicketLines2."Daily Work Ticket":="Daily Work Ticket";
                          TicketLines2.EntryNo:=EntryN;
                          TicketLines2."Transport Requisition No":=TransportReq."Transport Requisition No";
                          TicketLines2.Commencement:=TransportReq.Commencement;
                          TicketLines2.Destination:=TransportReq.Destination;
                          TicketLines2."Vehicle Allocated":=TransportReq."Vehicle Allocated";
                          TicketLines2."Driver Allocated":=TransportReq."Driver Allocated";
                          TicketLines2."Date of Request":=TransportReq."Date of Request";
                          TicketLines2."Opening Odometer Reading":=TransportReq."Opening Odometer Reading";
                          TicketLines2."Time out":=TransportReq."Time out";
                          TicketLines2."Time In":=TransportReq."Time In";
                          TicketLines2."Authorized By":=TransportReq."Authorized  By";
                          TicketLines2.Position:=TransportReq.Position;
                          TicketLines2."Driver Name":=TransportReq."Driver Name";
                          //Only insert if doesn't exist
                          TicketLines.RESET;
                          TicketLines.SETRANGE(TicketLines."Transport Requisition No",TransportReq."Transport Requisition No");
                          IF NOT TicketLines.FIND('-') THEN
                                  TicketLines2.INSERT(TRUE);
                          TransportReq."Loaded to WorkTicket":=TRUE;
                          TransportReq."Work Ticket No":="Daily Work Ticket";
                          TransportReq.MODIFY;
                         UNTIL TransportReq.NEXT=0;
                      END;
                end;
            }
            action("Send Approval Request")
            {
                Promoted = true;

                trigger OnAction()
                begin
                    //ApprovalMgt.SendDailyWorkticketApprovalRequest(Rec);
                    /*IF ApprovalsMgmt.CheckDailyWorkTicketApprovalsWorkflowEnabled(Rec) THEN
                      ApprovalsMgmt.OnSendDailyWorkTicketForApproval(Rec);*/
                    Status:=Status::Approved;
                    MODIFY;

                    MESSAGE('Document has been automatically Approved');
                end;
            }
            action("Cancel Approval Request")
            {
                Promoted = true;

                trigger OnAction()
                begin
                    //ApprovalMgt.CancelDailyWorkticketRequest(Rec,TRUE,TRUE);
                    //ApprovalsMgmt.OnCancelDailyWorkTicketApprovalRequest(Rec)
                    IF (Status=Status::"Pending Approval") THEN BEGIN
                    Status:=Status::Cancelled;
                    MODIFY;
                    MESSAGE('Document approval request has been cancelled');
                    END ELSE
                    ERROR('Status must be pending approval');
                end;
            }
            action("[Close Work Ticket ]")
            {
                Promoted = true;

                trigger OnAction()
                begin

                    IF NOT CONFIRM(Text0002, FALSE) THEN
                       ERROR(Text0003);

                         TicketLines.RESET;
                        TicketLines.SETRANGE(TicketLines."Daily Work Ticket","Daily Work Ticket");
                        IF TicketLines.FIND('-') THEN BEGIN
                          REPEAT
                           //TicketLines.TESTFIELD("Opening Odometer Reading");
                           //TicketLines.TESTFIELD("Closing Odometer Reading");
                           IF TransportReq.GET(TicketLines."Transport Requisition No") THEN BEGIN
                           //changed status from closed to Approved by Morris.
                             TransportReq.Status:=TransportReq.Status::Closed;
                             TransportReq."Time out":=TicketLines."Time out";
                             TransportReq."Time In":=TicketLines."Time In";
                             TransportReq."Opening Odometer Reading":=TicketLines."Opening Odometer Reading";
                             TransportReq."Closing Odometer Reading":=TicketLines."Closing Odometer Reading";
                             TransportReq."Work Ticket No":=TicketLines."Daily Work Ticket";
                             TransportReq.MODIFY;
                           END;
                          UNTIL TicketLines.NEXT=0;
                          //UPDATE The Vehicle Details
                          //TESTFIELD("Closing Odometer");
                          WshpFA.RESET;
                          WshpFA.SETRANGE(WshpFA."Registration No.","Vehicle Allocated");
                          IF WshpFA.FIND('-') THEN BEGIN
                              WshpFA."Current Reading":="Closing Odometer";
                              WshpFA.MODIFY;
                          END;
                          Status:=Status::Closed;
                          "Date Closed":=TODAY;
                          "Closed by":=USERID;
                          MODIFY;
                        END;

                    MESSAGE(Text0004);
                end;
            }
            action("Print Work Ticket")
            {
                Promoted = true;

                trigger OnAction()
                begin
                    RESET;
                    SETRANGE("Daily Work Ticket","Daily Work Ticket");
                    REPORT.RUN(65016,TRUE,TRUE);
                    RESET;
                end;
            }
        }
    }

    var
        FltUserSetup: Record "User Setup";
        TicketLines: Record "Daily Work Ticket Lines";
        TransportReq: Record "Transport Requisition";
        TicketLines2: Record "Daily Work Ticket Lines";
        DeleteExisting: Boolean;
        UserSetup: Record "User Setup";
        EntryN: Integer;
        WshpFA: Record "Fleet Vehicles.";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        VehicleAllocatedEditable: Boolean;
        DriverAllocatedEditable: Boolean;
        DateofRequestEditable: Boolean;
        CommentsEditable: Boolean;
        DepartmentEditable: Boolean;
        DriverNameEditable: Boolean;
        ClosedbyEditable: Boolean;
        DateClosedEditable: Boolean;
        OpeningOdometerEditable: Boolean;
        ClosingOdometerEditable: Boolean;
        DateCreatedEditable: Boolean;
        TimeCreatedEditable: Boolean;
        "TotalKm'sCoveredEditable": Boolean;
        lines: Boolean;
        createdbyEditable: Boolean;
        Text0001: Label 'You have no been setup as a Fleet Management User Contact your Systems Administrator';
        Text0002: Label 'Are you sure you want to close work ticket?';
        Text0003: Label 'Process Aborted';
        Text0004: Label 'Process Completed';
        Text0005: Label 'Transport Request No %1  which falls on the specified date %2 appears to be in another WorkTicket %3';
        Text0006: Label 'Do you want to DELETE all Exisitng Ticket Lines';

    procedure updatecontrols()
    begin
          IF Status=Status::Open THEN BEGIN
            VehicleAllocatedEditable:=TRUE;
            DriverAllocatedEditable:=TRUE;
            CommentsEditable:=TRUE;
            DateClosedEditable:=TRUE;
            DateofRequestEditable:=TRUE;
            DepartmentEditable:=TRUE;
            DriverNameEditable:=FALSE;
            ClosedbyEditable:=FALSE;
            OpeningOdometerEditable:=TRUE;
            ClosingOdometerEditable:=FALSE;
            DateCreatedEditable:=TRUE;
            TimeCreatedEditable:=TRUE;
            lines:=TRUE;
          END;
            IF Status=Status::"Pending Approval" THEN BEGIN
            VehicleAllocatedEditable:=FALSE;
            DriverAllocatedEditable:=FALSE;
            CommentsEditable:=FALSE;
            DateClosedEditable:=FALSE;
            DateofRequestEditable:=FALSE;
            DepartmentEditable:=FALSE;
            DriverNameEditable:=FALSE;
            ClosedbyEditable:=FALSE;
            OpeningOdometerEditable:=FALSE;
            ClosingOdometerEditable:=FALSE;
            DateCreatedEditable:=FALSE;
            TimeCreatedEditable:=FALSE;
             lines:=FALSE;

                 END;
              IF Status=Status::Approved THEN BEGIN
            VehicleAllocatedEditable:=FALSE;
            DriverAllocatedEditable:=FALSE;
            CommentsEditable:=FALSE;
            DateClosedEditable:=FALSE;
            DateofRequestEditable:=FALSE;
            DepartmentEditable:=FALSE;
            DriverNameEditable:=FALSE;
            ClosedbyEditable:=TRUE;
            OpeningOdometerEditable:=FALSE;
            ClosingOdometerEditable:=TRUE;
            DateCreatedEditable:=FALSE;
            TimeCreatedEditable:=FALSE;
            lines:=TRUE;
            END;
           IF Status=Status::Rejected THEN BEGIN
            VehicleAllocatedEditable:=FALSE;
            DriverAllocatedEditable:=FALSE;
            CommentsEditable:=FALSE;
            DateClosedEditable:=FALSE;
            DateofRequestEditable:=FALSE;
            DepartmentEditable:=FALSE;
            DriverNameEditable:=FALSE;
            ClosedbyEditable:=FALSE;
            OpeningOdometerEditable:=TRUE;
            ClosingOdometerEditable:=FALSE;
            DateCreatedEditable:=FALSE;
            TimeCreatedEditable:=FALSE;
             lines:=FALSE;
              END;
           IF Status=Status::Closed THEN BEGIN
            VehicleAllocatedEditable:=FALSE;
            DriverAllocatedEditable:=FALSE;
            CommentsEditable:=FALSE;
            DateClosedEditable:=FALSE;
            DateofRequestEditable:=FALSE;
            DepartmentEditable:=FALSE;
            DriverNameEditable:=FALSE;
            ClosedbyEditable:=FALSE;
            OpeningOdometerEditable:=TRUE;
            ClosingOdometerEditable:=FALSE;
            DateCreatedEditable:=FALSE;
            TimeCreatedEditable:=FALSE;
             lines:=FALSE;
                 END;
    end;

    trigger OnInit()
    begin
        updatecontrols
    end;

    trigger OnOpenPage()
    begin
        updatecontrols
    end;

    trigger OnClosePage()
    begin
        updatecontrols
    end;

    trigger OnAfterGetRecord()
    begin
        updatecontrols
    end;
}
