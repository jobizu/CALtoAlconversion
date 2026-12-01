table 59001 "Vehicle Fuel Card Lines"
{

    fields
    {
        field(1; "No."; Code[20])
        {

            trigger OnValidate()
            begin
                /*FHead.RESET;
                FHead.SETRANGE(FHead.No,"No.");
                IF FHead.FIND('-') THEN
                  BEGIN
                     VALIDATE("No.",FHead.No);
                  END;*/
            end;
        }
        field(2; "Reciept No"; Code[20])
        {
        }
        field(3; Amount; Decimal)
        {
        }
        field(4; "Date of Filling"; Date)
        {
        }
        field(5; Driver; Text[30])
        {
            TableRelation = "Vehicle Drivers";

            trigger OnValidate()
            begin
                FleetDriver.RESET;
                FleetDriver.SETRANGE(FleetDriver.Driver,Driver);
                IF FleetDriver.FIND('-') THEN
                "Driver Names":=FleetDriver."Driver Name";
            end;
        }
        field(6; "Driver Names"; Text[30])
        {
        }
        field(7; "Vehicle RegNo"; Code[20])
        {
            TableRelation = "Fleet Vehicles."."Registration No.";

            trigger OnValidate()
            begin
                VMake.RESET;
                VMake.SETRANGE(VMake."Registration No.","Vehicle RegNo");
                IF VMake.FIND('-') THEN
                "vehicle Make":=VMake.Make;
            end;
        }
        field(8; "vehicle Make"; Text[30])
        {
        }
    }
    keys
    {
        key(Key1; "Reciept No", "No.")
        {
            Clustered = true;
        }
    }

    var
        FHead: Record "Fuel Card";
        FleetDriver: Record "Vehicle Drivers";
        VMake: Record "Fleet Vehicles.";
}
