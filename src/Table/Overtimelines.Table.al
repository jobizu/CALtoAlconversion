table 69127 "Overtime lines"
{

    fields
    {
        field(1; "EmpNo."; Code[10])
        {
        }
        field(2; Day; Date)
        {
        }
        field(3; "Start Time"; Time)
        {

            trigger OnValidate()
            begin

                TESTFIELD(Day);
                TESTFIELD("Overtime Type");

                IF ("End Time"<>0T) AND ("Start Time"<>0T) THEN
                value:=("End Time"-"Start Time");

                IF value<>0 THEN
                  Hours:=value/3600000 ;
            end;
        }
        field(4; "End Time"; Time)
        {

            trigger OnValidate()
            begin

                TESTFIELD(Day);
                TESTFIELD("Overtime Type");

                IF "End Time"<"Start Time" THEN
                  ERROR('End Time can not be less than the start time enter right time');

                IF "End Time"="Start Time" THEN
                  ERROR('Time to can not beequal to time from enter right time');
                  IF ("End Time"<>0T) AND ("Start Time"<>0T) THEN
                value:="End Time"-"Start Time";
                IF value<>0 THEN
                 Hours:= value/3600000;
            end;
        }
        field(5; "Work Done"; Text[150])
        {
        }
        field(6; "Application Code"; Code[10])
        {
        }
        field(13; "Overtime Type"; Option)
        {
            OptionMembers = " ",Weekend,Holiday,"Extra Hours";
        }
        field(14; Hours; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Application Code", "EmpNo.", Day, "Start Time")
        {
            Clustered = true;
        }
    }

    var
        Overtim: Record "Overtime Header";
        OvertimD: Record "Overtime lines";
        value: Decimal;
}
