tableextension 50048 "Inventory Setup Ext" extends "Inventory Setup"
{
    fields
    {
        field(50003; "Item Jnl Template"; Code[10])
        {
            TableRelation = "Item Journal Template";
        }
        field(50004; "Item Jnl Batch"; Code[10])
        {
            TableRelation = "Item Journal Batch".Name;
        }
    }
}
