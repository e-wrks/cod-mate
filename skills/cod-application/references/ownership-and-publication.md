# Follow an application result past its producer

## Locate the workflow

Start at the selected `__main__.cod`. An import of the corresponding namespace selects its library interface, `__modu__.cod`. Keep command startup, including credentials, live effect installations and service calls, in the intended execution path. For bootstrap projects check the module roots under `.cod/packages/` before changing an import.

Follow the application into the service boundary. If a preview and a live operation differ by an installed handler, check which binding is active at invocation. Avoid connecting the live service merely to inspect the behavior of a preview.

[Entry and lifetime](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#entry-and-lifetime) · [Symbol installations](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#symbol-declarations-and-installations)

## Establish the entry point when creating a region

Here an inventory operation delivers one owner. The caller reaches the live bin through its named root.

```cod
data Bin { count:UInt64 }
region Stock { ref front:Bin }

proc open_stock() -> own region :Stock {
    return make region {
        front = make Bin { count <- 5 }
    }
}

own region stock:Stock <- open_stock();
stock.front.count <- 3;
assert stock.front.count == 3;
```

When passing the inventory on, prefer the owning region with its roots. A reader that only needs to inspect the bin can borrow it. Name which owner will remain live through the reader's last use. If a result stores offsets into text, keep the exact source revision those offsets describe.

[Region roots](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Regions.md#root-access-and-owner-roles) · [Borrowing and responsibility](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticCoD.md#keep-borrowing-separate-from-responsibility-for-a-region)

## Follow publication and failure

- For temporary work, identify the point at which a complete draft becomes visible. Check what readers can still observe after a failed validation, an interrupted transfer or failed cleanup. An ordinary mutable write provides no general rollback.
- For a disk-backed memory region (DBMR), construct and validate privately, then use the agreed publication procedure. Keep existing readers' versions intact. Check the required layout evidence separately from declaration identity and payload validity.
- For an external database or service, trace the actual request and its acknowledgement. If adding an assignment must retain existing assignments, inspect the relationships after saving. For retryable writes, identify where the operation key and its outcome become durable together. Explain what a timeout leaves unknown.

[DBMR publication](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Regions.md#publishing-a-private-graph) · [Layout checksums](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Regions.md#layout-checksums) · [Appending a relationship](https://github.com/e-wrks/cod-lang/blob/main/design/ComprehendOnDemand.md#ogm-save)
