# Computing Systems Investigator - Mission 3 (Option 1: Does workload affect performance?)

Question: how does the time to sort an array of random integers change as its size grows 100x (100,000 -> 10,000,000)?

**Environment:** LOCAL - HP Laptop 14-ep0xxx, Intel Core i3-1315U, 8 GB DDR4, Windows 11 Home, Windows PowerShell 5.1 (.NET `[Array]::Sort`).

## Files
| File | Purpose |
|---|---|
| `benchmark.ps1` | The artefact: generates seeded random int arrays and times the sort (5 repeats per size) |
| `workload_results.csv` | Measured results from two separate runs of the benchmark |
| `mission1_profile.ps1` | Commands used for the device profile |
| `mission2_snap.ps1` / `mission2_results.csv` | Snapshot function and recorded observations (Chrome with 5 sites) |

## How to reproduce
1. Close other applications and plug in the charger.
2. Open Windows PowerShell, `cd` to this folder, run `.\benchmark.ps1` (if scripts are blocked, copy and paste the file contents into the PowerShell window instead).
3. Compare the printed table with `workload_results.csv`. Results depend on the device.

## Limitations
Single algorithm and data type; one device; no CPU temperature or frequency logging; timings from other devices will differ.
