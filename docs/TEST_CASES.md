# Test Cases

Test environment: Flutter app run with `flutter run -d chrome --web-port 5000`.
Tester: Member 2. Date tested: December 4, 2026.
Status values: Pass or Fail.

| ID | Feature | Steps | Expected Result | Actual Result | Status |
|----|---------|-------|-----------------|---------------|--------|
| TC01 | Add expense | Tap Add, enter 100, choose Food, tap Save expense | Entry appears in History, Left to spend drops by 100 | Entry appeared in History and Left to spend dropped by 100 | Pass |
| TC02 | Add income | Tap Add, choose Income, enter 500, tap Save income | Entry appears, Left to spend rises by 500 | Entry appeared and Left to spend rose by 500 | Pass |
| TC03 | Empty amount | Tap Add, leave amount empty, tap Save | Error "Enter an amount." | Error was shown, entry not saved | Pass |
| TC04 | Zero amount | Enter 0, tap Save | Error "Amount must be greater than zero." | Error was shown, entry not saved | Pass |
| TC05 | Negative amount | Enter -50, tap Save | Error "Amount must be greater than zero." | Error was shown, entry not saved | Pass |
| TC06 | Letters in amount | Enter abc, tap Save | Error "Use numbers only, for example 85.50." | Error was shown, entry not saved | Pass |
| TC07 | Edit entry | Tap an entry, change amount, tap Save changes | Entry and balance update | Entry and balance updated | Pass |
| TC08 | Delete by swipe | Swipe an entry left, tap Delete | Entry removed, balance updates | Entry removed and balance updated (swipe done with mouse drag on desktop Chrome) | Pass |
| TC09 | Undo delete | After deleting, tap Undo | Entry returns, balance restored | Entry returned and balance restored | Pass |
| TC10 | Delete from edit screen | Open entry, tap trash icon, confirm | Entry removed | Entry removed after confirming. No Undo is offered on the edit screen | Pass |
| TC11 | Search | In History, type part of a title | Only matching entries are shown | Only matching entries were shown | Pass |
| TC12 | Category filter | In History, tap a category chip | Only that category is shown | Only the chosen category was shown | Pass |
| TC13 | Near-limit warning | Spend until 85% of income is used | Warning banner appears on Home | Warning banner appeared on Home | Pass |
| TC14 | Over-budget warning | Spend more than total income | Red banner and negative balance on Home | Red banner and negative balance shown | Pass |
| TC15 | Reports period | In Reports, switch week, month, all time | Chart and totals change for each period | Chart and totals changed for each period | Pass |
| TC16 | Add allowance | In Settings, enter 1000, tap Add | Income entry added, balance rises by 1000 | Income entry added and balance rose by 1000 | Pass |
| TC17 | Category limit | In Settings, set Food limit 500 | Progress bar shows spending against the limit | Progress bar showed spending against the limit | Pass |
| TC18 | Over category limit | Spend more than the Food limit this month | Shows "over limit" in red | "Over limit" was shown in red | Pass |
| TC19 | Clear data | In Settings, Clear all entries, confirm | History is empty, empty-state message shown | History was empty and the empty-state message appeared | Pass |
| TC20 | Dark mode | Switch phone to dark mode | App colors change, text stays readable | Colors changed and text stayed readable (tested by switching browser/system to dark mode; the app has no manual toggle and follows the system setting) | Pass |
| TC21 | Storage: first launch | Run the app for the first time (or after clearing browser site data) | Sample data is loaded and shown | Sample data was loaded after clearing site data in Chrome DevTools | Pass |
| TC22 | Storage: add kept | Add an expense "Test coffee" 50, fully close the app, reopen | "Test coffee" is still in History, balance unchanged | Entry was still in History after reopening | Pass |
| TC23 | Storage: edit kept | Edit an entry's amount, fully close the app, reopen | The edited amount is still shown | Edited amount was kept after reopening | Pass |
| TC24 | Storage: delete kept | Delete an entry, fully close the app, reopen | The entry stays deleted | Entry stayed deleted after reopening | Pass |
| TC25 | Storage: limit kept | Set a Food limit of 500, fully close the app, reopen | Food limit is still 500 | Food limit was still 500 after reopening | Pass |
| TC26 | Storage: allowance kept | Add an allowance of 1000 in Settings, fully close the app, reopen | Income entry is still there, balance still includes it | Income entry and balance were kept | Pass |
| TC27 | Storage: clear kept | Clear all entries, fully close the app, reopen | App stays empty (sample data does not come back) | App stayed empty after reopening | Pass |
| TC28 | Storage: reset to sample | Use Reset to sample data, fully close the app, reopen | Sample data is shown again after reopening | Sample data was shown after reopening | Pass |
| TC29 | Storage: new IDs after restart | Add an entry, restart, add another entry | Both entries exist, no entry overwrites another | Both entries existed, none overwritten | Pass |
| TC30 | Automated tests | Run `flutter test` | All 10 tests pass | "All tests passed!" (10 tests) | Pass |

**Summary:** 30 test cases run, 30 passed, 0 failed.

## Bug Log

| No. | Date | What happened | Cause | How it was fixed |
|-----|------|---------------|-------|------------------|
| 1 | Dec 2, 2026 | After `flutter pub get`, the terminal said "Building with plugins requires symlink support" | Windows Developer Mode was off, and the Hive packages use plugins | Turned on Developer Mode in Windows settings (`start ms-settings:developers`) |

## Observations (not failures)

- The edit screen's delete (trash icon) asks for confirmation but does not offer Undo. Undo is only available after a swipe delete in History.
- There is no manual dark mode button. The app follows the device's light or dark setting.