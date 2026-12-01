tableextension 50031 "Resource Cost Ext" extends "Resource Cost"
{
    fields
    {
        field(50001; "Consumption Rate"; Decimal)
        {
            Description = '//To assist in Fuel Consumption of the Machines';
        }
        field(50002; "Currency code"; Code[20])
        {
            TableRelation = Currency;
        }
    }
}
