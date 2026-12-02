query 55027 FundCode
{

    elements
    {
        dataitem(Dimension_Value; "Dimension Value")
        {
            DataItemTableFilter = "Global Dimension No." = filter(2);
            column(Dimension_Code; "Dimension Code")
            {
            }
            column(Code; Code)
            {
            }
            column(Name; Name)
            {
            }
            column(Dimension_Value_Type; "Dimension Value Type")
            {
            }
            column(Totaling; Totaling)
            {
            }
            column(Blocked; Blocked)
            {
            }
            column(Consolidation_Code; "Consolidation Code")
            {
            }
            column(Indentation; Indentation)
            {
            }
            column(Global_Dimension_No; "Global Dimension No.")
            {
            }
            column(Map_to_IC_Dimension_Code; "Map-to IC Dimension Code")
            {
            }
            column(Map_to_IC_Dimension_Value_Code; "Map-to IC Dimension Value Code")
            {
            }
            column(Dimension_Value_ID; "Dimension Value ID")
            {
            }
            // BC29: The source of a Column or Filter must be a field defined on the table referenced by its parent DataItem
            // column(Id; Id)
            // {
            // }
            column(Last_Modified_Date_Time; "Last Modified Date Time")
            {
            }
        }
    }
}
