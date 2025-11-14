# Define the API endpoint URL
$uri = "https://jsonplaceholder.typicode.com/posts/1"

# Make a GET request to the API
$response = Invoke-RestMethod -Uri $uri -Method Get

# Display the entire response object
Write-Host "Full API Response:"
$response | ConvertTo-Json -Depth 3 | Write-Host

# Access specific properties of the response object
Write-Host "`nTitle of the post: $($response.title)"
Write-Host "Body of the post: $($response.body)"

# Example of a POST request with a body
$postUri = "https://jsonplaceholder.typicode.com/posts"
$body = @{
    title = 'foo'
    body = 'bar'
    userId = 1
} | ConvertTo-Json

$postResponse = Invoke-RestMethod -Uri $postUri -Method Post -Body $body -ContentType "application/json"

Write-Host "`nPOST Request Response:"
$postResponse | ConvertTo-Json -Depth 3 | Write-Host