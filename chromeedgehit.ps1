# Clear the screen
cls

# Set the path to your browser history file (replace with your actual path)
$historyPath = "C:\temp\History"

Write-Host "History path: $historyPath"

# SQLite connection string
$connString = "Data Source=$historyPath;Version=3;"

# Create and open SQLite connection
$conn = New-Object System.Data.SQLite.SQLiteConnection $connString
$conn.Open()

# Query top 8 most visited sites
$query = "SELECT url, title, visit_count FROM urls ORDER BY visit_count DESC LIMIT 8"
$cmd = $conn.CreateCommand()
$cmd.CommandText = $query
$reader = $cmd.ExecuteReader()

# Output the results
while ($reader.Read()) {
    Write-Output "$($reader['url']) - title: $($reader['title']) - Visits: $($reader['visit_count'])"
}

# Close the connection
$conn.Close()
