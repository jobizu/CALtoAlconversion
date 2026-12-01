xmlport 50002 "Import Items"
{
    Direction = Import;
    FormatEvaluate = Xml;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Item; Item)
            {
                AutoUpdate = true;
                AutoReplace = false;
                fieldelement(No; Item."No.")
                {
                }
                fieldelement(Category; Item."Item Category Code")
                {
                }
                fieldelement(GenProd; Item."Gen. Prod. Posting Group")
                {
                }
                fieldelement(InvPG; Item."Inventory Posting Group")
                {
                }

                trigger OnAfterInsertRecord()
                begin
                      /* Item.VALIDATE(Item."No.");
                       Item.VALIDATE(Item.Description);

                    UNIT.INIT;
                    UNIT."Item No.":=Item."No.";
                    UNIT.Code:=Item."Base Unit of Measure";
                    UNIT.VALIDATE(UNIT.Code);
                    UNIT."Qty. per Unit of Measure":=1;
                    UNIT.INSERT;

                       Item.VALIDATE(Item."Item Category Code");
                       Item.VALIDATE(Item."Product Group Code");
                       */

                    //Ushindi......30th June 2019
                    Item.VALIDATE(Item."No.");
                    Item.VALIDATE(Item."Item Category Code");
                    Item.VALIDATE(Item."Gen. Prod. Posting Group");
                    Item.VALIDATE(Item."Inventory Posting Group");

                       /*
                         Item.VALIDATE(Item."Reordering Policy");
                          Item.VALIDATE(Item."Reorder Point");
                           Item.VALIDATE(Item."Reorder Quantity");
                            Item.VALIDATE(Item."Time Bucket");
                             */
                       Item.VALIDATE(Item."Inventory Posting Group");
                       Item.VALIDATE(Item."VAT Prod. Posting Group");
                       Item.VALIDATE(Item."Gen. Prod. Posting Group");
                       Item.VALIDATE(Item."Costing Method");
                      //  Item.VALIDATE(Item."Sales Unit of Measure");
                       //  Item.VALIDATE(Item."Purch. Unit of Measure");
                end;

                trigger OnBeforeModifyRecord()
                begin
                       /*Item.VALIDATE(Item."No.");
                       Item.VALIDATE(Item.Description);

                    UNIT.INIT;
                    UNIT."Item No.":=Item."No.";
                    UNIT.Code:=Item."Base Unit of Measure";
                    UNIT.VALIDATE(UNIT.Code);
                    UNIT."Qty. per Unit of Measure":=1;
                    UNIT.INSERT;

                       Item.VALIDATE(Item."Item Category Code");
                       Item.VALIDATE(Item."Product Group Code");
                       Item.VALIDATE(Item."Inventory Posting Group");
                       Item.VALIDATE(Item."VAT Prod. Posting Group");
                       Item.VALIDATE(Item."Gen. Prod. Posting Group");
                       Item.VALIDATE(Item."Costing Method");
                      //  Item.VALIDATE(Item."Sales Unit of Measure");
                       //  Item.VALIDATE(Item."Purch. Unit of Measure");
                       */
                       //Ushindi......30th June 2019
                    Item.VALIDATE(Item."No.");
                    Item.VALIDATE(Item."Item Category Code");
                    Item.VALIDATE(Item."Gen. Prod. Posting Group");
                    Item.VALIDATE(Item."Inventory Posting Group");
                end;
            }
        }
    }

    var
        UNIT: Record "Item Unit of Measure";
}
