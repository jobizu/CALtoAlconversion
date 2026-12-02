table 70122 "Works Category"
{

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Parent Category"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Indentation; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Presentation Order"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Has Children"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Last Modified Date Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Id; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Default Road Project Group"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Planning & Design,Construction,Asset Management,Studies and Surveys';
            OptionMembers = "Planning & Design",Construction,"Asset Management","Studies and Surveys";
        }
        field(10; "Road Project Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,New Construction,Structure Construction,Routine Maintenance,Periodic Maintenance,Spot Improvement,Rehabilitation Work,Asset Protection,Studies & Surveys,Design Works';
            OptionMembers = " ","New Construction","Structure Construction","Routine Maintenance","Periodic Maintenance","Spot Improvement","Rehabilitation Work","Asset Protection","Studies & Surveys","Design Works";
        }
        field(11; "Default BoQ Template Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Default Directorate"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Default Department"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        // BC29: Codeunit 'Missing Codeunit 70005' is missing
        // ItemCategoryManagement: Codeunit "Missing Codeunit 70005";
        CyclicInheritanceErr: Label 'An item category cannot be a parent of itself or any of its children.';
        DeleteWithChildrenErr: Label 'You cannot delete this item category because it has child item categories.';
        DeleteItemInheritedAttributesQst: Label 'One or more items belong to item category ''''%1''''.\\Do you want to delete the inherited item attributes for the items in question? ';

    procedure HasChildren(): Boolean
    var
        ItemCategory: Record "Works Category";
    begin
        ItemCategory.SETRANGE("Parent Category",Code);
        EXIT(NOT ItemCategory.ISEMPTY)
    end;

    local procedure UpdatePresentationOrderAfterTheTrigger()
    begin
        // BC29: Codeunit 70005 is missing
        // IF BINDSUBSCRIPTION(ItemCategoryManagement) THEN;
    end;

    procedure GetStyleText(): Text
    begin
        IF Indentation = 0 THEN
          EXIT('Strong');

        IF "Has Children" THEN
          EXIT('Strong');

        EXIT('');
    end;

    local procedure UpdateDeletedCategoryItems()
    var
        CategoryItem: Record Item;
        TempCategoryItemAttributeValue: Record "Item Attribute Value" temporary;
        ItemAttributeManagement: Codeunit "Item Attribute Management";
        DeleteItemInheritedAttributes: Boolean;
    begin
        CategoryItem.SETRANGE("Item Category Code",Code);
        IF CategoryItem.ISEMPTY THEN
          EXIT;
        DeleteItemInheritedAttributes := CONFIRM(STRSUBSTNO(DeleteItemInheritedAttributesQst,Code));
        IF DeleteItemInheritedAttributes THEN
          TempCategoryItemAttributeValue.LoadCategoryAttributesFactBoxData(Code);
        IF CategoryItem.FIND('-') THEN
          REPEAT
            CategoryItem.VALIDATE("Item Category Code",'');
            CategoryItem.MODIFY;
            IF DeleteItemInheritedAttributes THEN
              ItemAttributeManagement.DeleteItemAttributeValueMapping(CategoryItem,TempCategoryItemAttributeValue);
          UNTIL CategoryItem.NEXT = 0;
    end;

    local procedure DeleteAssignedAttributes()
    var
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
    begin
        ItemAttributeValueMapping.SETRANGE("Table ID",DATABASE::"Item Category");
        ItemAttributeValueMapping.SETRANGE("No.",Code);
        ItemAttributeValueMapping.DELETEALL;
    end;
}
