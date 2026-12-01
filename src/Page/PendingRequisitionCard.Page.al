page 59020 "Pending Requisition Card"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Transport Requisition";
    SourceTableView = where(Status = filter("Pending Approval"));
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
                field(Commencement; Commencement)
                {
                }
                field(Destination; Destination)
                {
                }
                field("Vehicle Allocated"; "Vehicle Allocated")
                {
                }
                field("Driver Allocated"; "Driver Allocated")
                {
                }
                field("Requested By"; "Requested By")
                {
                }
                field("Date of Request"; "Date of Request")
                {
                }
                field("Vehicle Allocated by"; "Vehicle Allocated by")
                {
                }
                field("Opening Odometer Reading"; "Opening Odometer Reading")
                {
                }
                field(Status; Status)
                {
                }
                field("Date of Trip"; "Date of Trip")
                {
                }
                field(Department; Department)
                {
                }
                field("Driver Name"; "Driver Name")
                {
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                }
                field("Loaded to WorkTicket"; "Loaded to WorkTicket")
                {
                }
                field("Time out"; "Time out")
                {
                }
                field("Time In"; "Time In")
                {
                }
                field("Journey Route"; "Journey Route")
                {
                }
                field("Time Requested"; "Time Requested")
                {
                }
                field("Closing Odometer Reading"; "Closing Odometer Reading")
                {
                }
                field("Work Ticket No"; "Work Ticket No")
                {
                }
                field("No of Days Requested"; "No of Days Requested")
                {
                }
                field("Authorized  By"; "Authorized  By")
                {
                }
                field(Position; Position)
                {
                }
            }
            group(Purpose)
            {
                field("Purpose of Trip"; "Purpose of Trip")
                {
                }
                field(Comments; Comments)
                {
                    Caption = 'Vehicle Capacity';
                }
            }
            part("Transport Requisition Staff"; "Travel Requisition Staff")
            {
                SubPageLink = "Req No" = field("Transport Requisition No");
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

    procedure updatecontrols()
    begin
            IF Status=Status::Open THEN BEGIN
               TransportReqEditable:=FALSE;
               CommencementEditable:=TRUE;
               DensitationEditable:=TRUE;
               VehicleEditable:=TRUE;
               DriverEditable:=TRUE;
               allocatedbyEditable:=FALSE;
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
               authorisedEditable:=FALSE;
              line:=TRUE;
        END;
         IF Status=Status::"Pending Approval" THEN BEGIN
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
              JourneyEditable:=FALSE;
              openingMileageEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              authorisedEditable:=FALSE;
              END;
           IF Status=Status::Approved THEN BEGIN
              TransportReqEditable:=FALSE;
              CommencementEditable:=FALSE;
              DensitationEditable:=FALSE;
              VehicleEditable:=FALSE;
              DriverEditable:=FALSE;
              allocatedbyEditable:=FALSE;
              closingMileageEditable:=FALSE;
              DriverNameEditable:=FALSE;
              DepartmentEditable:=FALSE;
              loadedEditable:=TRUE;
              workticketEditable:=TRUE;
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
              line:=FALSE;
              END;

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
              JourneyEditable:=FALSE;
              openingMileageEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              NoofDaysEditable:=FALSE;
              purposeEditable:=FALSE;
              authorisedEditable:=FALSE;
              line:=FALSE;
              END
    end;
}
