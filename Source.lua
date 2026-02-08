-- South Bronx FPS Boost (Mobile)
-- LocalScript - Seguro

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

-- Iluminación ultra básica
Lighting.GlobalShadows = false
Lighting.FogEnd = 1e10
Lighting.Brightness = 1
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0

-- Quitar efectos (bloom, blur, sunrays, etc.)
for _, v in ipairs(Lighting:GetChildren()) do
	if v:IsA("PostEffect") then
		v.Enabled = false
	end
end

-- Optimizar agua (South Bronx tiene zonas pesadas)
if Terrain then
	Terrain.WaterWaveSize = 0
	Terrain.WaterWaveSpeed = 0
	Terrain.WaterReflectance = 0
	Terrain.WaterTransparency = 1
end

-- Simplificar materiales y sombras
local function optimizeWorkspace()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Material = Enum.Material.Plastic
			obj.Reflectance = 0
			obj.CastShadow = false
		elseif obj:IsA("Decal") or obj:IsA("Texture") then
			obj.Transparency = 0.5
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
			obj.Enabled = false
		end
	end
end

optimizeWorkspace()

-- Re-optimiza cuando reapareces (muy útil en South Bronx)
RunService.Stepped:Connect(function()
	pcall(optimizeWorkspace)
end)

print("🔥 FPS Boost South Bronx activado (Mobile)")
