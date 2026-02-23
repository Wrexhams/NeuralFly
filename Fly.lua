--[[ Protected by Lua Guard ]]

(function(...) 
--"\091\010\032\032\032\070\108\121\032\083\099\114\105\112\116\032\119\105\116\104\032\071\085\073\032\066\117\116\116\111\110\032\040\067\072\073\073\080\032\069\100\105\116\105\111\110\041\010\032\032\032\1050\1085\1086\1087\1082\1072\032\1074\032\1091\1075\1083\1091\032\1101\1082\1088\1072\1085\1072\032\1076\1083\1103\032\1074\1082\1083\1102\1095\1077\1085\1080\1103\047\1074\1099\1082\1083\1102\1095\1077\1085\1080\1103\032\1087\1086\1083\1105\1090\1072\046\010\032\032\032\1057\1082\1086\1088\1086\1089\1090\1100\032\1084\1077\1085\1103\1077\1090\1089\1103\032\1082\1086\1083\1105\1089\1080\1082\1086\1084\032\1084\1099\1096\1080\044\032\1086\1090\1086\1073\1088\1072\1078\1072\1077\1090\1089\1103\032\1085\1072\032\1082\1085\1086\1087\1082\1077\046\010\093"

local _lllIlIIIIl = game:GetService("\080\108\097\121\101\114\115").LocalPlayer
local _lIllIIIllI = _lllIlIIIIl:GetMouse()
local _lIIllIllll = game:GetService("\085\115\101\114\073\110\112\117\116\083\101\114\118\105\099\101")
local _lIIIIIIIII = game:GetService("\082\117\110\083\101\114\118\105\099\101")
local _llIlllIlII = workspace.CurrentCamera

-- Настройки
local _lIIllIlIll = 0x32          -- базовая скорость
local _IllllIIlll = 0x1    -- множитель
local _IIlllIIIIl = false

-- Переменные для физики
local _lIlIIlllll, bodyVelocity
local _lIlIlIlIII

-- Создание GUI
local _lIIIlIIlIl = Instance.new("\083\099\114\101\101\110\071\117\105")
_lIIIlIIlIl.Name = "\070\108\121\071\085\073"
_lIIIlIIlIl.ResetOnSpawn = false
_lIIIlIIlIl.Parent = _lllIlIIIIl:WaitForChild("\080\108\097\121\101\114\071\117\105")

-- Основная кнопка
local _IlIlIlIlII = Instance.new("\084\101\120\116\066\117\116\116\111\110")
_IlIlIlIlII.Name = "\070\108\121\066\117\116\116\111\110"
_IlIlIlIlII.Size = UDim2.new(0x0, 0x96, 0x0, 0x32)
_IlIlIlIlII.Position = UDim2.new(0x0, 0x14, 0x0, 0x14)  -- левый верхний угол
_IlIlIlIlII.BackgroundColor3 = Color3.fromRGB(0x1E, 0x1E, 0x1E)
_IlIlIlIlII.BackgroundTransparency = 0.2
_IlIlIlIlII.TextColor3 = Color3.fromRGB(0xFF, 0xFF, 0xFF)
_IlIlIlIlII.Font = Enum.Font.GothamBold
_IlIlIlIlII.TextSize = 0x12
_IlIlIlIlII.Text = "\070\108\121\058\032\079\070\070\032\040\083\112\101\101\100\058\032\053\048\041"
_IlIlIlIlII.Draggable = true  -- можно перетаскивать
_IlIlIlIlII.Active = true
_IlIlIlIlII.Parent = _lIIIlIIlIl

-- Скругление углов
local _lIIlIIIIII = Instance.new("\085\073\067\111\114\110\101\114")
_lIIlIIIIII.CornerRadius = UDim.new(0x0, 0x8)
_lIIlIIIIII.Parent = _IlIlIlIlII

-- Функция обновления текста кнопки
local function _IlIIIIllIl()
    local _IlIllllIII = _IIlllIIIIl and "\079\078" or "\079\070\070"
    local _llllllllII = math.floor(_lIIllIlIll * _IllllIIlll + 0.5)
    _IlIlIlIlII.Text = string.format("\070\108\121\058\032\037\115\032\040\083\112\101\101\100\058\032\037\100\041", _IlIllllIII, _llllllllII)
end

-- Функция включения/выключения полёта
local function _IIIlIIIllI()
    _IIlllIIIIl = not _IIlllIIIIl
    
    local _lIllllIlIl = _lllIlIIIIl.Character
    if not _lIllllIlIl then
        -- Если персонажа нет, просто меняем текст и выходим
        _IlIIIIllIl()
        return
    end
    
    local _llIIIlIIII = _lIllllIlIl:FindFirstChildOfClass("\072\117\109\097\110\111\105\100")
    local _lIllllllll = _lIllllIlIl:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
    
    if not _llIIIlIIII or not _lIllllllll then
        _IIlllIIIIl = false  -- не можем летать без частей
        _IlIIIIllIl()
        return
    end
    
    if _IIlllIIIIl then
        -- Включаем полёт
        _llIIIlIIII.PlatformStand = true
        
        _lIlIIlllll = Instance.new("\066\111\100\121\071\121\114\111")
        _lIlIIlllll.P = 9e4
        _lIlIIlllll.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
        _lIlIIlllll.CFrame = _lIllllllll.CFrame
        _lIlIIlllll.Parent = _lIllllllll
        
        bodyVelocity = Instance.new("\066\111\100\121\086\101\108\111\099\105\116\121")
        bodyVelocity.Velocity = Vector3.new(0x0, 0x0, 0x0)
        bodyVelocity.MaxForce = Vector3.new(9e4, 9e4, 9e4)
        bodyVelocity.Parent = _lIllllllll
        
        -- Обработка движения каждый кадр
        _lIlIlIlIII = _lIIIIIIIII.Heartbeat:Connect(function()
            if not _IIlllIIIIl or not _lIllllIlIl or not _lIllllllll or not _lIllllIlIl.Parent then
                -- Автоматически выключаем, если персонаж исчез
                if _IIlllIIIIl then _IIIlIIIllI() end
                return
            end
            
            -- Направление камеры
            local _lIlIlIlIII = _llIlllIlII.CFrame
            local _llIlIIIIII = _lIlIlIlIII.LookVector
            local _lIIlIllIIl = _lIlIlIlIII.RightVector
            local _lIIIlllIll = _lIlIlIlIII.UpVector
            
            -- Вектор движения от WASD (горизонт) и Q/E (вертикаль)
            local _IIlIlllIll = Vector3.new(
                (_lIIllIllll:IsKeyDown(Enum.KeyCode.D) and 0x1 or 0x0) - (_lIIllIllll:IsKeyDown(Enum.KeyCode.A) and 0x1 or 0x0),
                (_lIIllIllll:IsKeyDown(Enum.KeyCode.E) and 0x1 or 0x0) - (_lIIllIllll:IsKeyDown(Enum.KeyCode.Q) and 0x1 or 0x0),
                (_lIIllIllll:IsKeyDown(Enum.KeyCode.W) and 0x1 or 0x0) - (_lIIllIllll:IsKeyDown(Enum.KeyCode.S) and 0x1 or 0x0)
            )
            
            if _IIlIlllIll.Magnitude > 0x0 then
                _IIlIlllIll = _IIlIlllIll.Unit
            end
            
            -- Преобразуем в мировые координаты
            local _lIlIIllIll = (_llIlIIIIII * _IIlIlllIll.Z + _lIIlIllIIl * _IIlIlllIll.X + _lIIIlllIll * _IIlIlllIll.Y) * _lIIllIlIll * _IllllIIlll
            bodyVelocity.Velocity = _lIlIIllIll
            
            -- Поворачиваем персонажа в сторону камеры
            _lIlIIlllll.CFrame = _lIlIlIlIII
        end)
        
    else
        -- Выключаем полёт
        if _lIlIIlllll then _lIlIIlllll:Destroy() _lIlIIlllll = nil end
        if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
        if _lIlIlIlIII then _lIlIlIlIII:Disconnect() _lIlIlIlIII = nil end
        
        if _llIIIlIIII and _llIIIlIIII.Parent then
            _llIIIlIIII.PlatformStand = false
        end
    end
    
    _IlIIIIllIl()
end

-- Нажатие на кнопку
_IlIlIlIlII.MouseButton1Click:Connect(_IIIlIIIllI)

-- Регулировка скорости колёсиком мыши
_lIllIIIllI.WheelForward:Connect(function()
    _IllllIIlll = math.min(_IllllIIlll + 0.1, 0x5)
    _IlIIIIllIl()
end)

_lIllIIIllI.WheelBackward:Connect(function()
    _IllllIIlll = math.max(_IllllIIlll - 0.1, 0.2)
    _IlIIIIllIl()
end)

-- Сброс при смерти персонажа
_lllIlIIIIl.CharacterAdded:Connect(function()
    if _IIlllIIIIl then
        -- Если персонаж умер во время полёта, выключаем режим
        _IIlllIIIIl = false
        -- Очищаем переменные (они могли быть уничтожены автоматически)
        _lIlIIlllll = nil
        bodyVelocity = nil
        if _lIlIlIlIII then _lIlIlIlIII:Disconnect() _lIlIlIlIII = nil end
        _IlIIIIllIl()
    end
end)

-- При запуске скрипта убеждаемся, что полёт выключен
_IIlllIIIIl = false
_IlIIIIllIl()

print("\070\108\121\032\071\085\073\032\1079\1072\1075\1088\1091\1078\1077\1085\046\032\1053\1072\1078\1084\1080\032\1085\1072\032\1082\1085\1086\1087\1082\1091\032\1076\1083\1103\032\1089\1090\1072\1088\1090\1072\046")
 end)(...)
