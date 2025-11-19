namespace app.fashionShop;
using { Currency } from '@sap/cds/common';

type Flag : String(1);


entity Sections{
    key id:UUID @(title:'Section ID');
        name:String(16) @(title:'Section Name');
        description:String(64) @(title:'Section Description');

}

entity Fashion_Types{
    key id:UUID @(title:'Fashion Type ID');
        section: Association to Sections @(title:'Section ID');
        typename:String(16) @(title:'Fashion Type Name');
        description:String(64) @(title:'Fashion Type Desccription');
}


entity Fashion_Items{
    key id:UUID @(title:'Fashion Item ID');
        fashionType: Association to Fashion_Types @(title:'Fashion Type ID');
        itemname:String(16) @(title:'Fashion Item Name');
        brand:String(16) @(title:'Brand');
        size:String(8) @(title:'Size');
        material:String(16) @(title:'Material');
        price:String(10) @(title:'Price');
        Currency:Currency @(title:'Currency');
        isAvalable:Flag @(title:'Is Available?');
}

view YC_FashionShop as select  from  Fashion_Items as fItem{

    fItem.fashionType.section.id as  selectionId,
    fItem.fashionType.section.name as  selectionName,
    fItem.fashionType.section.description as  selectionDescription,
    fItem.fashionType.id  as fashionTypeId,
    fItem.fashionType.description as fashionTypeDescription,
    fItem.id as fashionItemId,
    fItem.itemname as fashionItemName,
    fItem.brand  as brand,
    fItem.size as size,
    fItem.material as material,
    fItem.price as price,
    fItem.Currency as currecy,
    fItem.isAvalable as isAvailable,

    concat(fItem.brand, concat(' ',fItem.itemname) ) as itemDetails : String(32),
    case
        when fItem.price >= 500  then 'Premium'
        when fItem.price >= 100  and fItem.price < 500 then 'Mid-Range'
        else  'Low-Range'
        end as priceRange: String(10)

} where fItem.isAvalable = 'X';

view YC_FashionType as select from Fashion_Types as fType{

    fType.id as fashionTypeID,
    fType.typename as fashionTypeName,
    fType.section.name as sectionName
};


