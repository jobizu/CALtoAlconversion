table 59000 "Vehicle Accident Details"
{

    fields
    {
        field(1; RegNo; Code[10])
        {
        }
        field(2; Driver; Code[10])
        {
            TableRelation = "Vehicle Drivers".Driver;

            trigger OnValidate()
            begin
                FleetDriver.RESET;
                FleetDriver.SETRANGE(FleetDriver.Driver,Driver);
                IF FleetDriver.FIND('-') THEN
                "Driver Names":=FleetDriver."Driver Name";
            end;
        }
        field(3; "Accident date"; Date)
        {
        }
        field(4; "Accident Details"; Text[50])
        {
        }
        field(5; "Driver Names"; Text[30])
        {
        }
        field(6; No; Code[10])
        {
        }
        field(7; "Police Obstract No"; Code[30])
        {
        }
    }
    keys
    {
        key(Key1; "Accident date", Driver, RegNo)
        {
            Clustered = true;
        }
    }

    var
        FleetDriver: Record "Vehicle Drivers";
}
