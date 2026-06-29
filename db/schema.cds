using {
    cuid,
    managed
} from '@sap/cds/common';

namespace demo;

entity ManualSyncs : cuid, managed {
    orderID    : String(10);
    matchFound : String @assert.range enum {
        FullMatch = 'FULL MATCH';
        PartialMatch = 'PARTIAL MATCH';
        NoMatch = 'NO MATCH';
    };
    comment    : String(200);
}
