# MPB bands of a triangular lattice of air holes

Compute TE and TM bands of air holes in a dielectric with the program MPB, for one case or a sweep of radius and permittivity.

## Background

MPB (MIT Photonic Bands) is a widely used, very accurate band solver. This folder contains the control file, shell scripts that run it and sort the output, and a MATLAB plotter.

## Requirements

- MPB with the Scheme interface (https://github.com/NanoComp/mpb) on Linux, macOS or WSL; the version used in 2019 is not recorded. MATLAB only for plotting.
- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
```

On Linux or WSL: `chmod +x *.sh`, then `./run_bands.sh 12 0.45`, then run `plot_bands` in MATLAB. `./run_sweep.sh` computes 280 cases.

## Files

| File | Content |
|---|---|
| `plot_bands.m` | Plot the TE and TM bands computed by run_bands.sh and list the gaps. |
| `read_mpb.m` | Read the "freqs:", "tefreqs:" or "tmfreqs:" lines of an MPB output file. |
| `run_bands.sh` | One structure. Usage: ./run_bands.sh [eps] [r] |
| `run_sweep.sh` | Radius and dielectric-constant sweep: one pair of files per case, index in res/cases.csv |
| `test_tool.m` | automatic checks |
| `tri-holes.ctl` | Triangular lattice of air holes in a dielectric: TE and TM bands (MPB). |
| `original/` | original scripts, kept unchanged for reference |

`tri-holes.ctl` is based on the example distributed with MPB by S. G. Johnson and J. D. Joannopoulos.

## Functions: inputs and outputs

```text
[w,k,kmag] = read_mpb(file)
  READ_MPB  Read the "freqs:", "tefreqs:" or "tmfreqs:" lines of an MPB output file.
     w bands x k points (units 2*pi*c/a), k n x 3 (reciprocal-lattice basis), kmag
```

## Checks

The output reader and the bracket balance of the control file. MPB was not installed on the test computer, so the control file and shell scripts have not been re-run. The original output script had the TE and TM file names exchanged; this is corrected.

## Limits

Two-dimensional crystal. Without MPB, use `pwe-2d-photonic-bands`, which covers the same structure.

## Origin

- Author: G. Alagappan
- Original codes: 2019-07-12
- Cleaned, documented and tested as far as stated above in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2019-07-12; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan and C. E. Png, "Wave Localizations in Merged Lattice", Scientific Reports 6, 31620 (2016). https://doi.org/10.1038/srep31620

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
