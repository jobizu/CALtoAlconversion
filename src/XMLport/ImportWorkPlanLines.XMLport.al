xmlport 80001 "Import Work Plan Lines"
{
    Caption = 'Import Work Plan Lines';
    Direction = Import;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Strategy Workplan Lines"; "Strategy Workplan Lines")
            {
                XmlName = 'workplanLines';
                AutoReplace = true;
                fieldelement(No; "Strategy Workplan Lines".No)
                {
                }
                fieldelement(Strategy; "Strategy Workplan Lines"."Strategy Plan ID")
                {
                }
                fieldelement(Activity; "Strategy Workplan Lines"."Activity ID")
                {
                }
                fieldelement(Targets; "Strategy Workplan Lines"."Imported Annual Target Qty")
                {
                    FieldValidate = Yes;
                }
                fieldelement(Budgets; "Strategy Workplan Lines"."Imported Annual Budget Est.")
                {
                    FieldValidate = Yes;
                }
                fieldelement(Directorate; "Strategy Workplan Lines"."Primary Directorate")
                {
                }
                fieldelement(Department; "Strategy Workplan Lines"."Primary Department")
                {
                }
            }
        }
    }

    var
        I: Integer;
}
