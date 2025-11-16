using {ust.nikita.pandi.datamodel as db} from './service';
annotate db.transaction.purchaseorder with @(
    UI.SelectionFields: [
            CURRENCY_code,
            LIFECYCLE_STATUS,
            ID ],
        
    UI.LineItem  : [
            {Value : NODE_KEY, Label : 'ID'},
            {Value : GROSS_AMOUNT, Lable : '{i18n>GrossAmount}'},
            {Value : CURRENCY_code,Label : '{i18n>CurrencyCode}',},
            {Value : LIFECYCLE_STATUS, Label : '{i18n>LifecycleStatus}'},
            {Value : NET_AMOUNT, Lable : '{i18n>NetAmount}'},
            {Value : OVERALL_STATUS,Label : '{i18n>OverallStatus}' },
        ],

        UI.FieldGroup  : {
            $Type : 'UI.FieldGroupType',
            Data : [
                {Value : NODE_KEY,Label : 'ID'},
                {Value : CURRENCY_code,Label : '{i18n>CurrencyCode}'},
                {
                    Label : '{i18n>NetAmount}',
                    Value : NET_AMOUNT,
                },
                {
                    Label : '{i18n>OverallStatus}',
                    Value : OVERALL_STATUS,
                },
            ],
        },

       UI.Facets  : [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Field Group/PurchaseOrders',
                Target : '@UI.FieldGroup',
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Line Item',
                Target : 'Items/@UI.LineItem',
            },

        ]
);
annotate db.transaction.poitems with @(
    UI: {
        LineItem  : [
            {Value : NODE_KEY},
            {Value : NET_AMOUNT},
            {Value : CURRENCY_code},
        ],
        Identification  : [
            {Value : 'NODE_KEY',Label : 'ID'},
            {Value : CURRENCY_code},
            {Value : NET_AMOUNT},
            {Value : TAX_AMOUNT},
        ],

        Facets  : [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Items/Identification',
                Target : '@UI.Identification',
            },
        ],
    }
);