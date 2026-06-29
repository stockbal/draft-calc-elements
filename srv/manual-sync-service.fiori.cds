using ManualSyncService as service from './manual-sync-service';

annotate service.ManualSyncs with @(
    UI.HeaderInfo                    : {
        TypeName      : '{i18n>ManualDeliverySync_typeName}',
        TypeNamePlural: '{i18n>ManualDeliverySync_typeNamePlural}',
        Title         : {Value: execRefDocID}
    },
    UI.LineItem                      : [
        {Value: orderID},
        {
            Value                    : matchFound,
            Criticality              : matchFoundIndicator,
            CriticalityRepresentation: #OnlyIcon
        },
        {Value: comment},
        {Value: createdAt},
        {Value: modifiedAt}
    ],
    UI.LineItem.@UI.Criticality      : matchFoundIndicator,
    UI.SelectionFields               : [
        orderID,
        matchFound
    ],
    UI.Facets                        : [{
        $Type : 'UI.ReferenceFacet',
        Label : '{i18n>facets_general_label}',
        ID    : 'GeneralInformation',
        Target: '@UI.FieldGroup#GeneralInformation',
    }],
    UI.FieldGroup #GeneralInformation: {Data: [
        {Value: orderID},
        {
            Value                    : matchFound,
            Criticality              : matchFoundIndicator,
            CriticalityRepresentation: #OnlyIcon
        },
        {Value: comment}
    ]}
);

annotate service.ManualSyncs with {
    ID                  @UI.Hidden         @UI.HiddenFilter;
    matchFoundIndicator @UI.Hidden;
    comment             @UI.MultiLineText  @UI.HiddenFilter;
    modifiedAt          @UI.HiddenFilter;
    createdAt           @readonly;
    modifiedAt          @readonly;
    orderID             @readonly;
    matchFound          @readonly;
};
