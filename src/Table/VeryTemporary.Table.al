table 77777 "Very Temporary"
{
    // Recreated for xmlport 60010 "Bd Employee Import": the table was referenced in the C/AL
    // database but was not part of the export. Fields match the xmlport's source fields.
    Caption = 'Very Temporary';
    DataClassification = CustomerContent;

    fields
    {
        field(10; Field10; Code[20])
        {
            Caption = 'No.';
        }
        field(20; Field20; Code[50])
        {
            Caption = 'First Name';
        }
    }

    keys
    {
        key(PK; Field10)
        {
            Clustered = true;
        }
    }
}
