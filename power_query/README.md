# Power Query starter

1. In Power BI Desktop, create a text parameter named `pDataFolder` containing the full path to the repository's `data/clean` folder. Include a trailing slash or backslash.
2. Create a blank query named `fxReadCsv` and paste the function from `functions/fxReadCsv.m`.
3. Create one blank query per table and paste the corresponding file from `queries/`.
4. Apply the explicit types listed in `docs/DataDictionary.csv` and the implementation guide. The loader intentionally promotes headers but does not guess business types.
5. Load Dimensions, Facts and Bridges into the model.

The generated query files assume the folder parameter points to the parent `data/clean` directory and that filenames are unique across its subfolders.
