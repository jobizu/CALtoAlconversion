page 57052 Fuel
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
                    Visible = false;

                    trigger OnValidate()
                    begin
                        IF Type=Type::Person THEN
                         BEGIN
                          Show:=TRUE;
                          ERROR(Text000);
                         END;
                    end;
                }
                field("Work Type"; "Work Type")
                {
                    ShowMandatory = true;
                }
                field("No."; "No.")
                {
                    ShowMandatory = true;
                }
                field(Name; Name)
                {
                }
                field("Expense Type"; "Expense Type")
                {
                }
                field("Task No."; "Task No.")
                {
                    Visible = false;
                }
                field("Tasks to Carry Out"; "Tasks to Carry Out")
                {
                    Visible = false;
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Consumption Rate"; "Consumption Rate")
                {
                    Enabled = true;
                    Editable = true;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
                }
                field(Mileage; "Time Period")
                {
                    ShowMandatory = true;
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                    Visible = Show;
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
                    Visible = false;
                }
                field("Expected  Cost"; "Expected Maintenance Cost")
                {
                    Visible = true;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                    end;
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
