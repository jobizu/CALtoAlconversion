xmlport 56010 "FA Import"
{
    FormatEvaluate = Legacy;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Fixed Asset"; "Fixed Asset")
            {
                XmlName = 'FA';
                fieldelement(no; "Fixed Asset"."No.")
                {
                }
                fieldelement(Barcode; "Fixed Asset".Barcode)
                {
                }
                fieldelement(Desc; "Fixed Asset".Description)
                {
                }
                fieldelement(SerialNo; "Fixed Asset"."Serial No.")
                {
                }
                fieldelement(MainLoc; "Fixed Asset"."Main Location")
                {
                }
                fieldelement(SubLoc; "Fixed Asset"."Sub Location")
                {
                }
                fieldelement(Dep; "Fixed Asset".Dep)
                {
                }
                fieldelement(Room; "Fixed Asset".Room)
                {
                }
                fieldelement(User; "Fixed Asset".user)
                {
                }
                fieldelement(Category; "Fixed Asset"."FA Class Code")
                {
                }
                fieldelement(SubCat; "Fixed Asset"."FA Subclass Code")
                {
                }
            }
        }
    }
}
