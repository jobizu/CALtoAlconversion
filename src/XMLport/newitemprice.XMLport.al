xmlport 50004 newitemprice
{
    Direction = Import;
    Format = FixedText;

    schema
    {
        textelement(Itemprices)
        {
            tableelement(Item; Item)
            {
                XmlName = 'Itemrecord';
                AutoUpdate = true;
                fieldelement(no; Item."No.")
                {
                    Width = 8;
                }
                fieldelement(price; Item."Unit Price")
                {
                    Width = 10;
                }
            }
        }
    }
}
