Write-Host "=== Testing Student API ===" -ForegroundColor Green

$baseUrl = "http://localhost:8090/v1/api/student"

Write-Host "1. Testing GET all students..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri $baseUrl -Method GET
    Write-Host "✅ GET all students successful" -ForegroundColor Green
    $response | ConvertTo-Json -Depth 3
} catch {
    Write-Host "❌ GET all students failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n2. Testing POST new student..." -ForegroundColor Yellow
$newStudent = @{
    dni = "99887766"
    firstName = "Pedro"
    lastName = "Ramírez"
    promotion = "2024-III"
    date = "2024-12-15"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri $baseUrl -Method POST -Body $newStudent -ContentType "application/json"
    Write-Host "✅ POST new student successful" -ForegroundColor Green
    $response | ConvertTo-Json -Depth 3
    $createdId = $response.id
} catch {
    Write-Host "❌ POST new student failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n3. Testing GET student by ID..." -ForegroundColor Yellow
if ($createdId) {
    try {
        $response = Invoke-RestMethod -Uri "$baseUrl/$createdId" -Method GET
        Write-Host "✅ GET student by ID successful" -ForegroundColor Green
        $response | ConvertTo-Json -Depth 3
    } catch {
        Write-Host "❌ GET student by ID failed: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "`n4. Testing GET student by DNI..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/dni/12345678" -Method GET
    Write-Host "✅ GET student by DNI successful" -ForegroundColor Green
    $response | ConvertTo-Json -Depth 3
} catch {
    Write-Host "❌ GET student by DNI failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n=== API Testing Complete ===" -ForegroundColor Green