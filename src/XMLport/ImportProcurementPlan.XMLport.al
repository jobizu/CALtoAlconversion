xmlport 50020 "Import Procurement Plan"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Procurement Plan"; "Procurement Plan 1")
            {
                XmlName = 'ProcurementPlan';
                fieldelement(PlanYear; "Procurement Plan"."Plan Year")
                {
                }
                fieldelement(PlanItemNo; "Procurement Plan"."Plan Item No")
                {
                }
                fieldelement(Dept; "Procurement Plan"."Department Code")
                {
                }
                fieldelement(ProcurementType; "Procurement Plan"."Procurement Type")
                {
                }
                fieldelement(Quantity; "Procurement Plan".Quantity)
                {
                }
                fieldelement(UnitPrice; "Procurement Plan"."Unit Cost")
                {
                }
                fieldelement(FundingSource; "Procurement Plan"."Funding Source Code")
                {
                }
                fieldelement(Marginofpreference; "Procurement Plan"."Margin of preference for Local")
                {
                }
            }
        }
    }
}
