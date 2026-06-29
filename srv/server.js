import cds from "@sap/cds";
import { ManualSyncs } from "#cds-models/demo";

cds.on("served", async () => {
  const existing = await SELECT.one.from(ManualSyncs)
    .columns`count(*) as count`;

  if (Number(existing?.count || 0) > 0) {
    await DELETE.from(ManualSyncs);
    return;
  }

  await cds.tx(async () => {
    await INSERT.into(ManualSyncs).entries([
      {
        ID: "0f56a1a6-74d8-4b9e-b7f2-f36bafcbf2f1",
        createdAt: "2026-06-18T08:10:00.000Z",
        modifiedAt: "2026-06-18T09:05:00.000Z",
        orderID: "9000001001",
        matchFound: "FULL MATCH",
        comment: "Initial sync completed automatically.",
      },
      {
        ID: "3e0a15db-f6e6-4a53-8d2e-7f151a4ddf4d",
        createdAt: "2026-06-19T07:30:00.000Z",
        modifiedAt: "2026-06-19T11:52:00.000Z",
        orderID: "9000001002",
        matchFound: "PARTIAL MATCH",
      },
      {
        ID: "6cb6d8d9-58bf-4f90-86c8-6ce1ebf7cc07",
        createdAt: "2026-06-20T06:45:00.000Z",
        modifiedAt: "2026-06-20T06:45:00.000Z",
        orderID: "9000001003",
        matchFound: "NO MATCH",
        comment: "No shipment found yet.",
      },
      {
        ID: "8f0a4b31-cbcf-49aa-8b90-d57a5df81e90",
        createdAt: "2026-06-21T12:05:00.000Z",
        modifiedAt: "2026-06-21T14:17:00.000Z",
        orderID: "9000001004",
        matchFound: "FULL MATCH",
        comment: "Manual validation confirmed all references.",
      },
      {
        ID: "b861c3f9-ef82-4e9b-a0f0-b0093e59f698",
        createdAt: "2026-06-22T09:22:00.000Z",
        modifiedAt: "2026-06-22T09:48:00.000Z",
        orderID: "9000001005",
        matchFound: "PARTIAL MATCH",
        comment: "Load split across two shipment numbers.",
      },
      {
        ID: "d377709e-061a-41b9-a093-5763939dfafe",
        createdAt: "2026-06-23T15:00:00.000Z",
        modifiedAt: "2026-06-24T08:00:00.000Z",
        orderID: "9000001006",
        matchFound: "NO MATCH",
        comment: "Awaiting first planning response.",
      },
    ]);
  });
});
