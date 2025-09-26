cls

# Set the path to your browser history file (replace with your actual path)
$historyPath = "C:\temp\History"

# Connection string for SQLite
$connString = "Data Source=$historyPath;Version=3;"

# Create SQLite connection
$conn = New-Object System.Data.SQLite.SQLiteConnection $connString
$conn.Open()

# Query all table names in the database
$query = "SELECT name FROM sqlite_master WHERE type='table';"
$cmd = $conn.CreateCommand()
$cmd.CommandText = $query
$reader = $cmd.ExecuteReader()

Write-Output "Firefox places.sqlite Tables:"
while ($reader.Read()) {
    Write-Output $reader["name"]
}

# Close the connection
$conn.Close()

# Reopen the connection for querying browsing history
$connString = "Data Source=$historyPath;Version=3;"
$conn = New-Object System.Data.SQLite.SQLiteConnection $connString
$conn.Open()

# Query the top 10 most visited URLs with their visit count and last visit date
$query = @"
SELECT
    p.url,
    p.title,
    COUNT(v.id) as visit_count,
    MAX(v.visit_date) as last_visit
FROM moz_places p
JOIN moz_historyvisits v ON p.id = v.place_id
GROUP BY p.url, p.title
ORDER BY visit_count DESC
LIMIT 10;
"@

$cmd = $conn.CreateCommand()
$cmd.CommandText = $query
$reader = $cmd.ExecuteReader()

# Output the results
while ($reader.Read()) {
    Write-Output "$($reader['url']) - title: $($reader['title']) - Visits: $($reader['visit_count'])"
}

# Close the connection
$conn.Close()
