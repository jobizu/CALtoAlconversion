table 59008 "Dialy Work Ticket Header"
{

    fields
    {
        field(1; "Daily Work Ticket"; Code[30])
        {
        }
        field(2; "Vehicle Allocated"; Code[20])
        {
            TableRelation = "Fleet Vehicles."."Registration No.";

            trigger OnValidate()
            begin
                //Check for existing Workticket with the vehicle not closed
                   Wticket.RESET;
                   Wticket.SETRANGE(Wticket."Vehicle Allocated","Vehicle Allocated");
                   IF Wticket.FIND('-') THEN BEGIN
                     REPEAT
                      IF (Wticket.Status<>Wticket.Status::Rejected) AND (Wticket."Daily Work Ticket"<>"Daily Work Ticket") THEN
                         ERROR('There are Unclosed W/Tickets for Vehicle No',"Vehicle Allocated")
                     UNTIL Wticket.NEXT=0;
                   END;

                //Load Driver Allocated from Rotation details

                  /* Vehicleallocated.RESET;
                   Vehicleallocated.SETRANGE(Vehicleallocated."Vehicle Registration No.","Vehicle Allocated");
                   IF Vehicleallocated.FIND('-') THEN BEGIN
                   REPEAT
                        IF ("Date of Request">=Vehicleallocated."From Date") AND ("Date of Request"<=Vehicleallocated."To Date") THEN BEGIN
                            "Driver Allocated":=Vehicleallocated.Driver;
                             VALIDATE("Driver Allocated");
                        END;
                   UNTIL Vehicleallocated.NEXT=0;
                   END;*/
                //Get Previous Mileage
                 WshpFA.RESET;
                 WshpFA.SETRANGE(WshpFA."Registration No.","Vehicle Allocated");
                 IF WshpFA.FIND('-') THEN BEGIN
                    IF   WshpFA."Current Reading" = 0 THEN BEGIN
                        // WshpFA.TESTFIELD("Start Reading");
                        "Opening Odometer":=WshpFA."Start Reading";
                    END ELSE BEGIN
                         "Opening Odometer":=WshpFA."Current Reading";
                    END;
                 END;
            end;
        }
        field(3; "Driver Allocated"; Code[20])
        {
            TableRelation = "Vehicle Drivers".Driver;

            trigger OnValidate()
            begin
                IF  HrEmployee.GET("Driver Allocated") THEN BEGIN
                 "Driver Name":=HrEmployee."First Name"+' '+HrEmployee."Middle Name"+' '+HrEmployee."Last Name";
                END;
            end;
        }
        field(4; "Date of Request"; Date)
        {
        }
        field(5; Status; Option)
        {
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Cancelled,Closed;
        }
        field(6; "No. Series"; Code[50])
        {
            Description = 'Stores the number series in the database';
        }
        field(7; Comments; Text[250])
        {
        }
        field(8; Department; Code[20])
        {
        }
        field(9; "Driver Name"; Text[250])
        {
        }
        field(10; "Closed by"; Code[20])
        {
        }
        field(11; "Date Closed"; Date)
        {
        }
        field(12; "Opening Odometer"; Decimal)
        {
            DecimalPlaces = 0 : 0;
        }
        field(13; "Closing Odometer"; Decimal)
        {
            DecimalPlaces = 0 : 0;
        }
        field(14; "Created By"; Code[30])
        {
        }
        field(15; "Date Created"; Date)
        {
        }
        field(16; "Time Created"; Time)
        {
        }
        field(17; "Total Km's Covered"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Work Ticket Lines"."Total Kilometres" where("Daily Work Ticket" = field("Daily Work Ticket")));
            DecimalPlaces = 0 : 0;
        }
    }
    keys
    {
        key(Key1; "Daily Work Ticket")
        {
            Clustered = true;
        }
    }

    var
        FltMgtSetup: Record "Fleet Management Setup";
        NoSeriesMgt: Codeunit "No. Series";
        HrEmployee: Record Employee;
        Vehicleallocated: Record "Fixed Asset";
        VehicleAllocateDpt: Record "Department Vehicle Allocation";
        Usersetup: Record "User Setup";
        Wticket: Record "Dialy Work Ticket Header";
        WshpFA: Record "Fleet Vehicles.";

    trigger OnInsert()
    begin
        IF "Daily Work Ticket" = '' THEN BEGIN
             FltMgtSetup.GET;
             FltMgtSetup.TESTFIELD(FltMgtSetup."Daily Work Ticket");
             if "Daily Work Ticket" = '' then begin
                 "No. Series" := FltMgtSetup."Daily Work Ticket";
                 if NoSeriesMgt.AreRelated(FltMgtSetup."Daily Work Ticket", xRec."No. Series") then
                     "No. Series" := xRec."No. Series";
                 "Daily Work Ticket" := NoSeriesMgt.GetNextNo("No. Series", 0D);
             end else
                 NoSeriesMgt.TestManual(FltMgtSetup."Daily Work Ticket");
        END;
        "Created By":=USERID;
        "Date Created":=TODAY;
        "Time Created":=TIME;
    end;
}
