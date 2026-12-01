table 59073 "File Types SetUp"
{
    Caption = 'File Type';

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'File Type Code';
        }
        field(2; Description; Text[100])
        {
            Caption = 'File Type Description';
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}
