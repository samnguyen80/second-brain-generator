---
type: change-plan
date: 2026-12-03
status: draft
approver: Operations manager
---

# Change plan: per-channel stock caps for livestream products

Fictional example of `change-plan` output. Follows the incident review of 2026-11-22 (14 oversold orders during a livestream).

## 1. Change and expected result

- Change: for products featured in a livestream, set a per-channel stock cap in the inventory app (TikTok Shop and Shopee each get a fixed share of real stock), instead of both channels selling from the full pool.
- Expected result: no oversold orders in the next 3 livestreams.
- Check: oversold order count in the inventory app after each livestream (target 0).

## 2. Facts and assumptions

| Item | Type | Source |
|---|---|---|
| Stock syncs to marketplaces every 30 minutes | Fact | `40-sources/systems-overview.md` |
| The inventory app supports per-channel stock caps | Assumption (vendor claim) | Vendor help page Minh read on 2026-12-02; not tested yet |
| Faster sync (every 5 minutes) is available on a higher plan | Assumption (vendor claim) | Same help page; price Missing |

## 3. Pre-checks

1. Export current stock settings for the 20 livestream products (CSV from the inventory app).
2. Test the cap on 1 low-selling product: set a cap of 2 on TikTok Shop, place a test order, confirm the listing shows the cap.
3. Confirm with the marketing lead the product list and expected quantities for the next livestream.

## 4. Procedure

1. 19:00 on livestream day, after marketing confirms quantities: for each featured product, set the TikTok Shop cap to 50% of real stock, Shopee to 30%, keep 20% unassigned.
2. Trigger a manual sync. Confirm on both seller centers that listed quantities match the caps.
3. After the livestream, remove the caps (restore from the exported settings).

## 5. Verification

- During the livestream: check listed quantities every 15 minutes.
- Next morning: oversold order count, compared with the 2026-11-22 incident (14).

## 6. Rollback

- Trigger: orders stop syncing for more than 10 minutes, or listed quantities show 0 while stock exists.
- Steps: restore settings from the exported CSV, trigger a manual sync, inform the operations manager and the livestream host.

## 7. Timing and communication

- First run: the livestream after the test in step 3 succeeds.
- Inform: operations manager, marketing lead, livestream host, before 18:00 on the day.

## 8. Approval

- Needs the operations manager's approval (stock sync change, see `ROLE-GUIDE.md`).
- Upgrading to the faster sync plan is a separate decision: new paid feature, CEO approval, price still Missing.
