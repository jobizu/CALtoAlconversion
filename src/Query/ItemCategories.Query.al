query 55026 ItemCategories
{

    elements
    {
        dataitem(Item_Category; "Item Category")
        {
            DataItemTableFilter = Indentation = filter(2);
            column(Code; Code)
            {
            }
            column(Parent_Category; "Parent Category")
            {
            }
            column(Description; Description)
            {
            }
            column(Indentation; Indentation)
            {
            }
            column(Presentation_Order; "Presentation Order")
            {
            }
            column(Has_Children; "Has Children")
            {
            }
            column(Last_Modified_Date_Time; "Last Modified Date Time")
            {
            }
            // BC29: The source of a Column or Filter must be a field defined on the table referenced by its parent DataItem
            // column(Id; Id)
            // {
            // }
        }
    }
}
