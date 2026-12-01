page 57085 "Project Surrender Team"
{
    SourceTable = "Project Members";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {

                    trigger OnValidate()
                    begin
                        IF Type=Type::Machine THEN
                          Show:=TRUE;
                    end;
                }
                field("No."; "No.")
                {
                }
                field("Task No."; "Task No.")
                {
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("Work Type"; "Work Type")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Actual Time Period"; "Actual Time Period")
                {
                }
                field("Time Period"; "Time Period")
                {
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    Enabled = false;
                }
                field("Daily Rate"; "Entitlement")
                {
                }
                field("Actual Spent"; "Actual Spent")
                {
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                }
                field("Tasks to Carry Out"; "Tasks to Carry Out")
                {
                }
                field("Expected Output"; "Expected Output")
                {
                }
                field(Delivery; Delivery)
                {
                }
                field("Last Maintenance Cost"; "Last Maintenance Cost")
                {
                    Editable = show;
                }
                field("Expected Maintenance Cost"; "Expected Maintenance Cost")
                {
                    Editable = Show;
                }
            }
        }
    }

    var
        Show: Boolean;

    trigger OnAfterGetRecord()
    begin
        IF Type=Type::Machine THEN
          Show:=TRUE;
    end;
}
