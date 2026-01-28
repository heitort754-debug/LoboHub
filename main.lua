-- Carrega o Lobo Hub normalmente
loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-LoboHub-90542"))()

-- Substitui qualquer Discord antigo pelo seu
task.delay(1.5, function()
    local CoreGui = game:GetService("CoreGui")

    for _,v in pairs(CoreGui:GetDescendants()) do
        -- troca texto visível
        if (v:IsA("TextLabel") or v:IsA("TextButton")) and v.Text then
            if string.find(string.lower(v.Text), "discord") then
                v.Text = "Discord: discord.gg/jktN4dFkK"
            end
        end

        -- intercepta clique de botão
        if v:IsA("TextButton") and string.find(string.lower(v.Text), "discord") then
            v.MouseButton1Click:Connect(function()
                setclipboard("https://discord.gg/jktN4dFkK")
                game.StarterGui:SetCore("SendNotification", {
                    Title = "Discord",
                    Text = "Link do Discord copiado!",
                    Duration = 4
                })
            end)
        end
    end
end)
