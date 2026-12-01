table 56065 "Computer Specifications"
{

    fields
    {
        field(1; "Specs type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,RAM,Processor,HardDisk,Manufacturer,Model,Operating System';
            OptionMembers = " ",RAM,Processor,HardDisk,Manufacturer,Model,"Operating System";
        }
        field(2; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[50])
        {
            DataClassification = ToBeClassified;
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
