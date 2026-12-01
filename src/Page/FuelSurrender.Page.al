page 57089 "Fuel Surrender"
{
    SourceTable = "Project Members";
    SourceTableView = where(Type = const(Machine));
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
                        IF Type=Type::Person THEN
                         BEGIN
                          Show:=TRUE;
                          ERROR(Text000);
                         END;
                    end;
                }
                field("Expense Type"; "Expense Type")
                {
                }
                field("No."; "No.")
                {
                    ShowMandatory = true;
                }
                field(Name; Name)
                {
                }
                field("Task No."; "Task No.")
                {
                }
                field("Tasks to Carry Out"; "Tasks to Carry Out")
                {
                }
                field("Work Type"; "Work Type")
                {
                    ShowMandatory = true;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Consumption Rate"; "Consumption Rate")
                {
                    Enabled = true;
                    Editable = true;
                }
                field(Distance; "Time Period")
                {
                    ShowMandatory = true;
                }
                field("Actual Distance covered"; "Actual Distance covered")
                {
                }
                field("Expected  Cost"; "Expected Maintenance Cost")
                {
                    Visible = true;
                }
                field("Actual Maintanance Costs"; "Actual Maintanance Costs")
                {
                }
                field(Total; "Entitlement")
                {
                    Visible = Show;
                }
                field("Expected Output"; "Expected Output")
                {
                    Visible = Show;
                }
                field(Delivery; Delivery)
                {
                    Visible = Show;
                }
                field("Last Maintenance Cost"; "Last Maintenance Cost")
                {
                    Visible = true;
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                    Visible = Show;
                }
            }
        }
    }

    var
        Show: Boolean;
        Text000: Label 'You cannot enter Person under Fuel';

    trigger OnOpenPage()
    begin
        CALCFIELDS(Project);
    end;

    trigger OnAfterGetRecord()
    begin
        CALCFIELDS(Project);
        IF Type=Type::Person THEN
          Show:=TRUE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        CALCFIELDS(Project);
        Type:=Type::Machine;
    end;
}
