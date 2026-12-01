xmlport 56011 "FA Dep Lines"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("FA Depreciation Book"; "FA Depreciation Book")
            {
                XmlName = 'FADEPLINES';
                fieldelement(FANo; "FA Depreciation Book"."FA No.")
                {
                }
                fieldelement(DepBook; "FA Depreciation Book"."Depreciation Book Code")
                {
                }
                fieldelement(FAPostGrp; "FA Depreciation Book"."FA Posting Group")
                {
                }
                fieldelement(DepMeth; "FA Depreciation Book"."Depreciation Method")
                {
                }
                fieldelement(DepStartDate; "FA Depreciation Book"."Depreciation Starting Date")
                {
                }
                fieldelement(NoOfYears; "FA Depreciation Book"."No. of Depreciation Years")
                {
                }
                fieldelement(Percent; "FA Depreciation Book"."Straight-Line %")
                {
                }

                trigger OnAfterInsertRecord()
                begin

                    "FA Depreciation Book".VALIDATE("FA Depreciation Book"."FA No.");
                    "FA Depreciation Book".VALIDATE("FA Depreciation Book"."Depreciation Book Code");
                    "FA Depreciation Book".VALIDATE("FA Depreciation Book"."FA Posting Group");
                    "FA Depreciation Book".VALIDATE("FA Depreciation Book"."Depreciation Method");
                    "FA Depreciation Book".VALIDATE("FA Depreciation Book"."Depreciation Starting Date");
                    "FA Depreciation Book".VALIDATE("FA Depreciation Book"."No. of Depreciation Years");
                end;
            }
        }
    }
}
