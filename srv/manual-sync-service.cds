using {demo} from '../db/schema';

// @requires: 'ManualDeliverySyncs'
service ManualSyncService {
    @odata.draft.enabled
    @Capabilities.Insertable: false
    @Capabilities.Deletable : false
    @Capabilities.Updatable : true
    entity ManualSyncs as
        projection on demo.ManualSyncs {
            *,
            (
                case
                    when matchFound = #NoMatch
                         then 1 /*cast(
                                   1 as Integer
                               )*/
                    when matchFound = #FullMatch
                         then 3 /*cast(
                                   3 as Integer
                               )*/
                    when matchFound = #PartialMatch
                         then 2 /*cast(
                                   2 as Integer
                               )*/
                    else 0 /*cast(
                              0 as Integer
                          )*/
                end
            ) as matchFoundIndicator : Integer
        };
}
