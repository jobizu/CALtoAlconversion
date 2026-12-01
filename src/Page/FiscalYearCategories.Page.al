page 70003 "Fiscal Year Categories"
{
    SourceTable = "Procurement Category Header";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                field("Fiscal Year"; "Fiscal Year")
                {
                }
                field(Category; Category)
                {
                }
                field("Category Name"; "Category Name")
                {
                }
                field("No of Prequalified Suppliers"; "No of Prequalified Suppliers")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000010)
            {
                Caption = 'Pre-Qualified Suppliers';
                action(Action1000000011)
                {
                    RunObject = page "Pre Qualified Suppliers";
                    Caption = 'List';
                    RunPageLink = "Fiscal Year" = field("Fiscal Year"), Category = field(Category);
                }
                action("Generate Prequalification")
                {

                    trigger OnAction()
                    begin

                        Prequalification.RUNMODAL;
                        CLEAR(Prequalification);
                    end;
                }
                action("Copy Prequalified Suppliers")
                {

                    trigger OnAction()
                    begin

                        PrequalifiedSuppliers.RUNMODAL;
                        CLEAR(PrequalifiedSuppliers);
                    end;
                }
                action("Load Prequlified Suppliers")
                {

                    trigger OnAction()
                    var
                        Vend: Record Vendor;
                    begin
                        Vend.RESET;
                        Vend.SETFILTER("Supplier Category",'<>%1','');
                        IF Vend.FINDSET THEN BEGIN
                          REPEAT
                        //TESTFIELD("Company PIN No");
                          //MESSAGE('Test %1',vend."No.");
                        Prequalifiedlist.RESET;
                        Prequalifiedlist.SETRANGE("Vendor No",Vend."No.");
                        Prequalifiedlist.SETRANGE(Category,Vend."Supplier Category");
                        Prequalifiedlist.SETRANGE("Fiscal Year",'2020/2021');
                        Prequalifiedlist.SETRANGE(Name,Vend.Name);
                        IF Prequalifiedlist.FINDSET =FALSE THEN BEGIN

                        /*Vendor.RESET;
                        Vendor.SETRANGE("PIN Number",Prequalifiedlist."Company PIN No");
                        IF Vendor.FINDSET THEN
                          ERROR('The supplier %1 has already been created',Vendor."No.");*/

                        Prequalifiedlist.INIT;
                        Prequalifiedlist."Fiscal Year":='2020/2021';
                        Prequalifiedlist."Vendor No":=Vend."No.";
                        Prequalifiedlist.Name:=Vend.Name;
                        Prequalifiedlist."Physical Address":=Vend.Address;
                        Prequalifiedlist."Postal Address":=Vend."Address 2";
                        Prequalifiedlist."E-mail":=Vend."E-Mail";
                        Prequalifiedlist."Telephone No":=Vend."Phone No.";
                        Prequalifiedlist."Mobile No":=Vend."Telex No.";
                        Prequalifiedlist."Contact Person":=Vend.Contact;
                        Prequalifiedlist."KBA Bank Code":=Vend."KBA Code";
                        Prequalifiedlist."KBA Branch Code":=Vend."KBA Branch Code";
                        Prequalifiedlist."Bank account No":=Vend."Our Account No.";
                        Prequalifiedlist."Vendor Type":=Vend."Vendor Type";
                        Prequalifiedlist."VAT Registration No":=Vend."VAT Registration No.";
                        Prequalifiedlist."Maximum Order Amount":=Vend."Maximum Order Amount";
                        Prequalifiedlist."Minimum Order Amount":=Vend."Minimum Order Amount";
                        Prequalifiedlist."Maximum Order Quantity":=Vend."Maximum Order Quantity";
                        Prequalifiedlist."Minimum Order Quantity":=Vend."Minimum Order Quantity";
                        Prequalifiedlist."Company PIN No":=Vend."PIN Number";
                        Prequalifiedlist.Category:=Vend."Supplier Category";
                        Prequalifiedlist."Pre Qualified":=TRUE;
                        //MESSAGE('Test %1',vend."No.");
                        /*IF CategoryRec.GET(Prequalifiedlist.Category) THEN
                        BEGIN
                        Vend."Gen. Bus. Posting Group":=CategoryRec."Gen. Bus. Posting Group";
                        Vend."VAT Bus. Posting Group":=CategoryRec."VAT Bus. Posting Group";
                        Vend."Vendor Posting Group":=CategoryRec."Vendor Posting Group";
                        END;*/
                        Prequalifiedlist.INSERT(TRUE);

                        END;
                        UNTIL Vend.NEXT=0;
                        END;
                        /*
                        Prequalifiedlist."Vendor No":=Vend."No.";
                        Prequalifiedlist.MODIFY;
                        MESSAGE('Supplier %1 has been created succesfully',Vend."No.")*/
                    end;
                }
            }
        }
    }

    var
        Prequalification: Report "Prequalification Category";
        PrequalifiedSuppliers: Report "Purchase Requisition Report";
        Prequalifiedlist: Record "Prequalified Suppliers1";
}
