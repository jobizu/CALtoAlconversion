tableextension 50092 "Item Category Ext" extends "Item Category"
{
    fields
    {
        field(50013; "Item No"; Code[20])
        {
            // Field ID 13 in the C/AL database (outside the extension ID range).
            TableRelation = Item;
            DataClassification = ToBeClassified;
        }
    }
}
