// Function: fxReadCsv
// Parameter pDataFolder: full path to the data/clean folder, ending in a slash or backslash.
(fileName as text) as table =>
let
    Source = Folder.Files(pDataFolder),
    Match = Table.SelectRows(Source, each [Name] = fileName),
    FileBinary =
        if Table.RowCount(Match) = 0
        then error "CSV file not found under pDataFolder: " & fileName
        else Match{0}[Content],
    Parsed = Csv.Document(
        FileBinary,
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Promoted = Table.PromoteHeaders(Parsed, [PromoteAllScalars = true])
in
    Promoted
