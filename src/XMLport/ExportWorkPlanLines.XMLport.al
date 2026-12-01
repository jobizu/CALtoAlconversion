xmlport 80000 "Export Work Plan Lines"
{
    Caption = 'Export Work Plan Lines';
    Direction = Export;
    FormatEvaluate = Legacy;
    TextEncoding = WINDOWS;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Strategy Workplan Lines"; "Strategy Workplan Lines")
            {
                XmlName = 'workplanLines';
                AutoUpdate = true;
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
                }
                fieldelement(Budgets; "Strategy Workplan Lines"."Imported Annual Budget Est.")
                {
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
