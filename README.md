# tdl-39039-segconfig-dfx
Segmented Configuration with DFX reference designs for AMD Versal (VEK385). The programming image is split so PS and DDR boot before the PL is configured, letting multiple interchangeable PL images — share one fixed boot PDI via an exported NoC solution. Build scripts, split XDCs, pr_verify. (TDL-39039)

## Contents

Both projects target Vivado 2026.1 on the VEK385 Rev B. Each project folder holds the Vivado project (`.xpr`) with its `.srcs`, `.gen`, `.cache`, `.ip_user_files`, `.runs`, `.sim` and `.hw` directories.

### `Different_DFX_FloorPlans/`
Explores booting the PS and DDR once, then loading three PL designs with different DFX floorplans, all sharing one boot image (Gold) through its exported NoC solution.

| Design | Floorplan |
|--------|-----------|
| Gold | Two RPs, two RMs per RP (counter in RP1 via NoC; traffic generator in RP2 writing to static BRAM) |
| Silver | One RP, two RMs (GPIO reads a one-bit constant; same address window in both RMs) |
| Bronze | No RPs (fixed LED blinker; still carries the PS, NoC and DDR resources of the boot image) |

Included projects: `Different_DFX_FloorPlans_2`, `_3`, `_4`.

Verified so far: `pr_verify` reports Gold compatible with both routed Silver configurations and with Bronze, and Silver parent/child pass a DFX check. Image-identifier checks and board reload testing are still pending.

### `Different_QoS/`
Explores two PL designs writing to the same LPDDR5 at different rates while sharing one boot image.

| Design | Floorplan | Write profile |
|--------|-----------|---------------|
| Gold | Static traffic generator outside one DFX region | Light, ~100 MB/s |
| Silver | DFX region removed; same NoC, LPDDR5 controller and traffic generator | Heavy, ~4,000 MB/s |

Included projects: `Different_QoS_1`, `Different_QoS__2`.

Both profiles write 256 MiB in 4 KiB bursts at a 333 MHz generator clock; only the inter-burst delay differs. The Gold script locked 40 solved routes across ten boot paths, and `pr_verify -segcfg_only` reported Gold and Silver compatible. Generator endpoint lock placement and hardware throughput are still to be checked.

## Notes
- Only the Vivado project directories listed above are included. Exported NoC solutions, `.ncr`/`.xsa` files, verification folders, scripts and overview documents are not part of this repo.
- Routed checkpoints (`*.dcp`), logs, bitstreams and `.Xil/` are excluded via `.gitignore`, so `pr_verify` cannot be re-run on the pushed projects without regenerating them.
- `Different_DFX_FloorPlans_Silver.xpr.zip` (125 MB) is excluded because it exceeds GitHub's 100 MB file limit.
