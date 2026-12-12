# 3D Radiological Dose & ALARA Zoning Simulator (MATLAB)

An interactive MATLAB simulation tool designed for radiological risk zoning (ALARA) in radioactive waste storage areas. It models the spatial superposition of multiple radiation sources (barrels), prevents physical overlap through 2D collision detection, and generates 3D surface plots with projected isodose contours.

## Key Features
* **Multi-Source Dose Superposition:** Evaluates the cumulative radiological dose across a $20\,\text{m} \times 20\,\text{m}$ containment zone by applying the inverse-square law to an arbitrary number of barrels ($N$) with custom dimensions and reference doses.
* **2D Geometric Collision Prevention:** Automatically validates user-defined $(X, Y)$ coordinates against previously placed barrels using Euclidean distance and barrel radii, preventing physical overlapping in real time.
* **Automated Volume & Inventory Calculation:** Computes cylindrical barrel volumes and outputs structured summary matrices for coordinates, doses, and physical dimensions.
* **3D Isodose Rendering:** Generates an interpolated 3D thermal surface (`surfc` + `turbo` colormap) with projected 2D isodose contour lines to clearly identify high-dose zones and support ALARA planning.

## Repository Contents
* `radiological_dose_3d_simulator.m` — Main MATLAB script.

## How to Run
1. Download `radiological_dose_3d_simulator.m` and open it in MATLAB.
2. Run the script and follow the command-window prompts to specify:
   * Number of barrels in the storage zone.
   * Height ($\text{m}$), diameter ($\text{m}$), $(X, Y)$ coordinates ($\text{m}$), and reference dose ($\text{mSv}$) for each barrel.
3. Inspect the summary tables in the Command Window and explore the interactive 3D isodose plot.

## Sample Output

### Top-Down ALARA Zoning Heatmap
<img width="1661" height="814" alt="2D_Radiological_Dose_Distribution_ALARA_3barrels" src="https://github.com/user-attachments/assets/6d23dabe-05a6-4229-99c4-60a9b31b5446" />

### 3D Dose Distribution & Isodose Contours
<img width="1774" height="867" alt="3D_Radiological_Dose_Distribution_ALARA_3barrels" src="https://github.com/user-attachments/assets/b42c1eff-7f9e-4459-93e1-af3a38696a3d" />


