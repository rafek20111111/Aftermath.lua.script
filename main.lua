local HttpService = game:GetService("HttpService")
local AnalyticsService = game:GetService("RbxAnalyticsService")
local HWID = AnalyticsService:GetClientId()

-- TWOJE API Z ARKUSZA GOOGLE
local API_URL = "https://script.google.com/macros/s/AKfycbzksaLnauq91n8nMPZh4UY28-uPbw26IaxA9cO1PMDZ8hAbE1mUKAd24yJtNWKGAhRRvw/exec"

-- Funkcja weryfikująca klucz i HWID
local function checkKey(inputKey)
    local success, result = pcall(function()
        return game:HttpGet(API_URL .. "?key=" .. inputKey .. "&hwid=" .. HWID)
    end)

    if success then
        local data = HttpService:JSONDecode(result)
        return data.status == "success", data.message
    else
        return false, "Błąd połączenia z bazą danych Google."
    end
end

-- Inicjalizacja biblioteki Rayfield (Interfejs graficzny)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- OKNO LOGOWANIA (Pojawi się jako pierwsze)
local LoginWindow = Rayfield:CreateWindow({
   Name = "Aftermath | System Kluczy",
   LoadingTitle = "Weryfikacja urządzenia...",
   LoadingSubtitle = "by Rafek",
   ConfigurationSaving = { Enabled = false }
})

local Tab = LoginWindow:CreateTab("Autoryzacja", 4483362458)

Tab:CreateInput({
   Name = "Wpisz swój klucz",
   PlaceholderText = "AFM-XXXX-XXXX",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      local isValid, msg = checkKey(Text)
      
      if isValid then
         Rayfield:Notify({Title = "DOSTĘP PRZYZNANY", Content = msg, Duration = 5})
         task.wait(1)
         LoginWindow:Destroy() -- Zamykamy logowanie, otwieramy menu główne
         
         -----------------------------------------------------------------------
         -- TWOJE FUNKCJE Z GISTA (AFTERMATH)
         -----------------------------------------------------------------------
         
         local Window = Rayfield:CreateWindow({
            Name = "Aftermath Hub",
            LoadingTitle = "Ładowanie funkcji...",
            LoadingSubtitle = "by rafek",
            ConfigurationSaving = {
               Enabled = true,
               FolderName = "AftermathRafek",
               FileName = "Config"
            },
            KeySystem = false,
         })

         local MainTab = Window:CreateTab("Main", 4483362458)
         local Section = MainTab:CreateSection("Główne Funkcje")

         MainTab:CreateButton({
            Name = "Inf Stamina",
            Callback = function()
               game:GetService("Players").LocalPlayer.Character.Stamina.Changed:Connect(function()
                  game:GetService("Players").LocalPlayer.Character.Stamina.Value = 100
               end)
               Rayfield:Notify({Title = "Aktywowano", Content = "Masz nieskończoną staminę!", Duration = 3})
            end,
         })

         MainTab:CreateButton({
            Name = "No Hunger / No Thirst",
            Callback = function()
               game:GetService("Players").LocalPlayer.Character.Hunger.Changed:Connect(function()
                  game:GetService("Players").LocalPlayer.Character.Hunger.Value = 100
               end)
               game:GetService("Players").LocalPlayer.Character.Thirst.Changed:Connect(function()
                  game:GetService("Players").LocalPlayer.Character.Thirst.Value = 100
               end)
               Rayfield:Notify({Title = "Aktywowano", Content = "Głód i pragnienie zamrożone!", Duration = 3})
            end,
         })

         MainTab:CreateButton({
            Name = "Full Bright",
            Callback = function()
               game:GetService("Lighting").Brightness = 2
               game:GetService("Lighting").ClockTime = 14
               game:GetService("Lighting").FogEnd = 100000
               game:GetService("Lighting").GlobalShadows = false
            end,
         })

         Rayfield:Notify({Title = "Gotowe!", Content = "Skrypt Aftermath został załadowany.", Duration = 5})

      else
         -- Jeśli klucz jest zły lub przypisany do kogoś innego
         Rayfield:Notify({Title = "ODMOWA DOSTĘPU", Content = msg, Duration = 5})
      end
   end,
})

print("System kluczy Aftermath aktywny. Twoje HWID: " .. HWID)
