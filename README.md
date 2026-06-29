# Calculated Elements in Draft-Enabled Service

Small CAP NodeJS project to demonstrate issue with calculated elements in draft-enabled service with @cap-js/hana v2.

## Issue with @cap-js/hana v2.8.0 / @sap/cds v9.9.1

When UI5 makes the request to fetch active and draft entries the following error is shown in the console:

![alt text](img/hdb-error.png)

### Log output with DEBUG=sql

```
[odata] - > GET /ManualSyncs {
  '$count': 'true',
  '$select': 'HasActiveEntity,HasDraftEntity,ID,IsActiveEntity,comment,createdAt,matchFound,matchFoundIndicator,modifiedAt,orderID',
  '$expand': 'DraftAdministrativeData($select=DraftUUID,InProcessByUser)',
  '$filter': '(IsActiveEntity eq false or SiblingEntity/IsActiveEntity eq null)',
  '$skip': '0',
  '$top': '30'
}
[sql] - BEGIN
[sql] - SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$D".HasActiveEntity,"$D".ID,"$D".comment,"$D".createdAt,"$D".matchFound,case when "$D".matchFound = ? then ? when "$D".matchFound = ? then ? when "$D".matchFound = ? then ? else ? end as matchFoundIndicator,"$D".modifiedAt,"$D".orderID,"$D".DraftAdministrativeData_DraftUUID FROM ManualSyncService_ManualSyncs_drafts as "$D" left JOIN ManualSyncService_DraftAdministrativeData as DraftAdministrativeData ON DraftAdministrativeData.DraftUUID = "$D".DraftAdministrativeData_DraftUUID WHERE DraftAdministrativeData.InProcessByUser = ? ORDER BY ID ASC)) [
  'NO MATCH',
  1,
  'FULL MATCH',
  3,
  'PARTIAL MATCH',
  2,
  0,
  'anonymous',
  '2026-06-29T07:51:15.522Z',
  ''
]
[sql] - WITH "$TA0" as (SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$D".HasActiveEntity,"$D".ID,"$D".comment,"$D".createdAt,"$D".matchFound,case when "$D".matchFound = ? then ? when "$D".matchFound = ? then ? when "$D".matchFound = ? then ? else ? end as matchFoundIndicator,"$D".modifiedAt,"$D".orderID,"$D".DraftAdministrativeData_DraftUUID FROM ManualSyncService_ManualSyncs_drafts as "$D" left JOIN ManualSyncService_DraftAdministrativeData as DraftAdministrativeData ON DraftAdministrativeData.DraftUUID = "$D".DraftAdministrativeData_DraftUUID WHERE DraftAdministrativeData.InProcessByUser = ? ORDER BY ID ASC))),"$TA1" as (SELECT *,_parent_path_ || '].DraftAdministrativeData[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER (PARTITION BY _parent_path_) as "$$RN$$" FROM (SELECT "$D2".DraftUUID,cast(case when "$D2".LastChangeDateTime < ? then ? else "$D2".InProcessByUser end as NVARCHAR(5000)) as InProcessByUser,"$D"._path_ as _parent_path_ FROM ManualSyncService_DraftAdministrativeData as "$D2" inner JOIN "$TA0" as "$D" ON "$D".DraftAdministrativeData_DraftUUID = "$D2".DraftUUID) as "$D2") as "$D2" WHERE "$$RN$$" = 1) SELECT * FROM (SELECT _path_ as "_path_",'{}' as "_blobs_",'{"DraftAdministrativeData":null}' as "_expands_",(SELECT HasActiveEntity as "HasActiveEntity",ID as "ID",comment as "comment",to_char(createdAt, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"') as "createdAt",matchFound as "matchFound",matchFoundIndicator as "matchFoundIndicator",to_char(modifiedAt, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"') as "modifiedAt",orderID as "orderID" FROM JSON_TABLE('{}', '$' COLUMNS("'$$FaKeDuMmYCoLuMn$$'" FOR ORDINALITY)) FOR JSON ('format'='no', 'omitnull'='no', 'arraywrap'='no') RETURNS NVARCHAR(2147483647)) as "_json_" FROM "$TA0") UNION ALL (SELECT _path_ as "_path_",'{}' as "_blobs_",'{}' as "_expands_",(SELECT DraftUUID as "DraftUUID",cast(InProcessByUser as NVARCHAR(5000)) as "InProcessByUser" FROM JSON_TABLE('{}', '$' COLUMNS("'$$FaKeDuMmYCoLuMn$$'" FOR ORDINALITY)) FOR JSON ('format'='no', 'omitnull'='no', 'arraywrap'='no') RETURNS NVARCHAR(2147483647)) as "_json_" FROM "$TA1") ORDER BY "_path_" ASC
[sql] - ROLLBACK
```

When disabling the drafts via the "Editing Status" filter, the data is shown without issues:

![alt text](img/disable-drafts-filter.png)

## Same app with @cap-js/hana v1.9.2 / @sap/cds v8.9.19

Selection works as expected.

### Log output with DEBUG=sql

```
[odata] - > READ /ManualSyncs {
  '$count': 'true',
  '$filter': '(IsActiveEntity eq false or SiblingEntity/IsActiveEntity eq null)',
  '$select': 'HasActiveEntity,ID,IsActiveEntity,comment,createdAt,matchFound,matchFoundIndicator,modifiedAt,orderID',
  '$skip': '0',
  '$top': '30'
}
[sql] - BEGIN
[sql] - SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$D".HasActiveEntity,"$D".ID,"$D".comment,"$D".createdAt,"$D".matchFound,"$D".matchFoundIndicator,"$D".modifiedAt,"$D".orderID FROM ManualSyncService_ManualSyncs_drafts as "$D" left JOIN ManualSyncService_DraftAdministrativeData as DraftAdministrativeData ON DraftAdministrativeData.DraftUUID = "$D".DraftAdministrativeData_DraftUUID WHERE DraftAdministrativeData.InProcessByUser = ? ORDER BY ID ASC)) [ 'anonymous' ]
[sql] - WITH "$D" as (SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$D".HasActiveEntity,"$D".ID,"$D".comment,"$D".createdAt,"$D".matchFound,"$D".matchFoundIndicator,"$D".modifiedAt,"$D".orderID FROM ManualSyncService_ManualSyncs_drafts as "$D" left JOIN ManualSyncService_DraftAdministrativeData as DraftAdministrativeData ON DraftAdministrativeData.DraftUUID = "$D".DraftAdministrativeData_DraftUUID WHERE DraftAdministrativeData.InProcessByUser = ? ORDER BY ID ASC))) SELECT _path_ as "_path_",'{}' as "_blobs_",'{}' as "_expands_",(SELECT HasActiveEntity as "HasActiveEntity",ID as "ID",comment as "comment",to_char(createdAt, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"') as "createdAt",matchFound as "matchFound",matchFoundIndicator as "matchFoundIndicator",to_char(modifiedAt, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"') as "modifiedAt",orderID as "orderID" FROM JSON_TABLE('{}', '$' COLUMNS("'$$FaKeDuMmYCoLuMn$$'" FOR ORDINALITY)) FOR JSON ('format'='no', 'omitnull'='no', 'arraywrap'='no') RETURNS NVARCHAR(2147483647)) as "_json_" FROM "$D" ORDER BY "_path_" ASC
[sql] - SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$M".ID,"$M".comment,"$M".createdAt,"$M".matchFound,"$M".matchFoundIndicator,"$M".modifiedAt,"$M".orderID FROM ManualSyncService_ManualSyncs as "$M" ORDER BY ID ASC LIMIT 30 OFFSET ?) as "$M") as "$M" [ 0 ]
[sql] - WITH "$M" as (SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$M".ID,"$M".comment,"$M".createdAt,"$M".matchFound,"$M".matchFoundIndicator,"$M".modifiedAt,"$M".orderID FROM ManualSyncService_ManualSyncs as "$M" ORDER BY ID ASC LIMIT 30 OFFSET ?) as "$M") as "$M") SELECT _path_ as "_path_",'{}' as "_blobs_",'{}' as "_expands_",(SELECT ID as "ID",comment as "comment",to_char(createdAt, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"') as "createdAt",matchFound as "matchFound",matchFoundIndicator as "matchFoundIndicator",to_char(modifiedAt, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"') as "modifiedAt",orderID as "orderID" FROM JSON_TABLE('{}', '$' COLUMNS("'$$FaKeDuMmYCoLuMn$$'" FOR ORDINALITY)) FOR JSON ('format'='no', 'omitnull'='no', 'arraywrap'='no') RETURNS NVARCHAR(2147483647)) as "_json_" FROM "$M" ORDER BY "_path_" ASC
[sql] - SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$D".ID FROM ManualSyncService_ManualSyncs_drafts as "$D" WHERE "$D".ID in (SELECT * FROM JSON_TABLE(?, '$' COLUMNS("val" NVARCHAR(2147483647) PATH '$.val'))) ORDER BY ID ASC) as "$D") as "$D" [
  '[{"val":"0f56a1a6-74d8-4b9e-b7f2-f36bafcbf2f1"},{"val":"3e0a15db-f6e6-4a53-8d2e-7f151a4ddf4d"},{"val":"6cb6d8d9-58bf-4f90-86c8-6ce1ebf7cc07"},{"val":"8f0a4b31-cbcf-49aa-8b90-d57a5df81e90"},{"val":"b861c3f9-ef82-4e9b-a0f0-b0093e59f698"},{"val":"d377709e-061a-41b9-a093-5763939dfafe"}]'
]
[sql] - WITH "$D" as (SELECT *,'$[' || lpad("$$RN$$",6,'0') as _path_ FROM (SELECT *,ROW_NUMBER() OVER ( ORDER BY ID ASC) as "$$RN$$" FROM (SELECT "$D".ID FROM ManualSyncService_ManualSyncs_drafts as "$D" WHERE "$D".ID in (SELECT * FROM JSON_TABLE(?, '$' COLUMNS("val" NVARCHAR(2147483647) PATH '$.val'))) ORDER BY ID ASC) as "$D") as "$D") SELECT _path_ as "_path_",'{}' as "_blobs_",'{}' as "_expands_",(SELECT ID as "ID" FROM JSON_TABLE('{}', '$' COLUMNS("'$$FaKeDuMmYCoLuMn$$'" FOR ORDINALITY)) FOR JSON ('format'='no', 'omitnull'='no', 'arraywrap'='no') RETURNS NVARCHAR(2147483647)) as "_json_" FROM "$D" ORDER BY "_path_" ASC
[sql] - COMMIT
```