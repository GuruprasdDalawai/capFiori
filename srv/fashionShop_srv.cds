using app.fashionShop from '../db/fashionShop';

service fashionShop_service {
    entity Sections        as projection on fashionShop.Sections;

    @cds.redirection.target: true
    entity Fashion_Types   as projection on fashionShop.Fashion_Types;

    entity Fashion_Items   as projection on fashionShop.Fashion_Items;
    entity Srv_fashionshop as projection on fashionShop.YC_FashionShop;
    entity F4_fashiontype  as projection on fashionShop.YC_FashionType;

}

@odata.draft.enabled
annotate fashionShop.Fashion_Items with @(UI: {
    CreateHidden           : false,
    UpdateHidden           : false,
    DeleteHidden           : false,

    HeaderInfo             : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Online fashion shop',
        TypeNamePlural: 'Online fashion shop',
        Title         : {Value: itemname},
        Description   : {value: 'Online fashion shop'},
    },

    SelectionFields        : [
        fashionType_id,
        itemname,
        brand,
        size,
        price
    ],
    LineItem               : [
        {
            Value: fashionType.section.name,
            Label: 'Fashion Type',
        },
        {Value: fashionType.typename},
        {Value: itemname},
        {Value: brand},
        {Value: size},
        {Value: price},
        {Value: Currency_code}
    ],

    Facets                 : [
        {
            $Type : 'UI.CollectionFacet',
            ID    : 1,
            Label : 'Fashion Type and Section',
            Facets: [{
                $Type : 'UI.ReferenceFacet',
                Target: '@UI.FieldGroup#TypeSection',
            }, ],
        },
        {
            $Type : 'UI.CollectionFacet',
            ID    : 2,
            Label : 'Fashion Item',
            Facets: [{
                $Type : 'UI.ReferenceFacet',
                Target: '@UI.FieldGroup#FItem',
            }, ],
        }

    ],

    FieldGroup #TypeSection: {Data: [
        {Value: fashionType_id},
        {
            Value                  : fashionType.typename,
            ![@Common.FieldControl]: #ReadOnly

        },
        {
            Value                  : fashionType.description,
             ![@Common.FieldControl]: #ReadOnly
        },
        {
            Value                  : fashionType.section.id,
            ![@Common.FieldControl]: #ReadOnly
        },  
        {
            Value                  : fashionType.section.name,
             ![@Common.FieldControl]: #ReadOnly
        },
    ]},

    FieldGroup #FItem      : {Data: [
        {Value: id},
        {Value: itemname},
        {Value: brand},
        {Value: material},
        {Value: size},
        {Value: price},
        {Value: Currency_code},
        {Value: isAvalable}
    ]}
});

annotate fashionShop_service.Fashion_Items with {

    fashionType @(
        title         : 'Fashion Type',
        sap.value.list: 'fixed-values',
        Common        : {
            valueListWithfixedValues,
            valueList: {
                CollectionPath: 'F4_fashiontype',
                Parameters    : [
                    {
                        $Type            : 'Common.ValueListParameterInOut',
                        ValueListProperty: 'fashionTypeID',
                        LocalDataProperty: 'fashionType_id'
                    },
                    {
                        $Type            : 'Common.ValueListParameterDisplayOnly',
                        ValueListProperty: 'sectionName',

                    },
                    {
                        $Type            : 'Common.ValueListParameterDisplayOnly',
                        ValueListProperty: 'fashionTypeName',
                    }

                ]
            }
        }
    )
};
