# TouchBoost Optimizer (Battery Friendly)

**Version:** 1.0
**Author:** Ian7672

## Description
This Magisk module optimizes touch response on Android using a **Battery Friendly** approach.
Its goals are:
- Maintaining responsive touch input
- Preventing excessive CPU forcing
- Saving battery life

---

## Features
- Input boost activates on touch
- Temporary CPU boost to 1.1GHz frequency (CPU0)
- 40ms delay to prevent frequent CPU frequency fluctuations
- Lighter interactive governor, remaining responsive yet power-efficient

---

## Installation
1. Download or zip the `TouchBoostOptimizer` folder into `TouchBoostOptimizer.zip`.
2. Flash via Magisk Manager.
3. Reboot your device.
4. Enjoy smoother touch response without excessive battery drain.

---

## Notes
- Only tweaks available in the target kernel will be executed.
- The path `sys/module/cpu_boost/parameters` may vary across different ROMs/kernels.
- This module is safe: it will not crash if the kernel doesn't support certain parameters.

---

## License
Free to use, modify, and share. (Author: Ian7672)