xmlport 50006 Emloyees
{
    Direction = Import;
    Format = VariableText;

    schema
    {
        textelement(employees)
        {
            tableelement(Employee; Employee)
            {
                XmlName = 'emp';
                AutoUpdate = true;
                fieldelement(nos; Employee."No.")
                {
                    Width = 10;
                }
                fieldelement(employeeBank; Employee."Bank Branch")
                {
                }
            }
        }
    }
}
