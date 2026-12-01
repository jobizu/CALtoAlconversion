xmlport 60010 "Bd Employee Import"
{
    Format = VariableText;
    FieldSeparator = '<,>';

    schema
    {
        textelement(Root)
        {
            tableelement("Very Temporary"; "Missing Table 77777")
            {
                XmlName = 'Employee';
                fieldelement(No; "Very Temporary".Field10)
                {
                    XmlName = 'No.';
                }
                fieldelement(FirstName; "Very Temporary".Field20)
                {
                }
            }
        }
    }
}
