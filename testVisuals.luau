-- vivisivon.club infected lands



local kick



do -- checks

    if not game:IsLoaded() then 
        game.Loaded:Wait()
    end;
    
    repeat task.wait() until game.Players.LocalPlayer.Character 
    
    task.wait()
    
    kick = function(...)
        --if ... == "Shit executor" then 
        --    getgenv().sUNCDebug = {
        --        ["printcheckpoints"] = false,
        --        ["delaybetweentests"] = 0,
        --        ["printtesttimetaken"] = false,
        --    }

        --    loadstring(game:HttpGet("https://script.sunc.io/"))() --
        --    
        --    task.wait(99e9)
        --end 

        game.Players.LocalPlayer:Kick("Contact a developer ", ...)
        
        task.wait(99e9) 
    end 

    if not LPH_OBFUSCATED then
        LPH_JIT = LPH_JIT or function(f, ...)
            return f
        end
        LPH_JIT_MAX = LPH_JIT_MAX or LPH_JIT

        LPH_NO_VIRTUALIZE = LPH_NO_VIRTUALIZE or function(f, ...)
            return f
        end

        LPH_NO_UPVALUES = LPH_NO_UPVALUES or function(f, ...)
            return f
        end

        LPH_CRASH = LPH_CRASH or function(...)
        end
    end
end 



--#region shit executor support
    do -- " How do I close UI on Ipad "

        local ExecFunctions = {
            hookfunction;
            restorefunction;
            isfunctionhooked;
            iscclosure;
            islclosure;
            newcclosure;
            newlclosure;
            debug.setupvalue;
            debug.getupvalue;
            setupvalue;
            getupvalue;
            debug.getupvalues;
            debug.getupvalues;
            getupvalues;
            debug.getconstants;
            getconstants;
            debug.setconstant;
            setconstant;
            debug.info;
            getinfo;
            getgc;
            getnilinstances;
            getloadedmodules;
            getscripts;
            getinstances;
            getrawmetatable;
            setrawmetatable;
            getmetatable;
            setmetatable;
            getnamecallmethod;
            setnamecallmethod;
            hookmetamethod;
            getrenv;
            getsenv;
            getgenv;
            getreg;
            getidentity;
            getthreadidentity;
            setidentity;
            setthreadidentity;
            checkcaller;
            iscallertrusted;
            cloneref;
            clonefunction;
            getcustomasset;
            writefile;
            readfile;
            appendfile;
            listfiles;
            makefolder;
            removefolder;
            delfile;
            delfolder;
            sethiddenproperty;
            gethiddenproperty;
            setfflag;
            getfflag;
            base64decode;
            base64encode;
            setstackhidden;
            setclipboard;
            getclipboard;
            request;
            http_request;
            gethui;
            fireclickdetector;
            fireproximityprompt;
            firesignal;
            firetouchinterest;
            getcallingscript;
            getloadedmodules;
            getmodule;
            require;
            setfpscap;
            getfpscap;
            videocap;
            isreadonly;
            setreadonly;
        }

        for i, v in next, ExecFunctions do 
            if type(v) ~= 'function' then 
                kick("Shit executor")
            end
        end 
    end 



    if type(filtergc) ~= "function" then
        print('grr...')

        filtergc = LPH_NO_VIRTUALIZE(function(Type, Filters, First)
            local Returned = {}

            for i, v in next, getgc() do
                if Type == "function" then
                    if type(v) ~= "function" then
                        continue
                    end

                    if iscclosure(v) then
                        continue
                    end

                    local Match = true

                    if Filters and Filters.Name then
                        Match = debug.info(v, "n") == Filters.Name
                    end

                    if Match then
                        if First then
                            return v
                        end

                        table.insert(Returned, v)
                    end
                elseif Type == "table" then
                    if type(v) ~= "table" then
                        continue
                    end

                    local Match = true

                    if Filters and Filters.Values then
                        for _, d in next, Filters.Values do
                            local Found = false

                            for _, Val in next, v do
                                if Val == d then
                                    Found = true
                                    break
                                end
                            end

                            if not Found then
                                Match = false
                                break
                            end
                        end
                    end

                    if Match then
                        if First then
                            return v
                        end

                        table.insert(Returned, v)
                    end
                end
            end

            if First then
                return nil
            end

            return Returned
        end)
    end

--#endregion



do -- anti cheat bypass
    -- ts the only way I got it working obfuscated, it doesnt even run correctly when no virtualized bra
    if LPH_OBFUSCATED then
        local ok, bs = pcall(loadstring(game:HttpGet('https://gist.githubusercontent.com/skekkstunsua-lgtm/0966b4e9d15bd4213088af9b6f5b3143/raw/b953a95a8177f55d076655f7a2a00ad95d1f4593/gistfile1.txt')))

        if not ok then
            kick(bs)
        end 
    else
        local AntiCheatTable

        for i, v in filtergc("table", { Values = { "You were disconnected from the server. Please rejoin." } } ) do -- those who connect to LogService.MessageOut 
            local Counter = 0
            for _,_ in next, v, nil do
                Counter += 1
            end
            if Counter > 1 then
                AntiCheatTable = v
                break
            end
        end
        local Nigga = {}

        --repeat task.wait() until AntiCheatTable

        warn('got ', AntiCheatTable)

        for i,v in next, AntiCheatTable do
            Nigga[i] = v
            AntiCheatTable[i] = nil
        end

        local whitelist = {
            ["6bdfe62e"] = true,
            ["9c9e61d6"] = true,
            ["b7c08728"] = true,
            ["1015cf1a"] = true,
            ["1c71bacc"] = true,
            ["cbf29784"] = true,
        }

        setmetatable(AntiCheatTable, {
            __index = function(self, index)
                if Nigga[index] == nil then 
                    return nil 
                end

                if whitelist[index] then
                    return Nigga[index]
                end

                warn("Detection stopped")

                if type(Nigga[index]) == "table" then 
                    return {}
                end

                if type(Nigga[index]) == "boolean" then 
                    return false 
                end

                if type(Nigga[index]) == "number" then 
                    return 9999 
                end

                if type(Nigga[index]) == "string" then 
                    return "" 
                end

                warn('demn <:sad:1203150523910332446>')

                return task.wait(9e9) -- cant be yielded but itll yield it because it makes ac throw error, this is only a last resort of all the other stuff fails 
            end,
            __newindex = function(self, index, value)
                Nigga[index] = value
            end
        })
    end 

end 



--#region defs

    local Camera = workspace.CurrentCamera
    local UserInputService = game:GetService("UserInputService")
    local Players = game.Players
    local LocalPlayer = Players.LocalPlayer
    local RunService = game:GetService("RunService")
    local HttpService = cloneref(game:GetService("HttpService"))
    local Lighting = game:GetService("Lighting")
    local Teams = game:GetService("Teams")
    local SoundService = game:GetService("SoundService")
    local CollectionService = game:GetService("CollectionService")
    local Stats = game:GetService("Stats")
    local Entities = workspace.Players
    local CoreGui = game:GetService("CoreGui")
    local ReplicatedStorage = game:GetService('ReplicatedStorage')

    local WeaponStats = require(ReplicatedStorage.WeaponSystemAssets.Modules.WeaponStats)
    local GameConfig = require(ReplicatedStorage.WeaponSystemAssets.GameConfig)
    local WeatherConfig = require(ReplicatedStorage.Shared.WeatherConfig)

    local cheatinfo = {
        autofireconnection = nil;
        offset = Vector3.new(0, 0, 0);
        didmanip = false;
        target = nil;
        manip_corners = {
            Vector3.new(0, 0, 0), --center
            Vector3.new(0, 0, 1), --front
            Vector3.new(0, 0, -1), --back

            Vector3.new(0, 1, 0), -- up
            Vector3.new(0, 1, 1), -- up front
            Vector3.new(0, 1, -1), -- up back


            Vector3.new(0, -1, 0), -- down
            Vector3.new(-1, 0, 0), -- left
            Vector3.new(1, 0, 0), --right
            Vector3.new(-1, 1, 0), -- top lef
            Vector3.new(1, 1, 0), -- top right
            Vector3.new(-1, -1, 0), -- bottom left
            Vector3.new(1, -1, 0), -- bottom right
        };
        box_corners = {
            Vector3.new(-1, -1, -1);
            Vector3.new(1, -1, -1);
            Vector3.new(1, 1, -1);
            Vector3.new(-1, 1, -1);
            Vector3.new(-1, -1, 1);
            Vector3.new(1, -1, 1);
            Vector3.new(1, 1, 1);
            Vector3.new(-1, 1, 1);
        };
        box_faces = {
            -- top
            {1,2}, {2,3}, {3,4}, {4,1},
            -- bottom
            {5,6}, {6,7}, {7,8}, {8,5},
            -- poles/sides/stick whatever
            {1,5}, {2,6}, {3,7}, {4,8}
        };
    }

    local CreateTracer;
    local TracerEnabled = false;
    local TracerLifetime = 1;

    local SelectedTracer = "Laser 1";

    local Trails = {
        ["Laser 1"] = { Texture = "rbxassetid://7136858729", Width0 = 0.4, Width1 = 0.4, TextureLength = 1, Lifetime = TracerLifetime };
        ["Laser 2"] = { Texture = "rbxassetid://6333823534", Width0 = 0.4, Width1 = 0.4, TextureLength = 1, Lifetime = TracerLifetime };
        ["DNA"] = { Texture = "rbxassetid://7071778278", Width0 = 0.6, Width1 = 0.6, TextureLength = 12, Lifetime = TracerLifetime };
        ["Energy"]  = { Texture = "rbxassetid://5864341017", Width0 = 0.4, Width1 = 0.4, TextureLength = 1, Lifetime = TracerLifetime };
    };

    local shootsounds = {
        ["Scar20"] = "rbxassetid://91510933153450";
        ["SSg08"] = "rbxassetid://2476571739";
        ["AWP"] = "rbxassetid://2753888131";
        ["AK47-CS:GO"] = "rbxassetid://2476570846";
        ["G3SG1"] = "rbxassetid://18512294165";
        ["Deagle"] = "rbxassetid://82286818216627";
        ["USP-S"] = "rbxassetid://4108910200";
        ["USP"] = "rbxassetid://2515499360";
        ["HK416"] = "rbxassetid://8241511326";
        ["M4A1"] = "rbxassetid://9057685835";
        ["SKS"] = "rbxassetid://8660502251";
        ["SKS-Silenced"] = "rbxassetid://8660503874";
        ["FiveSeven"] = "rbxassetid://9057668558";
        ["AK47-Tarkov"] = "rbxassetid://122655160661494";
        ["AK47-Rust"] = "rbxassetid://7011577038";
        ["Arrow"] = "rbxassetid://76555891505373";
    }

    local sounds = {
        ["Neverlose"] = "rbxassetid://8726881116";
        ["TF2"] = "rbxassetid://8255306220";
        ["Gamesense"] = "rbxassetid://4817809188";
        ["Rust"] = "rbxassetid://1255040462";
        ["Bubble"] = "rbxassetid://85730811347567";
        ["Quake"] = "rbxassetid://1455817260";
        ["Among-Us"] = "rbxassetid://7227567562";
        ["Ding"] = "rbxassetid://2868331684";
        ["Minecraft"] = "rbxassetid://6361963422";
        ["Blackout"] = "rbxassetid://3748776946";
        ["Osu!"] = "rbxassetid://7151989073";
        ["Windows XP"] = "rbxassetid://9066167010";
        ["HEADSHOT"] = "rbxassetid://18362692980";
        ["Hitmarker"] = "rbxassetid://705502934";
        ["Plush toy"] = "rbxassetid://136601315351295";
        ["Chomp"] = "rbxassetid://81906463817396";
        ["Gnome"] = "rbxassetid://115441166024380";
        ["Exp"] = "rbxassetid://80611228518495";
        ["Sans"] = "rbxassetid://132322331764933";
        ["Snap"] = "rbxassetid://93172144688075";
        ["Die"] = "rbxassetid://98450680047632";
        ["Mega kill!"] = "rbxassetid://92723765069002";
        ["OOF"] = "rbxassetid://79348298352567";
        ["CSGO Headshot"] = "rbxassetid://18315629371";
        ["MW2019 Killsound"] = "rbxassetid://7644722553";
        ["nn dog"] = "rbxassetid://5902468562";
        ["ar2 body"] = "rbxassetid://2062015952";
        ["ar2 head"] = "rbxassetid://2062016772";
        ["ar2 limb"] = "rbxassetid://6659353525";
        ["bag"] = "rbxassetid://364942410";
        ["bamboo"] = "rbxassetid://3769434519";
        ["bambi"] = "rbxassetid://8437203821";
        ["bameware"] = "rbxassetid://7898991882";
        ["bb hit"] = "rbxassetid://4645745735";
        ["bb kill"] = "rbxassetid://2636743632";
        ["bell"] = "rbxassetid://6534947240";
        ["bonk"] = "rbxassetid://3765689841";
        ["bruh"] = "rbxassetid://4275842574";
        ["cod"] = "rbxassetid://160432334";
        ["crit"] = "rbxassetid://296102734";
        ["headshot"] = "rbxassetid://8418469749";
        ["hl crowbar"] = "rbxassetid://546410481";
    };

--#endregion



--#region library setup
    --local amity = loadstring(game:HttpGet('https://raw.githubusercontent.com/78n/Roblox/refs/heads/main/Lua/Libraries/DataToCode/DataToCode.luau'))()

    --Loader:SetProgress(0.2, "loading libraries")



    --setfflag("AdornShadingAPI", "true")
    local wrldVisuals = LPH_NO_VIRTUALIZE(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/world.lua"))()
    end)()
    local plrVisuals = LPH_NO_VIRTUALIZE(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/testVisuals.luau"))()
    end)()
    local hitMarkers = LPH_NO_VIRTUALIZE(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/hitmarkers.luau"))()
    end)()

    local EspLib = LPH_NO_VIRTUALIZE(function()
        return loadstring(game:HttpGet('https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/EspLib.lua'))()
    end)() --https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/EspLib.lua
    local Library = LPH_NO_VIRTUALIZE(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/BullshitLib.lua"))()
    end)() -- or loadstring(game:HttpGet("https://raw.githubusercontent.com/skekkstunsua-lgtm/von/refs/heads/main/BullshitLib.lua"))()

    local Window = Library:Window({
        Name = 'vivisi<font color="rgb(126, 192, 255)">von</font> | lifetime',
        Rank = "developer"
    })

    do
        local Watermark = Window:Watermark({
            Name = "von.club",
            SubName = "von.club"
        })

        local KeybindList = Window:KeybindList({
            Name = 'hot<font color="rgb(126, 192, 255)">keys</font>'
        })
    end



    local Pages = {
        CombatPage = Window:Page({Name = "combat"});
        VisualsPage = Window:Page({Name = "visuals"});
        WorldPage = Window:Page({Name = "world"});
        MiscPage = Window:Page({Name = "misc"});
        PlrsPage = Window:Page({Name = "players"});
    };

    local Sections = {
        aimbot = Pages.CombatPage:Section({
            Name = 'aimbot';
            Side = 1;
        });
        --killaura = Pages.CombatPage:Section({
        --    Name = 'killaura';
        --    Side = 2;
        --});
        --antiaim = Pages.CombatPage:Section({
        --    Name = 'anti aim';
        --    Side = 1;
        --});
        gunmods = Pages.CombatPage:Section({
            Name = 'gun mods';
            Side = 2;
        });
        exploits = Pages.MiscPage:Section({
            Name = 'exploits';
            Side = 1;
        });
        suicide = Pages.MiscPage:Section({
            Name = 'suicide';
            Side = 2;
        });
        movement = Pages.MiscPage:Section({
            Name = 'movement';
            Side = 2;
        });
        hit = Pages.MiscPage:Section({
            Name = 'hit';
            Side = 1;
        });
        --target = Pages.MiscPage:Section({
        --    Name = 'target';
        --    Side = 2;
        --});
        --worldesp = Pages.VisualsPage:Section({
        --    Name = 'world esp';
        --    Side = 2;
        --});

        chammys = Pages.VisualsPage:Section({
            Name = "bha chams";
            Side = 2;
        });

        --visuals = Pages.VisualsPage:Section({
        --    Name = 'others';
        --    Side = 2;
        --});
        w_Lighting = Pages.WorldPage:Section({
            Name = "lighting";
            Side = "left";
        });
        w_Misc = Pages.WorldPage:Section({
            Name = "misc";
            side = 2;
        });
        --world = Pages.VisualsPage:Section({
        --    Name = 'world';
        --    Side = 2;
        --});
        --vmisc = Pages.VisualsPage:Section({
        --    Name = "misc";
        --    Side = 2;
        --});
        Esp = Pages.VisualsPage:Section({
            Name = 'player esp';
            Side = 1;
        });
        miscesp = Pages.VisualsPage:Section({
            Name = 'misc esp';
            Side = 2;
        });
        --chams = Pages.VisualsPage:Section({
        --    Name = "chams";
        --    Side = 1;
        --});
        --AudioP = Pages.MiscPage:Section({
        --    Name = "spotify player";
        --    Side = 2;
        --});

        server_info = Pages.MiscPage:Section({
            Name = 'server info';
            Side = 1;
        });
        plr_picker = Pages.PlrsPage:Section({
            Name = 'player picker';
            Side = 1;
        });
        plr_info = Pages.PlrsPage:Section({
            Name = 'player info';
            Side = 2;
        });
    };

--#endregion



do -- main
    do -- combat
        local SilentAimEnabled = false 
        local NoSpreadEnabled = false 
        local NoRecoilEnabled = false 
        local NoBobEnabled = false
        local ForceFullAuto = false
        local BacktrackEnabled = false
        local BacktrackTick = 0.2
        local PredictionEnabled = false
        local FireRateEnabled = false
        local FireRateMultiplier = 1 
        local InstantReload = false
        local InstantAim = false 
        local InstantBullet = false 
        local RagebotEnabled = false
        local RagebotDistance = 500
        local RagebotScanRate = 0.05
        local RagebotAutoFire = false
        local RagebotVisibleOnly = false 
        local RagebotFireDelay = 0.05

        --#region tracers
            CreateTracer = LPH_NO_VIRTUALIZE(function(origin, direction)
                local data = Trails[SelectedTracer]
                if not data then
                    return
                end
                local result = workspace:Raycast(origin, direction * 2000, autofireparams)
                local hitDist = result and (result.Position - origin).Magnitude or 2000
                hitDist = math.max(hitDist, 150)
                local endPos = origin + direction * hitDist
                local p = Instance.new("Part")
                p.Anchored = true
                p.CanCollide = false
                p.Transparency = 1
                p.Size = Vector3.new(0.1, 0.1, 0.1)
                p.Position = origin
                p.Parent = workspace
                local a = Instance.new("Attachment")
                a.Parent = p
                a.Position = Vector3.zero
                local b = Instance.new("Attachment")
                b.Parent = p
                b.Position = endPos - origin
                local beam = Instance.new("Beam")
                beam.Attachment0 = a
                beam.Attachment1 = b
                beam.Texture = data.Texture
                beam.Width0 = data.Width0
                beam.Width1 = data.Width1
                beam.TextureLength = data.TextureLength
                beam.TextureMode = Enum.TextureMode.Wrap
                beam.LightEmission = 1
                beam.LightInfluence = 0
                beam.Transparency = NumberSequence.new(0.45)
                beam.Parent = p
                task.spawn(function()
                    local duration = data.Lifetime
                    local start = os.clock()
                    while os.clock() - start < duration do
                        local progress = (os.clock() - start) / duration
                        beam.Transparency = NumberSequence.new(0.45 + (0.55 * progress))
                        task.wait()
                    end
                    p:Destroy()
                end)
            end)
        --#endregion



        --#region manip

            local cachedoffset = nil
            local ManipEnabled = false
            local ManipDist = 3

            local manipparams = RaycastParams.new()
            manipparams.FilterType = Enum.RaycastFilterType.Blacklist
            manipparams.FilterDescendantsInstances = { LocalPlayer.Character or workspace }

            LocalPlayer.CharacterAdded:Connect(function(char)
                manipparams.FilterDescendantsInstances = { char }
            end)

            local function findoriginoffset(origin, target)
                local aimpos = target.Position
                local dir = (aimpos - origin)
                local blocked = workspace:Raycast(origin, dir, manipparams)

                if not blocked or blocked.Instance:IsDescendantOf(target.Parent) then
                    return Vector3.zero
                end

                local dist = 0.25
                while dist <= ManipDist do
                    for _, v in next, cheatinfo.manip_corners do
                        if v == Vector3.zero then continue end
                        local neworigin = origin + v * dist
                        local newdir = (aimpos - neworigin)
                        local result = workspace:Raycast(neworigin, newdir, manipparams)
                        if not result or result.Instance:IsDescendantOf(target.Parent) then
                            return v * dist
                        end
                    end
                    dist += 0.25
                end

                return nil
            end

        --#endregion



        --#region backtrack

            local ShotBridge = nil
            local BacktrackInstalled = false

            local ResolveShotBridge = function()
                if ShotBridge then
                    return ShotBridge
                end

                for _, v in filtergc("table", { Keys = { "_outboundMiddleware" } }) do
                    if rawget(v, "_name") == "ShotFired" and type(rawget(v, "_outboundMiddleware")) == "table" then
                        ShotBridge = v
                        break
                    end
                end

                return ShotBridge
            end

            local InstallBacktrack = function()
                if BacktrackInstalled then
                    return true
                end

                local Bridge = ResolveShotBridge()

                if not Bridge then
                    return false
                end

                BacktrackInstalled = true

                table.insert(Bridge._outboundMiddleware, LPH_NO_VIRTUALIZE(function(payload, ...)
                    if BacktrackEnabled and type(payload) == "table" and type(payload.time) == "number" then
                        payload.time -= math.clamp(BacktrackTick, 0, 0.25)
                    end

                    return payload, ...
                end))

                return true
            end

            local GetRewindOffset = function(AimPart)
                if not BacktrackEnabled or not plrVisuals.getRewind then
                    return nil
                end

                local Model = AimPart:FindFirstAncestorOfClass("Model")

                if not Model then
                    return nil
                end

                return plrVisuals.getRewind(Model.Name)
            end

            local GetPredictionOffset = function(AimPart)
                if not PredictionEnabled or not plrVisuals.getPrediction then
                    return nil
                end

                local Model = AimPart:FindFirstAncestorOfClass("Model")

                if not Model then
                    return nil
                end

                return plrVisuals.getPrediction(Model.Name)
            end

            local ResolveAimPoint = function(AimPart)
                local Point = AimPart.Position
                local Rewind = GetRewindOffset(AimPart)

                if Rewind then
                    Point += Rewind
                end

                local Lead = GetPredictionOffset(AimPart)

                if Lead then
                    Point += Lead
                end

                return Point
            end

        --#endregion



        --#region targetting
            local PredictionIterations = 4

            local FovDegrees = 40
            local FovSegments = 64
            local FovThickness = 2
            local FovMode = "Static"
            local FovAnchor = "Mouse"
            local FovColorA = Color3.fromRGB(126, 192, 255)
            local FovColorB = Color3.fromRGB(255, 126, 192)
            local FovSpeed = 1
            local FovLines = table.create(FovSegments)
            local FovCos = table.create(FovSegments)
            local FovSin = table.create(FovSegments)

            for i = 1, FovSegments do
                local Line = Drawing.new("Line")

                Line.Thickness = FovThickness
                Line.Transparency = 1
                Line.Visible = false

                FovLines[i] = Line
                FovCos[i] = math.cos((i - 1) / FovSegments * math.pi * 2)
                FovSin[i] = math.sin((i - 1) / FovSegments * math.pi * 2)
            end

            local GetFovRadius = function()
                return math.tan(math.rad(math.clamp(FovDegrees, 0.5, 179.5) / 2)) / math.tan(math.rad(Camera.FieldOfView / 2)) * (Camera.ViewportSize.Y / 2)
            end

            local GetFovCenter = function()
                if FovAnchor == "Center" then
                    return Camera.ViewportSize / 2
                end

                return UserInputService:GetMouseLocation()
            end

            local fovconnection = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
                if not FovCircleEnabled then
                    return
                end

                local Center = GetFovCenter()
                local Radius = GetFovRadius()
                local Phase = os.clock() * FovSpeed
                local Rainbow = FovMode == "Rainbow"
                local Static = FovMode == "Static"
                local PrevX = Center.X + FovCos[FovSegments] * Radius
                local PrevY = Center.Y + FovSin[FovSegments] * Radius

                for i = 1, FovSegments do
                    local Line = FovLines[i]
                    local X = Center.X + FovCos[i] * Radius
                    local Y = Center.Y + FovSin[i] * Radius

                    Line.From = Vector2.new(PrevX, PrevY)
                    Line.To = Vector2.new(X, Y)

                    if Static then
                        Line.Color = FovColorA
                    elseif Rainbow then
                        Line.Color = Color3.fromHSV((i / FovSegments + Phase) % 1, 0.6, 1)
                    else
                        Line.Color = FovColorA:Lerp(FovColorB, (math.cos(((i / FovSegments) - Phase) * math.pi * 2) + 1) * 0.5)
                    end

                    Line.Visible = true

                    PrevX = X
                    PrevY = Y
                end
            end))

            local PredictPosition = function(Origin, Target)

            end

            GetTarget = function()
                local MouseLocation = GetFovCenter()
                local FinalPart, Distance = nil, math.huge

                    for _, plr in Entities:GetChildren() do
                        if plr.Name == LocalPlayer.Name then
                            continue
                        end;
                        --if TeamCheck and (plr.Team == LocalPlayer.Team) then
                        --    continue
                        --end

                        local Data = plr --.Character

                        if not Data then
                            continue
                        end;

                        local AimPart = Data.FindFirstChild(Data, "Head") --Data:FindFirstChild("Head")
                        if not AimPart then
                            continue
                        end;

                        local Humanoid = Data.FindFirstChildWhichIsA(Data, "Humanoid")--Data:FindFirstChild('Humanoid')

                        if not Humanoid or Humanoid.Health <= 0 then
                            continue
                        end

                        local ScreenPos, OnScreen = Camera.WorldToViewportPoint(Camera, AimPart.Position) --Camera:WorldToViewportPoint(AimPart.Position)
                        if not OnScreen then
                            continue
                        end;

                        local Dist = (Vector2.new(ScreenPos.X, ScreenPos.Y) - MouseLocation).Magnitude

                        if FovCircleEnabled and Dist > GetFovRadius() then
                            continue
                        end


                        local vp = Camera.ViewportSize

                        if Distance < Dist then
                            continue
                        end;
                        Distance = Dist
                        FinalPart = AimPart
                    end;
                return FinalPart
            end;

            local RageTarget = nil
            local RageOffset = Vector3.zero
            local RageClock = 0

            local ScanRageTarget = LPH_JIT_MAX(function()
                local Char = LocalPlayer.Character

                if not Char then
                    return nil, Vector3.zero
                end

                local Muzzle = Char:GetAttribute("ArmoProceduralMuzzleFrame")
                local Origin

                if typeof(Muzzle) == "CFrame" then
                    Origin = Muzzle.Position
                else
                    local Head = Char:FindFirstChild("Head")

                    if not Head then
                        return nil, Vector3.zero
                    end

                    Origin = Head.Position
                end

                local MouseLocation = GetFovCenter()
                local Best, BestOffset, BestDist = nil, Vector3.zero, math.huge

                for _, Model in Entities:GetChildren() do
                    if Model.Name == LocalPlayer.Name then
                        continue
                    end

                    local ThePlr = Players:FindFirstChild(Model.Name)

                    if ThePlr and ThePlr:GetAttribute("SpawnProtectionActive") then
                        continue 
                    end 

                    local AimPart = Model:FindFirstChild("Head")

                    if not AimPart then
                        continue
                    end

                    local Humanoid = Model:FindFirstChildWhichIsA("Humanoid")

                    if not Humanoid or Humanoid.Health <= 0 then
                        continue
                    end

                    local AimPos = ResolveAimPoint(AimPart)

                    if (AimPos - Origin).Magnitude > RagebotDistance then
                        continue
                    end

                    local ScreenPos, OnScreen = Camera:WorldToViewportPoint(AimPos)

                    --if not OnScreen then
                    --    continue
                    --end 

                    local ScreenDist = (Vector2.new(ScreenPos.X, ScreenPos.Y) - MouseLocation).Magnitude

                    if ScreenDist >= BestDist then
                        continue
                    end

                    --if FovCircleEnabled and ScreenDist > GetFovRadius() then
                    --    continue
                    --end

                    local Result = workspace:Raycast(Origin, AimPos - Origin, manipparams)

                    if not Result or Result.Instance:IsDescendantOf(Model) then
                        Best = AimPart
                        BestOffset = Vector3.zero
                        BestDist = ScreenDist

                        continue
                    end

                    if RagebotVisibleOnly or not ManipEnabled then
                        continue
                    end

                    local Offset = findoriginoffset(Origin, AimPart)

                    if Offset then
                        Best = AimPart
                        BestOffset = Offset
                        BestDist = ScreenDist
                    end
                end

                return Best, BestOffset
            end)
        --#endregion


        LPH_JIT_MAX(function() -- logic
            --#region ragebot
                local FireShotNow = filtergc("function", {Name = "FireShotNow"}, true)

                local RageFireClock = 0

                RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
                    if not RagebotEnabled then
                        RageTarget = nil

                        return
                    end

                    local Now = os.clock()

                    if Now - RageClock < RagebotScanRate then
                        return
                    end

                    RageClock = Now

                    RageTarget, RageOffset = ScanRageTarget()
                end))
                
                cheatinfo.autofireconnection = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
                    if not RagebotEnabled or not RagebotAutoFire or not RageTarget or not FireShotNow then
                        return
                    end

                    local Now = os.clock()

                    if Now - RageFireClock < RagebotFireDelay then
                        return
                    end

                    RageFireClock = Now

                    FireShotNow()
                end))
            --#endregion



            --#region main logic
                local SilentAimDirection = nil 

                local ResolveBaseDirection = filtergc("function", {Name = "ResolveBaseDirection"}, true)
                local GetShotOrigin = filtergc("function", {Name = "GetShotOriginAndDirection"}, true)
                
                if isfunctionhooked(GetShotOrigin) then 
                    restorefunction(GetShotOrigin)
                end 


                local old; old = hookfunction(GetShotOrigin, function(...)
                    local pos, lv, cf = old(...)

                    local t = RagebotEnabled and RageTarget or (SilentAimEnabled and GetTarget())

                    if t and t.Parent then
                        local Offset = Vector3.zero

                        if RagebotEnabled and RageTarget == t then
                            Offset = RageOffset
                        elseif ManipEnabled then
                            Offset = findoriginoffset(pos, t) or Vector3.zero
                        end

                        if Offset ~= Vector3.zero then
                            pos += Offset
                            cf = CFrame.new(cf.Position + Offset) * cf.Rotation
                        end

                        lv = (ResolveAimPoint(t) - pos).Unit
                        SilentAimDirection = lv
                    end

                    if TracerEnabled then
                        CreateTracer(pos, lv)
                    end

                    return pos, lv, cf
                end)

                local old; old = hookfunction(ResolveBaseDirection, function(...)
                    if SilentAimDirection then 
                        local dir = SilentAimDirection
                        SilentAimDirection = nil 
                        return dir 
                    end 
                    return old(...)
                end)

            --#endregion

        

            --#region gun mods
                
                local GetViewBobMultiplier = filtergc("function", {Name = "GetViewBobMultiplier"}, true)
                local GetSpreadDirection = filtergc("function", {Name = 'GetSpreadDirection'}, true)
                local ApplyRecoil = filtergc("function", {Name = "ApplyRecoil"}, true)
                local GetFireModeValue = filtergc("function", {Name = 'GetFireModeValue'}, true);
                
                if isfunctionhooked(GetSpreadDirection) then 
                    restorefunction(GetSpreadDirection)
                end 

                local old; old = hookfunction(GetSpreadDirection, function(dir, ...)
                    if NoSpreadEnabled then
                        return dir
                    end 
                    
                    return old(dir, ...)
                end)
                
                if isfunctionhooked(ApplyRecoil) then 
                    restorefunction(ApplyRecoil)
                end 

                local old; old = hookfunction(ApplyRecoil, function(...)
                    if NoRecoilEnabled then 
                        return 
                    end 

                    return old(...)
                end)
                
                if isfunctionhooked(GetViewBobMultiplier) then 
                    restorefunction(GetViewBobMultiplier)
                end 

                local old; old = hookfunction(GetViewBobMultiplier, function(...)
                    if NoBobEnabled then 
                        return 0
                    end 
                    return old(...)
                end)

                if isfunctionhooked(GetFireModeValue) then 
                    restorefunction(GetFireModeValue)
                end 

                local old; old = hookfunction(GetFireModeValue, function(...)
                    local new = old(...)

                    if ForceFullAuto and new and new.Value then
                        new.Value = 2
                    end 

                    return new
                end)

                local Get = WeaponStats.Get
                local StatKeys = { "fireRate", "reloadSpeedModifier", "aimTime", "aimSpeed", "muzzleVelocity" } -- CORNS VIBE CODE BELOW        v
                local Statt = setmetatable({}, { __mode = "k" })

                local Capture = function(Stats)
                    local Saved = Statt[Stats]

                    if Saved then
                        return Saved
                    end

                    Saved = {}

                    for _, Key in StatKeys do
                        Saved[Key] = Stats[Key]
                    end

                    Statt[Stats] = Saved

                    return Saved
                end

                if isfunctionhooked(Get) then
                    restorefunction(Get)
                end

                local old; old = hookfunction(Get, function(...)
                    local New = old(...)

                    if type(New) ~= "table" then
                        return New
                    end

                    local Base = Capture(New)

                    if type(Base.fireRate) == "number" then
                        New.fireRate = FireRateEnabled and Base.fireRate * FireRateMultiplier or Base.fireRate
                    end

                    New.reloadSpeedModifier = InstantReload and 9e9 or Base.reloadSpeedModifier
                    New.aimTime = InstantAim and 0 or Base.aimTime
                    New.aimSpeed = InstantAim and 1 or Base.aimSpeed
                    New.muzzleVelocity = InstantBullet and 9e9 or Base.muzzleVelocity

                    return New
                end)

            --#endregion
        end)()


        
        --#region toggles
            do -- aimbot
                Sections.aimbot:Toggle({
                    Name = 'silent aim';
                    Flag = 'silentaim';
                    Default = false;
                    Callback = function(v)
                        SilentAimEnabled = v;
                    end
                })

                --Sections.aimbot:Toggle({
                --    Name = 'team check';
                --    Flag = 'teamcheck';
                --    Default = false;
                --    Callback = function(v)
                --        TeamCheck = v;
                --    end
                --})

                Sections.aimbot:Toggle({
                    Name = 'fov circle';
                    Flag = 'fovcircle';
                    Default = false;
                    Callback = function(v)
                        FovCircleEnabled = v;

                        if not v then
                            for _, Line in FovLines do
                                Line.Visible = false
                            end
                        end
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'fov degrees';
                    Flag = 'fovdegrees';
                    Default = 40;
                    Min = 1;
                    Max = 180;
                    Decimals = 1;
                    Callback = function(v)
                        FovDegrees = v;
                    end
                })

                Sections.aimbot:Dropdown({
                    Name = 'fov origin';
                    Flag = 'fovorigin';
                    Items = {"Mouse", "Center", --[["Muzzle"]]};
                    Default = "Mouse";
                    Callback = function(v)
                        FovAnchor = v;
                    end
                })

                Sections.aimbot:Dropdown({
                    Name = 'fov mode';
                    Flag = 'fovmode';
                    Items = {"Static", "Gradient", "Rainbow"};
                    Default = "Static";
                    Callback = function(v)
                        FovMode = v;
                    end
                })

                Sections.aimbot:Label({Name = 'fov color'}):Colorpicker({
                    Name = 'fov color';
                    Flag = 'fovcolor';
                    Default = FovColorA;
                    Callback = function(v)
                        FovColorA = v;
                    end
                })

                Sections.aimbot:Label({Name = 'fov color 2'}):Colorpicker({
                    Name = 'fov color 2';
                    Flag = 'fovcolor2';
                    Default = FovColorB;
                    Callback = function(v)
                        FovColorB = v;
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'fov anim speed';
                    Flag = 'fovspeed';
                    Min = 0;
                    Max = 5;
                    Default = 1;
                    Decimals = 0.1;
                    Callback = function(v)
                        FovSpeed = v;
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'origin manip';
                    Flag = 'manip';
                    Default = false;
                    Callback = function(v)
                        ManipEnabled = v
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'manip dist';
                    Flag = 'manipdist';
                    Min = 0;
                    Max = 5;
                    Default = 3;
                    Decimals = 1;
                    Callback = function(v)
                        ManipDist = v
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'ragebot';
                    Flag = 'ragebot';
                    Default = false;
                    Callback = function(v)
                        RagebotEnabled = v
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'ragebot distance';
                    Flag = 'ragebotdist';
                    Min = 50;
                    Max = 2000;
                    Default = 500;
                    Decimals = 1;
                    Callback = function(v)
                        RagebotDistance = v
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'ragebot scan rate';
                    Flag = 'ragebotscanrate';
                    Min = 0.01;
                    Max = 0.5;
                    Default = 0.05;
                    Decimals = 0.01;
                    Callback = function(v)
                        RagebotScanRate = v
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'ragebot visible only';
                    Flag = 'ragebotvisonly';
                    Default = false;
                    Callback = function(v)
                        RagebotVisibleOnly = v
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'ragebot auto fire';
                    Flag = 'ragebotautofire';
                    Default = false;
                    Callback = function(v)
                        RagebotAutoFire = v
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'ragebot fire delay';
                    Flag = 'ragebotfiredelay';
                    Min = 0;
                    Max = 1;
                    Default = 0.05;
                    Decimals = 0.01;
                    Callback = function(v)
                        RagebotFireDelay = v
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'backtrack';
                    Flag = 'backtrack';
                    Default = false;
                    Callback = function(v)
                        BacktrackEnabled = v

                        if v then
                            InstallBacktrack()
                        end
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'backtrack tick';
                    Flag = 'backtracktick';
                    Min = 0;
                    Max = 0.25;
                    Default = 0.2;
                    Decimals = 0.01;
                    Callback = function(v)
                        BacktrackTick = v
                        plrVisuals.settings.backtrack.tick = v
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'prediction';
                    Flag = 'prediction';
                    Default = false;
                    Callback = function(v)
                        PredictionEnabled = v
                    end
                })

                Sections.aimbot:Slider({
                    Name = 'prediction time';
                    Flag = 'predictiontime';
                    Min = 0;
                    Max = 0.5;
                    Default = 0.05;
                    Decimals = 0.005;
                    Callback = function(v)
                        plrVisuals.settings.prediction.time = v
                    end
                })

                Sections.aimbot:Toggle({
                    Name = 'prediction ping lead';
                    Flag = 'predictionauto';
                    Default = false;
                    Callback = function(v)
                        plrVisuals.settings.prediction.useReceiveAge = v
                    end
                })
            end 



            do -- gunmods
                Sections.gunmods:Toggle({
                    Name = 'no spread';
                    Flag = 'nospread';
                    Default = false;
                    Callback = function(v)
                        NoSpreadEnabled = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'no recoil';
                    Flag = 'norecoil';
                    Default = false;
                    Callback = function(v)
                        NoRecoilEnabled = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'no gun bob';
                    Flag = 'nobob';
                    Default = false;
                    Callback = function(v)
                        NoBobEnabled = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'no gun raise';
                    Flag = 'nogunr';
                    Default = false;
                    Callback = function(v)
                        GameConfig.raiseGunAtWall = not v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'instant aim';
                    Flag = 'instantaim';
                    Default = false;
                    Callback = function(v)
                        InstantAim = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'force full auto';
                    Flag = 'ffa';
                    Default = false;
                    Callback = function(v)
                        ForceFullAuto = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'fire rate modifier';
                    Flag = 'frm';
                    Default = false;
                    Callback = function(v)
                        FireRateEnabled = v
                    end 
                })

                --

                Sections.gunmods:Slider({
                    Name = 'fire rate multiplier';
                    Flag = 'frmm';
                    Default = 1;
                    Min = 1;
                    Max = 5;
                    Decimals = 1;
                    Callback = function(v)
                        FireRateMultiplier = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'no bullet drop';
                    Flag = 'nobdp';
                    Default = false;
                    Callback = function(v)
                        if v then 
                            GameConfig.bulletAcceleration = Vector3.zero 
                        else 
                            GameConfig.bulletAcceleration = Vector3.new(0, GameConfig.bulletAcceleration.Y, 0)
                        end;
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'instant bullet';
                    Flag = 'insab';
                    Default = false;
                    Callback = function(v)
                        InstantBullet = v
                    end 
                })

                Sections.gunmods:Toggle({
                    Name = 'instant reload';
                    Flag = 'instar';
                    Default = false;
                    Callback = function(v)
                        InstantReload = v
                    end 
                })
            end 
        --#endregion

    end 
    
    
    
    LPH_NO_VIRTUALIZE(function() -- esp
        do -- player esp

                for _, Plr in Players:GetPlayers() do
                    EspLib:Remove(Plr)
                end
                for _, Conn in EspLib.Connections do
                    Conn:Disconnect()
                end
                table.clear(EspLib.Connections)
                local function AddEntity(Model)
                    if Model.Name == LocalPlayer.Name then
                        return
                    end
                    local Esp = EspLib:AddModel(Model)
                    if Esp then
                        Esp.Player = Players:FindFirstChild(Model.Name) 
                        Esp.Labels.Name.Text = Model.Name
                    end
                end
                for _, Model in Entities:GetChildren() do
                    AddEntity(Model)
                end
                table.insert(EspLib.Connections, Entities.ChildAdded:Connect(AddEntity))
                table.insert(EspLib.Connections, Entities.ChildRemoved:Connect(function(Model)
                    EspLib:Remove(Model)
                end))

                Sections.Esp:Toggle({
                    Name = 'player esp';
                    Flag = 'espenabled';
                    Default = true;
                    Callback = function(v)
                        EspLib['Table']['Enabled'] = v
                        EspLib:Refresh()
                    end
                })

                --Sections.Esp:Toggle({
                --    Name = 'team check';
                --    Flag = 'tc';
                --    Default = false;
                --    Callback = function(v)
                --        EspLib['Table']['TeamCheck'] = v;
                --        EspLib:Refresh()
                --    end
                --})

                Sections.Esp:Toggle({
                    Name = 'box enabled';
                    Flag = 'boxenable';
                    Default = true;
                    Callback = function(v)
                        EspLib['Table']['Boxes']['Enabled'] = v
                        EspLib:Refresh()
                    end
                })

                Sections.Esp:Toggle({
                    Name = 'text stroke';
                    Flag = 'textstroke';
                    Default = false;
                    Callback = function(v)
                        EspLib['Table']['TextStroke'] = v
                        EspLib:Refresh()
                    end
                })

                for i, v in EspLib['Table']['Boxes'] do
                    if type(v) ~= 'table' then
                        continue
                    end
                    if rawget(v, 'Enabled') then
                        Sections.Esp:Toggle({
                            Name = i;
                            Flag = 'boxtoggle'..i;
                            Default = v['Enabled'];
                            Callback = function(dih)
                                v['Enabled'] = dih
                                EspLib:Refresh()
                            end
                        })
                    end

                    if v['Top'] then
                        Sections.Esp:Label({Name = i})

                        Sections.Esp:Label({Name = 'top'}):Colorpicker({
                            Name = 'top color';
                            Flag = 'boxtopcolor'..i;
                            Default = v['Top'];
                            Callback = function(dih)
                                v['Top'] = dih
                                EspLib:Refresh()
                            end;
                        })
                    end

                    if v['Bot'] then
                        Sections.Esp:Label({Name = i})

                        Sections.Esp:Label({Name = 'bottom'}):Colorpicker({
                            Name = 'bottom color';
                            Flag = 'boxbotcolor'..i;
                            Default = v['Bot'];
                            Callback = function(dih)
                                v['Bot'] = dih
                                EspLib:Refresh()
                            end;
                        })
                    end
                end

                for i, v in EspLib['Table']['Bars'] do
                    if type(v) ~= 'table' then
                        continue
                    end
                    if rawget(v, 'Enabled') then
                        Sections.Esp:Toggle({
                            Name = i;
                            Flag = 'bartoggle'..i;
                            Default = v['Enabled'];
                            Callback = function(dih)
                                v['Enabled'] = dih
                                EspLib:Refresh()
                            end
                        })
                    end

                    if v['Top'] then
                        Sections.Esp:Label({Name = i})

                        Sections.Esp:Label({Name = 'top'}):Colorpicker({
                            Name = 'top color';
                            Flag = 'bartopcolor'..i;
                            Default = v['Top'];
                            Callback = function(dih)
                                v['Top'] = dih
                                EspLib:Refresh()
                            end;
                        })
                    end

                    if v['Bot'] then
                        Sections.Esp:Label({Name = i})

                        Sections.Esp:Label({Name = 'bottom'}):Colorpicker({
                            Name = 'bottom color';
                            Flag = 'barbotcolor'..i;
                            Default = v['Bot'];
                            Callback = function(dih)
                                v['Bot'] = dih
                                EspLib:Refresh()
                            end;
                        })
                    end

                    if v['Mid'] then
                        Sections.Esp:Label({Name = i})

                        Sections.Esp:Label({Name = 'mid'}):Colorpicker({
                            Name = 'mid color';
                            Flag = 'barmidcolor'..i;
                            Default = v['Mid'];
                            Callback = function(dih)
                                v['Mid'] = dih
                                EspLib:Refresh()
                            end;
                        })
                    end
                end

                for i, v in EspLib['Table']['Texts'] do
                    if type(v) ~= 'table' then
                        continue
                    end
                    if rawget(v, 'Enabled') then
                        Sections.Esp:Toggle({
                            Name = i;
                            Flag = 'texttoggle'..i;
                            Default = v['Enabled'];
                            Callback = function(dih)
                                v['Enabled'] = dih
                                EspLib:Refresh()
                            end
                        })
                    end

                    if v['Color'] then
                        Sections.Esp:Label({Name = i})

                        Sections.Esp:Label({Name = 'color'}):Colorpicker({
                            Name = 'color';
                            Flag = 'textcolor'..i;
                            Default = v['Color'];
                            Callback = function(dih)
                                v['Color'] = dih
                                EspLib:Refresh()
                            end;
                        })
                    end
                end

                Sections.Esp:Slider({
                    Name = 'max distance';
                    Flag = 'espmaxdistance';
                    Min = 200;
                    Max = 5000;
                    Default = 500;
                    Decimals = 1;
                    Callback = function(v)
                        EspLib['Table']['Distance'] = v
                    end
                })
        end



        do -- world esp

            EspLib.Table.Objects.Drops = {
                Enabled = false,
                Color = Color3.fromRGB(255, 255, 255),
                Distance = 150,
                Contents = false,
            }

            EspLib.Table.Objects.Zombies = {
                Enabled = false,
                Color = Color3.fromRGB(255, 255, 255),
                Distance = 1000,
                Contents = false,
            }

            for _, Data in EspLib.Table.Objects do
                Data.Color = Color3.fromRGB(255, 255, 255)
                Data.ShowDistance = true
                Data.DistanceColor = Color3.fromRGB(255, 255, 255)
            end

            local StyleDistance = LPH_NO_VIRTUALIZE(function()
                for _, Entry in EspLib.Objects do
                    local Data = EspLib.Table.Objects[Entry.Category]
                    Entry.Labels.Distance.Visible = Data.ShowDistance ~= false
                    Entry.Labels.Distance.TextColor3 = Data.DistanceColor or Color3.fromRGB(255, 255, 255)
                end
            end)

            local RefreshEsp = function()
                EspLib:Refresh()
                StyleDistance()
            end

            RunService.Heartbeat:Connect(StyleDistance)

            local Bodies = workspace:WaitForChild("PlayerCorpses")
            local Drops = workspace.WeaponSystem_Workspace.Drops
            local Ground = workspace:FindFirstChild("grounditems")

            local GetGunName = function(v)
                return v:GetAttribute("WeaponId") or v:GetAttribute("SourceModelName") or v.Name
            end

            local Track = function(Container, Category, GetName)
                if not Container then
                    return
                end

                for _, v in Container:GetChildren() do
                    EspLib:AddObject(v, Category, GetName(v))
                end

                Container.ChildAdded:Connect(function(v)
                    EspLib:AddObject(v, Category, GetName(v))
                end)

                Container.ChildRemoved:Connect(function(v)
                    EspLib:RemoveObject(v)
                end)
            end

            Track(workspace.Vehicles, "Vehicles", function(v)
                return v:GetAttribute("Vehicle_Name") or v.Name
            end)

            Track(Bodies, "Corpses", function(v)
                return v.Name
            end)

            Track(Drops, "Drops", GetGunName)
            Track(Ground, "Items", GetGunName)

            local AddZombie = function(v)
                if v:FindFirstChildOfClass("Humanoid") then
                    EspLib:AddObject(v, "Zombies", v:GetAttribute("ZombieType") or v.Name)
                end
            end

            for _, v in workspace.Zombies:GetChildren() do
                AddZombie(v)
            end

            workspace.Zombies.ChildAdded:Connect(function(v)
                task.defer(AddZombie, v)
            end)

            workspace.Zombies.ChildRemoved:Connect(function(v)
                EspLib:RemoveObject(v)
            end)

            --miscesp
            local EspCategory = function(Name, Flag, Category)
                local Data = EspLib.Table.Objects[Category]

                local Toggle = Sections.miscesp:Toggle({
                    Name = Name;
                    Flag = Flag;
                    Default = Data.Enabled;
                    Callback = function(v)
                        Data.Enabled = v
                    end
                })

                Toggle:Colorpicker({
                    Flag = Flag..'color';
                    Default = Color3.fromRGB(255, 255, 255);
                    Callback = function(c)
                        Data.Color = c
                        RefreshEsp()
                    end
                })

                local Settings = Toggle:Settings()

                Settings:Slider({
                    Name = 'distance';
                    Flag = Flag..'dist';
                    Min = 0;
                    Max = 5000;
                    Default = Data.Distance;
                    Decimals = 1;
                    Callback = function(v)
                        Data.Distance = v
                    end
                })

                local DistToggle = Settings:Toggle({
                    Name = 'distance text';
                    Flag = Flag..'disttext';
                    Default = Data.ShowDistance;
                    Callback = function(v)
                        Data.ShowDistance = v
                    end
                })

                DistToggle:Colorpicker({
                    Flag = Flag..'disttextcolor';
                    Default = Color3.fromRGB(255, 255, 255);
                    Callback = function(c)
                        Data.DistanceColor = c
                    end
                })

                return Toggle
            end

            EspCategory('vehicles', 'espvehicles', 'Vehicles')
            EspCategory('bodies', 'espbodies', 'Corpses')
            EspCategory('drops', 'espdrops', 'Drops')
            EspCategory('ground items', 'espground', 'Items')
            EspCategory('zombies', 'espzombies', 'Zombies')
        end
    end)()



    LPH_NO_VIRTUALIZE(function() -- chams

            local ChamsClock = 0

            RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
                local Now = os.clock()

                if Now - ChamsClock < 0.05 then
                    return
                end

                ChamsClock = Now

                plrVisuals.update()
            end))

            local GlowFactor = 1
            local ChamsColor = Color3.new(1, 1, 1)
            if setfflag then
                --setfflag("AdornShadingAPI", "true")
            end
            local UpdateChamsColor = function()
                if setfflag then
                    plrVisuals.settings.bha.Color3 = Color3.new(ChamsColor.R * GlowFactor, ChamsColor.G * GlowFactor, ChamsColor.B * GlowFactor)
                else
                    plrVisuals.settings.bha.Color3 = ChamsColor
                end

                plrVisuals.update("bha")
            end

            Sections.chammys:Toggle({
                Name = 'bha chams';
                Flag = 'bhachams';
                Default = false;
                Callback = function(v)
                    plrVisuals.settings.bha.enabled = v
                    plrVisuals.update("bha")
                end
            }):Colorpicker({
                Name = 'bha color';
                Flag = 'bhachamscolor';
                Default = Color3.new(1, 1, 1);
                Callback = function(v)
                    ChamsColor = v
                    UpdateChamsColor()
                end;
            })

            Sections.chammys:Slider({
                Name = 'bha transparency';
                Flag = 'bhachamstrans';
                Min = 0;
                Max = 1;
                Default = 0;
                Decimals = 0.01;
                Callback = function(v)
                    plrVisuals.settings.bha.Transparency = v
                end
            })

            Sections.chammys:Toggle({
                Name = 'bha always on top';
                Flag = 'bhachamsaot';
                Default = true;
                Callback = function(v)
                    plrVisuals.settings.bha.AlwaysOnTop = v
                end
            })

            if setfflag then
                Sections.chammys:Slider({
                    Name = 'glow factor';
                    Flag = 'bhachamsglow';
                    Min = 1;
                    Max = 10;
                    Default = 1;
                    Decimals = 0.1;
                    Callback = function(v)
                        GlowFactor = v
                        UpdateChamsColor()
                    end;
                })
            end

            if plrVisuals.shadingSupported then
                Sections.chammys:Dropdown({
                    Name = 'bha shading';
                    Flag = 'bhachamsshading';
                    Items = {"Default", "Shaded", "XRay", "XRayShaded", "AlwaysOnTop"};
                    Default = "XRayShaded";
                    Callback = function(v)
                        plrVisuals.settings.bha.Shading = Enum.AdornShading[v]
                    end;
                })
            end

            Sections.chammys:Slider({
                Name = 'bha distance';
                Flag = 'bhachamsdist';
                Min = 50;
                Max = 5000;
                Default = 500;
                Decimals = 1;
                Callback = function(v)
                    plrVisuals.settings.bha.distance = v
                end
            })

            Sections.chammys:Label({Name = 'backtrack'})

            Sections.chammys:Toggle({
                Name = 'backtrack chams';
                Flag = 'btchams';
                Default = false;
                Callback = function(v)
                    plrVisuals.settings.backtrack.enabled = v
                    plrVisuals.update("backtrack")
                end
            }):Colorpicker({
                Name = 'backtrack color';
                Flag = 'btchamscolor';
                Default = Color3.fromRGB(255, 126, 192);
                Callback = function(v)
                    plrVisuals.settings.backtrack.Color3 = v
                end;
            })

            Sections.chammys:Slider({
                Name = 'backtrack transparency';
                Flag = 'btchamstrans';
                Min = 0;
                Max = 1;
                Default = 0.35;
                Decimals = 0.01;
                Callback = function(v)
                    plrVisuals.settings.backtrack.Transparency = v
                end
            })

            Sections.chammys:Slider({
                Name = 'backtrack distance';
                Flag = 'btchamsdist';
                Min = 50;
                Max = 5000;
                Default = 500;
                Decimals = 1;
                Callback = function(v)
                    plrVisuals.settings.backtrack.distance = v
                end
            })

            Sections.chammys:Label({Name = 'prediction'})

            Sections.chammys:Toggle({
                Name = 'prediction chams';
                Flag = 'pdchams';
                Default = false;
                Callback = function(v)
                    plrVisuals.settings.prediction.enabled = v
                    plrVisuals.update("prediction")
                end
            }):Colorpicker({
                Name = 'prediction color';
                Flag = 'pdchamscolor';
                Default = Color3.fromRGB(126, 255, 162);
                Callback = function(v)
                    plrVisuals.settings.prediction.Color3 = v
                end;
            })

            Sections.chammys:Slider({
                Name = 'prediction transparency';
                Flag = 'pdchamstrans';
                Min = 0;
                Max = 1;
                Default = 0.35;
                Decimals = 0.01;
                Callback = function(v)
                    plrVisuals.settings.prediction.Transparency = v
                end
            })

            Sections.chammys:Slider({
                Name = 'prediction distance';
                Flag = 'pdchamsdist';
                Min = 50;
                Max = 5000;
                Default = 500;
                Decimals = 1;
                Callback = function(v)
                    plrVisuals.settings.prediction.distance = v
                end
            })

            Sections.chammys:Label({Name = 'highlight'})

            Sections.chammys:Toggle({
                Name = 'highlight chams';
                Flag = 'hlchams';
                Default = false;
                Callback = function(v)
                    plrVisuals.settings.hl.enabled = v
                    plrVisuals.update("hl")
                end
            })

            Sections.chammys:Label({Name = 'fill color'}):Colorpicker({
                Name = 'fill color';
                Flag = 'hlchamsfill';
                Default = Color3.fromRGB(126, 192, 255);
                Callback = function(v)
                    plrVisuals.settings.hl.FillColor = v
                end;
            })

            Sections.chammys:Slider({
                Name = 'fill transparency';
                Flag = 'hlchamsfilltrans';
                Min = 0;
                Max = 1;
                Default = 0.65;
                Decimals = 0.01;
                Callback = function(v)
                    plrVisuals.settings.hl.FillTransparency = v
                end
            })

            Sections.chammys:Label({Name = 'outline color'}):Colorpicker({
                Name = 'outline color';
                Flag = 'hlchamsoutline';
                Default = Color3.new(1, 1, 1);
                Callback = function(v)
                    plrVisuals.settings.hl.OutlineColor = v
                end;
            })

            Sections.chammys:Slider({
                Name = 'outline transparency';
                Flag = 'hlchamsoutlinetrans';
                Min = 0;
                Max = 1;
                Default = 0;
                Decimals = 0.01;
                Callback = function(v)
                    plrVisuals.settings.hl.OutlineTransparency = v
                end
            })

            Sections.chammys:Slider({
                Name = 'highlight distance';
                Flag = 'hlchamsdist';
                Min = 50;
                Max = 5000;
                Default = 500;
                Decimals = 1;
                Callback = function(v)
                    plrVisuals.settings.hl.distance = v
                end
            })

    end)()



    LPH_NO_VIRTUALIZE(function() -- visuals
        
            local FullbrightEnabled = false;
            local NoFogEnabled = false;
            local TsAmbient = Color3.fromRGB(255, 255, 255)
            local TsOutdoorAmbient = Color3.fromRGB(255, 255, 255)
            local Fov = 200
            local FovChanger = false;
            local TpDistance = 15
            local ThirdPerson = false
            
            --[[local ArmChamsEnabled = false
            local ArmColor = Color3.fromRGB(255, 255, 255)
            local ArmMaterial = Enum.Material.Neon
            local ArmHighlightEnabled = true
            local ArmFillColor = Color3.fromRGB(0, 0, 0)
            local ArmFillTransparency = 0
            local ArmOutlineColor = Color3.fromRGB(255, 255, 255)

            local GunChamsEnabled = false
            local GunColor = Color3.fromRGB(255, 255, 255)
            local GunMaterial = Enum.Material.Neon
            local GunHighlightEnabled = true
            local GunFillColor = Color3.fromRGB(0, 0, 0)
            local GunFillTransparency = 0
            local GunOutlineColor = Color3.fromRGB(255, 255, 255)
            local GunOutlineTransparency = 0;

            local ChamOriginal = {}
            local ArmHighlight = nil
            local GunHighlight = nil
            local CurrentWeapon = nil

            local ArmNames = {
                ["Left Arm"] = true,
                ["Right Arm"] = true,
            }

            local Materials = {
                "Neon", "ForceField", "Glass", "Plastic", "SmoothPlastic",
                "Metal", "DiamondPlate", "Foil", "Granite", "Marble",
                "Concrete", "Brick", "Wood", "Slate",
            }



            local ApplyPart = function(Part, Color, Material)
                if not ChamOriginal[Part] then
                    ChamOriginal[Part] = {
                        Color = Part.Color,
                        Material = Part.Material,
                        Reflectance = Part.Reflectance,
                        TextureID = Part:IsA("MeshPart") and Part.TextureID or nil,
                    }
                end

                if Part.Color ~= Color then
                    Part.Color = Color
                end

                if Part.Material ~= Material then
                    Part.Material = Material
                end

                if Part.Reflectance ~= 0 then
                    Part.Reflectance = 0
                end

                if Part:IsA("MeshPart") and Part.TextureID ~= "" then
                    Part.TextureID = ""
                end
            end

            local RestorePart = function(Part)
                local Saved = ChamOriginal[Part]

                if not Saved then
                    return
                end

                ChamOriginal[Part] = nil

                if Part.Parent then
                    Part.Color = Saved.Color
                    Part.Material = Saved.Material
                    Part.Reflectance = Saved.Reflectance

                    if Saved.TextureID then
                        Part.TextureID = Saved.TextureID
                    end
                end
            end

            local Hidden = {}

            local HideTextures = function(Model, Key)
                if Hidden[Key] then
                    return
                end

                local List = {}

                for _, Obj in Model:GetDescendants() do
                    if Obj:IsA("SurfaceAppearance") or Obj:IsA("Texture") or Obj:IsA("Decal")
                        or Obj:IsA("Shirt") or Obj:IsA("Pants") or Obj:IsA("BodyColors") then
                        table.insert(List, {Obj = Obj, Parent = Obj.Parent})
                        Obj.Parent = nil
                    end
                end

                Hidden[Key] = List
            end

            local ShowTextures = function(Key)
                local List = Hidden[Key]

                if not List then
                    return
                end

                Hidden[Key] = nil

                for _, Entry in List do
                    if Entry.Parent and Entry.Parent.Parent then
                        Entry.Obj.Parent = Entry.Parent
                    end
                end
            end

            local MakeHighlight = function(Adornee)
                local Highlight = Instance.new("Highlight")

                Highlight.Adornee = Adornee
                Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                Highlight.Parent = Adornee
                Highlight.OutlineTransparency = 0

                return Highlight
            end

            local ArmParts = nil
            local GunParts = nil
            local LastChar = nil
            local ArmsOn = false
            local GunOn = false

            RunService.RenderStepped:Connect(function()
                if not ArmChamsEnabled and not GunChamsEnabled and not ArmsOn and not GunOn then
                    return
                end

                local Char = LocalPlayer.Character

                if Char ~= LastChar then
                    LastChar = Char
                    ArmParts = nil
                    GunParts = nil
                    CurrentWeapon = nil
                end

                if not Char then
                    return
                end

                if ArmChamsEnabled then
                    if not ArmParts then
                        ArmParts = {}

                        for _, Part in Char:GetChildren() do
                            if Part:IsA("BasePart") and ArmNames[Part.Name] then
                                table.insert(ArmParts, Part)
                            end
                        end
                    end

                    HideTextures(Char, "Arms")

                    for _, Part in ArmParts do
                        if Part.Parent then
                            ApplyPart(Part, ArmColor, ArmMaterial)
                        end
                    end

                    ArmsOn = true
                elseif ArmsOn then
                    ShowTextures("Arms")

                    if ArmParts then
                        for _, Part in ArmParts do
                            RestorePart(Part)
                        end
                    end

                    ArmParts = nil
                    ArmsOn = false
                end

                if ArmChamsEnabled and ArmHighlightEnabled then
                    if not ArmHighlight or ArmHighlight.Adornee ~= Char then
                        if ArmHighlight then
                            ArmHighlight:Destroy()
                        end

                        ArmHighlight = MakeHighlight(Char)
                    end

                    ArmHighlight.FillColor = ArmFillColor
                    ArmHighlight.FillTransparency = ArmFillTransparency
                    ArmHighlight.OutlineColor = ArmOutlineColor
                elseif ArmHighlight then
                    ArmHighlight:Destroy()
                    ArmHighlight = nil
                end

                local Weapon = WeaponRegistry.FindActiveWeapon(Char)

                if Weapon ~= CurrentWeapon then
                    if CurrentWeapon then
                        ShowTextures("Gun")

                        if GunParts then
                            for _, Part in GunParts do
                                RestorePart(Part)
                            end
                        end
                    end

                    if GunHighlight then
                        GunHighlight:Destroy()
                        GunHighlight = nil
                    end

                    CurrentWeapon = Weapon
                    GunParts = nil
                    GunOn = false
                end

                if not Weapon then
                    return
                end

                if GunChamsEnabled then
                    if not GunParts then
                        GunParts = {}

                        for _, Part in Weapon:GetDescendants() do
                            if Part:IsA("BasePart") then
                                table.insert(GunParts, Part)
                            end
                        end
                    end

                    HideTextures(Weapon, "Gun")

                    for _, Part in GunParts do
                        if Part.Parent then
                            ApplyPart(Part, GunColor, GunMaterial)
                        end
                    end

                    GunOn = true
                elseif GunOn then
                    ShowTextures("Gun")

                    if GunParts then
                        for _, Part in GunParts do
                            RestorePart(Part)
                        end
                    end

                    GunParts = nil
                    GunOn = false
                end

                if GunChamsEnabled and GunHighlightEnabled then
                    if not GunHighlight or GunHighlight.Adornee ~= Weapon then
                        if GunHighlight then
                            GunHighlight:Destroy()
                        end

                        GunHighlight = MakeHighlight(Weapon)
                    end

                    GunHighlight.FillColor = GunFillColor
                    GunHighlight.FillTransparency = GunFillTransparency
                    GunHighlight.OutlineTransparency = GunOutlineTransparency;
                    GunHighlight.OutlineColor = GunOutlineColor
                elseif GunHighlight then
                    GunHighlight:Destroy()
                    GunHighlight = nil
                end
            end)

            LocalPlayer.CharacterAdded:Connect(function()
                table.clear(ChamOriginal)
                table.clear(Hidden)

                ArmHighlight = nil
                GunHighlight = nil
                CurrentWeapon = nil
                ArmParts = nil
                GunParts = nil
                ArmsOn = false
                GunOn = false
                TpParts = nil
            end)]]

            local oldmin = LocalPlayer.CameraMinZoomDistance
            local oldmax = LocalPlayer.CameraMaxZoomDistance



            --#region Skyboxes
                --repeat task.wait() until Lighting:FindFirstChildWhichIsA("Sky")

                local Sky = Lighting:FindFirstChildWhichIsA("Sky")


                local von = game:HttpGet('https://gist.githubusercontent.com/skekkstunsua-lgtm/131b1921a45d4cce654140b916ec0ccd/raw/15241ee33e8b0db830697c0a6d14b725acd8a035/gistfile1.txt')

                local decrypted = base64decode(von)

                writefile("von.png", decrypted)

                local vonasset = getcustomasset("von.png")

                local Skyboxes = {
                    ["Default"] = {
                        Sky.SkyboxBk,
                        Sky.SkyboxDn,
                        Sky.SkyboxFt,
                        Sky.SkyboxLf,
                        Sky.SkyboxRt,
                        Sky.SkyboxUp,
                    },
                    ["king von"] = {vonasset, vonasset, vonasset, vonasset, vonasset, vonasset},
                    ["Eyes"] = { "6823346883", "6823346883", "6823346883", "6823346883", "6823346883", "6823346883" },
                    ["Spongebob"] = { "277094910", "277094864", "277094957", "277095042", "277094996", "277095139" },

                    -- Omen
                    ["Blue Sky"] = { "591058823", "591059876", "591058104", "591057861", "591057625", "591059642" },
                    ["Vaporwave"] = { "1417494030", "1417494146", "1417494253", "1417494402", "1417494499", "1417494643" },
                    ["Redshift"] = { "401664839", "401664862", "401664960", "401664881", "401664901", "401664936" },
                    ["Blaze"] = { "150939022", "150939038", "150939047", "150939056", "150939063", "150939082" },
                    ["Among Us"] = { "5752463190", "5752463190", "5752463190", "5752463190", "5752463190", "5752463190" },
                    ["Dark Night"] = { "6285719338", "6285721078", "6285722964", "6285724682", "6285726335", "6285730635" },
                    ["Bright Pink"] = { "271042516", "271077243", "271042556", "271042310", "271042467", "271077958" },
                    ["Purple Sky"] = { "570557514", "570557775", "570557559", "570557620", "570557672", "570557727" },
                    ["Galaxy"] = { "15125283003", "15125281008", "15125277539", "15125279325", "15125274388", "15125275800" },
                }

                local SkyOptions = {"Default"}

                for Option in Skyboxes do
                    if Option ~= "Default" then
                        table.insert(SkyOptions, Option)
                    end
                end
            --#endregion



            --#region calm luh logic brader

                RunService.RenderStepped:Connect(function()
                    --[[if FullbrightEnabled then
                        Lighting.Brightness = 3
                        --Lighting.ClockTime = 18.5
                        Lighting.ExposureCompensation = 0.5

                        if Lighting.Ambient ~= TsAmbient then
                            Lighting.Ambient = TsAmbient
                        end

                        if Lighting.OutdoorAmbient ~= TsOutdoorAmbient then
                            Lighting.OutdoorAmbient = TsOutdoorAmbient
                        end
                    end
                    if NoFogEnabled then
                        local atmo = Lighting:FindFirstChildWhichIsA('Atmosphere')
                        if atmo and atmo.Density ~= 0 then
                            atmo.Density = 0
                        end
                    end]]
                    if FovChanger and Camera.FieldOfView ~= Fov then
                        Camera.FieldOfView = Fov
                    end
                end)

                local TpParts = nil
                local TpLastChar = nil

                --[[RunService:BindToRenderStep("tpcam", Enum.RenderPriority.Last.Value + 1, function()
                    if not ThirdPerson then
                        return
                    end

                    Camera.CFrame = Camera.CFrame * CFrame.new(0, 0, TpDistance)

                    local Char = LocalPlayer.Character

                    if not Char then
                        return
                    end

                    if Char ~= TpLastChar then
                        TpLastChar = Char
                        TpParts = nil
                    end

                    if not TpParts then
                        TpParts = {}

                        for _, Part in Char:GetDescendants() do
                            if Part:IsA("BasePart") or Part:IsA("Decal") then
                                table.insert(TpParts, Part)
                            end
                        end
                    end

                    for _, Part in TpParts do
                        if Part.LocalTransparencyModifier ~= 0 then
                            Part.LocalTransparencyModifier = 0
                        end
                    end
                end)]]

                Camera:GetPropertyChangedSignal("FieldOfView"):Connect(function()
                    if FovChanger and Camera.FieldOfView ~= Fov then
                        Camera.FieldOfView = Fov
                    end
                end)


            --#endregion



            --#region toggles
                --[[local GlowFactor = 1
                local ChamsColor = Color3.new(1, 1, 1)
                local ChamsParts = {
                    "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg",
                    "UpperTorso", "LowerTorso",
                    "LeftUpperArm", "LeftLowerArm", "LeftHand",
                    "RightUpperArm", "RightLowerArm", "RightHand",
                    "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
                    "RightUpperLeg", "RightLowerLeg", "RightFoot",
                }

                local UpdateChamsColor = function()
                    if setfflag then
                        EspLib.Table.bha.Color = Color3.new(
                            math.min(ChamsColor.R * GlowFactor, 1),
                            math.min(ChamsColor.G * GlowFactor, 1),
                            math.min(ChamsColor.B * GlowFactor, 1)
                        )
                    else
                        EspLib.Table.bha.Color = ChamsColor
                    end
                end

                local ApplyChams = function(Char)
                    if EspLib.Table.bha.Enabled then
                        EspLib.Chams:DoBHAChams(Char, ChamsParts)
                    end
                end



                for _, Plr in Players:GetPlayers() do
                    if Plr ~= LocalPlayer then
                        table.insert(EspLib.Connections, Plr.CharacterAdded:Connect(ApplyChams))
                    end
                end

                table.insert(EspLib.Connections, Players.PlayerAdded:Connect(function(Plr)
                    table.insert(EspLib.Connections, Plr.CharacterAdded:Connect(ApplyChams))
                end))

                --table.insert(EspLib.Connections, Players.PlayerRemoving:Connect(function(Plr)
                --    if EspLib.Chams.Players[Plr.Name] then
                --        EspLib.Chams.Players[Plr.Name] = nil
                --    end
                --end))

                table.insert(EspLib.Connections, RunService.RenderStepped:Connect(function()
                    EspLib.Chams:Update()
                end))


                Sections.chammys:Toggle({
                    Name = "enable chams";
                    Flag = "bha_c_toggle";
                    Default = false;
                    Callback = function(v)
                        EspLib.Table.bha.Enabled = v

                        --if v then
                        --    RefreshChams()
                        --end
                    end
                }):Colorpicker({
                    Name = 'bha color';
                    Flag = 'bha_c_color';
                    Default = Color3.new(1, 1, 1);
                    Callback = function(v)
                        ChamsColor = v
                        UpdateChamsColor()
                    end;
                })

                Sections.chammys:Slider({
                    Name = "transparency";
                    Flag = "bha_c_tans";
                    Default = 0;
                    Min = 0;
                    Max = 1;
                    Decimals = 0.01;
                    Callback = function(v)
                        EspLib.Table.bha.Transparency = v
                    end;
                })

                Sections.chammys:Toggle({
                    Name = "always on top";
                    Flag = "bha_c_aot";
                    Default = true;
                    Callback = function(v)
                        EspLib.Table.bha.AlwaysOnTop = v
                    end;
                })

                if setfflag then
                    Sections.chammys:Slider({
                        Name = "glow factor";
                        Flag = "bha_c_glowfactor";
                        Default = 1;
                        Min = 1;
                        Max = 10;
                        Decimals = 0.1;
                        Callback = function(v)
                            GlowFactor = v
                            UpdateChamsColor()
                        end;
                    })
                end

                Sections.chammys:Dropdown({
                    Name = "shading";
                    Flag = "bha_c_shading";
                    Items = {"Default", "Shaded", "XRay", "XRayShaded", "AlwaysOnTop"};
                    Default = "XRayShaded";
                    Callback = function(v)
                        EspLib.Table.bha.Shading = Enum.AdornShading[v]
                    end;
                })

                Sections.chammys:Slider({
                    Name = "chams distance";
                    Flag = "bha_c_dist";
                    Min = 50;
                    Max = 2000;
                    Default = 300;
                    Decimals = 1;
                    Callback = function(v)
                        EspLib.Table.bha.Distance = v
                    end;
                })]]

                --table.insert(EspLib.Connections, LocalPlayer:GetAttributeChangedSignal("Team"):Connect(RefreshChams))


                Sections.w_Misc:Toggle({
                    Name = 'fov changer';
                    Flag = 'fovchanger';
                    Default = false;
                    Callback = function(v)
                        FovChanger = v;
                    end
                })

                Sections.w_Misc:Slider({
                    Name = 'fov';
                    Flag = 'fov';
                    Max = 110;
                    Min = 60;
                    Default = 110;
                    Decimals = 1;
                    Callback = function(v)
                        Fov = v;
                    end
                })

                --[[Sections.w_Misc:Toggle({
                    Name = 'third person';
                    Flag = 'ThirdPerson';
                    Default = false;
                    Callback = function(v)
                        ThirdPerson = v;
                    end
                })

                Sections.w_Misc:Slider({
                    Name = 'camera distance';
                    Flag = 'tpdistance';
                    Default = 15;
                    Min = 1;
                    Max = 15;
                    Decimals = 1;
                    Callback = function(v)
                        TpDistance = v;
                    end
                })]]

                Sections.w_Misc:Dropdown({
                    Name = 'skybox';
                    Items = SkyOptions;
                    Default = "Default";
                    Callback = function(v)
                        local chosen = Skyboxes[v]

                        local function toAsset(val)
                            if type(val) ~= "string" or val == "" then
                                return ""
                            end
                            if val:sub(1, 3) == "rbx" then
                                return val
                            end

                            return "rbxassetid://" .. val
                        end

                        Sky.SkyboxBk = toAsset(chosen[1])
                        Sky.SkyboxDn = toAsset(chosen[2])
                        Sky.SkyboxFt = toAsset(chosen[3])
                        Sky.SkyboxLf = toAsset(chosen[4])
                        Sky.SkyboxRt = toAsset(chosen[5])
                        Sky.SkyboxUp = toAsset(chosen[6])
                    end;
                })

                --[[Sections.visuals:Toggle({
                    Name = 'no fog';
                    Flag = 'nofog';
                    Default = false;
                    Callback = function(v)
                        NoFogEnabled = v;
                    end
                })

                ]]

                Sections.w_Misc:Toggle({
                    Name = 'bullet tracers';
                    Flag = 'tracers';
                    Default = false;
                    Callback = function(v)
                        TracerEnabled = v;
                    end
                })

                Sections.w_Misc:Dropdown({
                    Name = 'tracer style';
                    Items = {"Laser 1", "Laser 2", "DNA", "Energy"};
                    Default = "Laser 1";
                    Callback = function(v)
                        SelectedTracer = v;
                    end
                })



            --[[Sections.w_Misc:Label({Name = 'arm chams'})

                Sections.w_Misc:Toggle({
                    Name = 'arm chams';
                    Flag = 'armchams';
                    Default = false;
                    Callback = function(v)
                        ArmChamsEnabled = v;
                    end
                })

                Sections.w_Misc:Dropdown({
                    Name = 'arm material';
                    Flag = 'armmat';
                    Items = Materials;
                    Default = "Neon";
                    Callback = function(v)
                        ArmMaterial = Enum.Material[v];
                    end
                })

                Sections.w_Misc:Label({Name = 'arm color'}):Colorpicker({
                    Name = 'arm color';
                    Flag = 'armcolor';
                    Default = ArmColor;
                    Callback = function(v)
                        ArmColor = v;
                    end
                })

                Sections.w_Misc:Toggle({
                    Name = 'arm highlight';
                    Flag = 'armhl';
                    Default = true;
                    Callback = function(v)
                        ArmHighlightEnabled = v;
                    end
                })

                Sections.w_Misc:Label({Name = 'arm fill'}):Colorpicker({
                    Name = 'arm fill';
                    Flag = 'armfill';
                    Default = ArmFillColor;
                    Callback = function(v)
                        ArmFillColor = v;
                    end
                })

                Sections.w_Misc:Slider({
                    Name = 'arm fill transparency';
                    Flag = 'armfilltrans';
                    Min = 0;
                    Max = 1;
                    Default = 0;
                    Decimals = 1;
                    Callback = function(v)
                        ArmFillTransparency = v;
                    end
                })

                Sections.w_Misc:Label({Name = 'arm outline'}):Colorpicker({
                    Name = 'arm outline';
                    Flag = 'armoutline';
                    Default = ArmOutlineColor;
                    Callback = function(v)
                        ArmOutlineColor = v;
                    end
                })

                Sections.w_Misc:Label({Name = 'gun chams'})

                Sections.w_Misc:Toggle({
                    Name = 'gun chams';
                    Flag = 'gunchams';
                    Default = false;
                    Callback = function(v)
                        GunChamsEnabled = v;
                    end
                })

                Sections.w_Misc:Dropdown({
                    Name = 'gun material';
                    Flag = 'gunmat';
                    Items = Materials;
                    Default = "Neon";
                    Callback = function(v)
                        GunMaterial = Enum.Material[v];
                    end
                })

                Sections.w_Misc:Label({Name = 'gun color'}):Colorpicker({
                    Name = 'gun color';
                    Flag = 'guncolor';
                    Default = GunColor;
                    Callback = function(v)
                        GunColor = v;
                    end
                })

                Sections.w_Misc:Toggle({
                    Name = 'gun highlight';
                    Flag = 'gunhl';
                    Default = true;
                    Callback = function(v)
                        GunHighlightEnabled = v;
                    end
                })

                Sections.w_Misc:Label({Name = 'gun fill'}):Colorpicker({
                    Name = 'gun fill';
                    Flag = 'gunfill';
                    Default = GunFillColor;
                    Callback = function(v)
                        GunFillColor = v;
                    end
                })

                Sections.w_Misc:Slider({
                    Name = 'gun fill transparency';
                    Flag = 'gunfilltrans';
                    Min = 0;
                    Max = 1;
                    Default = 0;
                    Decimals = 0.01;
                    Callback = function(v)
                        GunFillTransparency = v;
                    end
                })

                Sections.w_Misc:Label({Name = 'gun outline'}):Colorpicker({
                    Name = 'gun outline';
                    Flag = 'gunoutline';
                    Default = GunOutlineColor;
                    Callback = function(v)
                        GunOutlineColor = v;
                    end
                })
                Sections.w_Misc:Slider({
                    Name = "gun outline transparency";
                    Flag = "gunouttrans";
                    Min = 0;
                    Max = 1;
                    Default = 0;
                    Decimals = 0.01;
                    Callback = function(v)
                        GunOutlineTransparency = v;
                    end
                })]]
            --#endregion toggles

        
    end)()



    LPH_NO_VIRTUALIZE(function() -- world visuals
        
            wrldVisuals.SetInstanceTable({
                Lighting = game:GetService("Lighting");
                Atmosphere = Lighting:FindFirstChildWhichIsA("Atmosphere");
                ColdCorrection = Lighting:FindFirstChild("Cold ColorCorrection");
                SunRays = Lighting:FindFirstChildWhichIsA("SunRaysEffect");
                SurvivalBlur = Lighting:FindFirstChild("SurvivalDepletionBlur");
            })

            Sections.w_Lighting:Toggle({
                Name = "ambient modifier";
                Flag = "ambient_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "Ambient", v);
                end;
            }):Colorpicker({
                Name = "ambient color";
                Flag = "ambient_color";
                Default = Color3.fromRGB(70, 70, 70);
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "Ambient", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "outdoor ambient modifier";
                Flag = "outdoor_ambient_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "OutdoorAmbient", v);
                end;
            }):Colorpicker({
                Name = "outdoor ambient color";
                Flag = "outdoor_ambient_color";
                Default = Color3.fromRGB(70, 70, 70);
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "OutdoorAmbient", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "color shift top modifier";
                Flag = "cs_top_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "ColorShift_Top", v);
                end;
            }):Colorpicker({
                Name = "color shift top color";
                Flag = "cs_top_color";
                Default = Color3.new(0, 0, 0);
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "ColorShift_Top", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "color shift bottom modifier";
                Flag = "cs_bottom_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "ColorShift_Bottom", v);
                end;
            }):Colorpicker({
                Name = "color shift bottom color";
                Flag = "cs_bottom_color";
                Default = Color3.new(0, 0, 0);
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "ColorShift_Bottom", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "brightness modifier";
                Flag = "bright_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "Brightness", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "brightness";
                Flag = "bright_amnt";
                Default = 1;
                Min = 0;
                Max = 10;
                Decimals = 0.05;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "Brightness", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "time of day modifier";
                Flag = "clocktime_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "ClockTime", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "time of day";
                Flag = "clocktime_amnt";
                Default = 12;
                Min = 0;
                Max = 24;
                Decimals = 0.1;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "ClockTime", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "env diffuse scale modifier";
                Flag = "env_diffuse_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "EnvironmentDiffuseScale", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "env diffuse scale";
                Flag = "env_diffuse_amnt";
                Default = 0;
                Min = 0;
                Max = 1;
                Decimals = 0.01;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "EnvironmentDiffuseScale", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "env specular scale modifier";
                Flag = "env_specular_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "EnvironmentSpecularScale", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "env specular scale";
                Flag = "env_specular_amnt";
                Default = 0;
                Min = 0;
                Max = 1;
                Decimals = 0.01;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "EnvironmentSpecularScale", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "exposure modifier";
                Flag = "exposure_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "ExposureCompensation", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "exposure";
                Flag = "exposure_amnt";
                Default = 0;
                Min = -3;
                Max = 3;
                Decimals = 0.05;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "ExposureCompensation", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "geographic latitude modifier";
                Flag = "geo_lat_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "GeographicLatitude", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "geographic latitude";
                Flag = "geo_lat_amnt";
                Default = 0;
                Min = 0;
                Max = 90;
                Decimals = 1;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "GeographicLatitude", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "global shadows modifier";
                Flag = "global_shadows_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "GlobalShadows", v);
                end;
            });
            Sections.w_Lighting:Toggle({
                Name = "global shadows";
                Flag = "global_shadows_value";
                Default = true;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "GlobalShadows", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "lighting style modifier";
                Flag = "lstyle_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "LightingStyle", v);
                end;
            });
            Sections.w_Lighting:Dropdown({
                Name = "lighting style";
                Flag = "lstyle_value";
                Items = {"Soft", "Realistic"};
                Default = "Soft";
                Callback = function(v)
                    if v then
                        wrldVisuals.SetSetting("Lighting", "LightingStyle", Enum.LightingStyle[v]);
                    end;
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "prioritize lighting quality modifier";
                Flag = "prio_quality_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "PrioritizeLightingQuality", v);
                end;
            });
            Sections.w_Lighting:Toggle({
                Name = "prioritize lighting quality";
                Flag = "prio_quality_value";
                Default = true;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "PrioritizeLightingQuality", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "shadow softness modifier";
                Flag = "shadow_soft_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Lighting", "ShadowSoftness", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "shadow softness";
                Flag = "shadow_soft_amnt";
                Default = 0.2;
                Min = 0;
                Max = 1;
                Decimals = 0.01;
                Callback = function(v)
                    wrldVisuals.SetSetting("Lighting", "ShadowSoftness", v);
                end;
            });
            Sections.w_Lighting:Toggle({
                Name = "fog density modifier";
                Flag = "fog_density_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Atmosphere", "Density", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "fog density";
                Flag = "fog_density_amnt";
                Default = 0.3;
                Min = 0;
                Max = 1;
                Decimals = 0.01;
                Callback = function(v)
                    wrldVisuals.SetSetting("Atmosphere", "Density", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "fog haze modifier";
                Flag = "fog_haze_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Atmosphere", "Haze", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "fog haze";
                Flag = "fog_haze_amnt";
                Default = 1.22;
                Min = 0;
                Max = 10;
                Decimals = 0.01;
                Callback = function(v)
                    wrldVisuals.SetSetting("Atmosphere", "Haze", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "fog glare modifier";
                Flag = "fog_glare_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Atmosphere", "Glare", v);
                end;
            });
            Sections.w_Lighting:Slider({
                Name = "fog glare";
                Flag = "fog_glare_amnt";
                Default = 0;
                Min = -10;
                Max = 10;
                Decimals = 0.01;
                Callback = function(v)
                    wrldVisuals.SetSetting("Atmosphere", "Glare", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "fog color modifier";
                Flag = "fog_color_modifier";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetConnection("Atmosphere", "Color", v);
                end;
            }):Colorpicker({
                Name = "fog color";
                Flag = "fog_color";
                Default = Color3.fromRGB(204, 217, 232);
                Callback = function(v)
                    wrldVisuals.SetSetting("Atmosphere", "Color", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "no cold tint";
                Flag = "nocoldtint";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetSetting("ColdCorrection", "Enabled", false);
                    wrldVisuals.SetConnection("ColdCorrection", "Enabled", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "no sun rays";
                Flag = "nosunrays";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetSetting("SunRays", "Enabled", false);
                    wrldVisuals.SetConnection("SunRays", "Enabled", v);
                end;
            });

            Sections.w_Lighting:Toggle({
                Name = "no survival blur";
                Flag = "nosurvivalblur";
                Default = false;
                Callback = function(v)
                    wrldVisuals.SetSetting("SurvivalBlur", "Enabled", false);
                    wrldVisuals.SetConnection("SurvivalBlur", "Enabled", v);
                end;
            });

            Sections.w_Misc:Toggle({
                Name = 'no grass';
                Flag = 'nograss';
                Default = false;
                Callback = function(v)
                    sethiddenproperty(workspace.Terrain, "Decoration", not v)
                end
            });

            Sections.w_Misc:Toggle({
                Name = 'no clouds';
                Flag = 'noclouds';
                Default = false;
                Callback = function(v)
                    local Clouds = workspace.Terrain:FindFirstChildWhichIsA("Clouds")

                    if Clouds then
                        Clouds.Enabled = not v
                    end
                end
            })

            local SnowEmitters = {}
            local SnowConnection = nil
            local NoSnow = false

            local SnowOriginals = {
                Low = WeatherConfig.Snow.Rate.Low;
                Full = WeatherConfig.Snow.Rate.Full;
                MistRate = WeatherConfig.Whiteout.MistRate;
                Brightness = WeatherConfig.Whiteout.Brightness;
                Contrast = WeatherConfig.Whiteout.Contrast;
                Saturation = WeatherConfig.Whiteout.Saturation;
            }

            local ApplySnow = function(Inst)
                if not Inst:IsA("ParticleEmitter") then
                    return
                end

                if Inst.Name ~= "Snow" and Inst.Name ~= "Mist" then
                    return
                end

                SnowEmitters[Inst] = true

                if Inst.Enabled == NoSnow then
                    Inst.Enabled = not NoSnow
                end
            end

            local WatchSnow = function()
                if SnowConnection then
                    SnowConnection:Disconnect()
                    SnowConnection = nil
                end

                local Cam = workspace.CurrentCamera

                if not Cam then
                    return
                end

                SnowConnection = Cam.DescendantAdded:Connect(ApplySnow)

                for _, Inst in Cam:GetDescendants() do
                    ApplySnow(Inst)
                end
            end

            WatchSnow()
            workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(WatchSnow)

            Sections.w_Misc:Toggle({
                Name = 'no snow';
                Flag = 'nosnow';
                Default = false;
                Callback = function(v)
                    NoSnow = v

                    WeatherConfig.Snow.Rate.Low = v and 0 or SnowOriginals.Low
                    WeatherConfig.Snow.Rate.Full = v and 0 or SnowOriginals.Full
                    WeatherConfig.Whiteout.MistRate = v and 0 or SnowOriginals.MistRate
                    WeatherConfig.Whiteout.Brightness = v and 0 or SnowOriginals.Brightness
                    WeatherConfig.Whiteout.Contrast = v and 0 or SnowOriginals.Contrast
                    WeatherConfig.Whiteout.Saturation = v and 0 or SnowOriginals.Saturation

                    for Inst in SnowEmitters do
                        if Inst.Parent then
                            Inst.Enabled = not v
                        else
                            SnowEmitters[Inst] = nil
                        end
                    end
                end
            })

            Sections.w_Misc:Toggle({
                Name = 'no low stamina blur';
                Flag = 'nolowst';
                Default = false;
                Callback = function(v)
                    Lighting.LowStaminaBlur.Enabled = not v; 
                end
            })

            Sections.w_Misc:Toggle({
                Name = 'anti gameplay paused';
                Flag = 'gameplayp';
                Default = false;
                Callback = function(v)
                    CoreGui.RobloxGui['CoreScripts/NetworkPause'].Enabled = not v 
                end 
            })
        
    end)()



    do -- misc
        local NoFallDamageEnabled = false 
        local WallLoot = false
        local LootDist = 10
        local InstantLoot = false
        local FlightEnabled = false
        local CarFlightEnabled = false
        local Sussy = false
        local SussySpeed = 3
        local RestoreDelay = 0.2
        local TrustNotifications = true
        local StanceChangeTime = GameConfig.stanceChangeTime
        local HitMarkersEnabled = false
        local DamageNumbers = true
        local CarMaxReverse = 18

        local HitSounds = false 
        local HitSound = "rbxassetid://8726881116"
        local ShootSounds = false 
        local ShootSound = "rbxassetid://76555891505373"
        
        --#region trust
            local TrustKeys = { "AccountTrustPool", "AccountTrustDecision", "AccountTrustAllowed" }
            local TrustValues = {}

            for _, Key in TrustKeys do
                TrustValues[Key] = LocalPlayer:GetAttribute(Key)

                LocalPlayer:GetAttributeChangedSignal(Key):Connect(LPH_NO_VIRTUALIZE(function()
                    local New = LocalPlayer:GetAttribute(Key)
                    local Old = TrustValues[Key]

                    if New == Old then
                        return
                    end

                    TrustValues[Key] = New

                    if not TrustNotifications then
                        return
                    end

                    Library:Notification({
                        Name = string.format('%s <font color="rgb(255, 126, 192)">%s</font> -> <font color="rgb(255, 126, 192)">%s</font>', Key, tostring(Old), tostring(New));
                        Time = 15;
                    })
                end))
            end
        --#endregion



        --#region no fall dmg
            local NoFallDam = function(Char)
                local Hum = Char:WaitForChild("Humanoid", 10)
                if not Hum then
                    return
                end

                Hum.StateChanged:Connect(function(_, NewState)
                    if NoFallDamageEnabled and NewState == Enum.HumanoidStateType.Landed then
                        Hum.Sit = true
                        task.wait(RestoreDelay)
                        Hum.Sit = false
                    end
                end)
            end

            if LocalPlayer.Character then
                NoFallDam(LocalPlayer.Character)
            end

            LocalPlayer.CharacterAdded:Connect(function(c)
                task.wait(0.1)
                NoFallDam(c)
            end)
        --#endregion


        --#region invis
            local InvisEnabled = false
            local InvisDynamic = false
            local InvisConnections = {}
            local InvisTrack = nil
            local InvisOldCF = nil
            local InvisParams = RaycastParams.new()
            InvisParams.RespectCanCollide = true

            local PlayInvisAnim = function(Hum)
                local IsR15 = Hum.RigType == Enum.HumanoidRigType.R15
                local Anim = Instance.new("Animation")
                Anim.AnimationId = "rbxassetid://"..(IsR15 and "18665825805" or "215384594")

                InvisTrack = Hum.Animator:LoadAnimation(Anim)
                InvisTrack.Priority = Enum.AnimationPriority.Action4
                InvisTrack:Play(0, 0.001, 0)
                Anim:Destroy()

                local Track = InvisTrack

                task.delay(0, function()
                    if InvisTrack == Track and Track then
                        Track.TimePosition = IsR15 and 1.95 or 0.4
                    end
                end)
            end

            local StopInvis = function()
                for _, Conn in InvisConnections do
                    Conn:Disconnect()
                end
                table.clear(InvisConnections)

                RunService:UnbindFromRenderStep("InvisRestore")

                if InvisTrack then
                    InvisTrack:Stop()
                    InvisTrack:Destroy()
                    InvisTrack = nil
                end

                local Char = LocalPlayer.Character
                if Char and InvisOldCF then
                    local Root = Char:FindFirstChild("HumanoidRootPart")
                    if Root then
                        Root.CFrame = InvisOldCF
                    end
                end

                InvisOldCF = nil
            end

            local StartInvis = function()
                StopInvis()

                local Char = LocalPlayer.Character
                if not Char then
                    return
                end

                local Hum = Char:FindFirstChildWhichIsA("Humanoid")
                local Root = Char:FindFirstChild("HumanoidRootPart")
                if not Hum or not Root or not Hum.Animator then
                    return
                end

                PlayInvisAnim(Hum)

                RunService:BindToRenderStep("InvisRestore", 0, LPH_NO_VIRTUALIZE(function()
                    if InvisOldCF and InvisTrack then
                        Root.CFrame = InvisOldCF
                        InvisTrack:AdjustWeight(0.001)
                    end
                end))

                table.insert(InvisConnections, RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
                    task.defer(function()
                        if not InvisEnabled or not InvisTrack or Hum.Health <= 0 then
                            return
                        end

                        if Hum.Sit then
                            InvisOldCF = nil
                            return
                        end

                        local IsR15 = Hum.RigType == Enum.HumanoidRigType.R15
                        local Offset = IsR15 and Hum.HipHeight + (Root.Size.Y / 2) or 0

                        if IsR15 then
                            if InvisDynamic then
                                InvisParams.FilterDescendantsInstances = {Char, workspace.CurrentCamera}
                                InvisParams.CollisionGroup = Root.CollisionGroup

                                local Ray = workspace:Blockcast(Root.CFrame, Vector3.new(2, 0.1, 1), Vector3.new(0, -Offset, 0), InvisParams)
                                Offset = Ray and (Root.Position.Y - Ray.Position.Y) - 1 or 0
                            else
                                Offset -= 1
                            end
                        end

                        InvisOldCF = Root.CFrame
                        Root.CFrame = (Root.CFrame - Vector3.new(0, Offset, 0)) * CFrame.Angles(math.rad(IsR15 and 180 or 90), 0, 0)
                        InvisTrack:AdjustWeight(100)
                    end)
                end)))
            end

            LocalPlayer.CharacterAdded:Connect(function()
                if InvisEnabled then
                    task.wait(0.5)
                    StartInvis()
                end
            end)
        --#endregion



        --#region interaction
            local createprompt = filtergc("function", {Name = 'createPrompt'}, true)
            
            if isfunctionhooked(createprompt) then 
                restorefunction(createprompt)
            end 

            local old; old = hookfunction(createprompt, function(u206, u207, ...)
                if InstantLoot then 
                    u206.HoldDuration = 0
                end

                u206.MaxActivationDistance = LootDist 
                u206.RequiresLineOfSight = not WallLoot
                return old(u206, u207, ...)
            end)
        --#endregion



        --#region flight
            UserInputService.JumpRequest:Connect(function()
                if FlightEnabled then 
                    LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
                end;
            end)
        --#endregion



        --#region car flight
            local FlyConnections = {}

            local StopFlying = function()
                for _, Conn in FlyConnections do
                    Conn:Disconnect()
                end
                table.clear(FlyConnections)
            end

            local StartFlying = function()
                StopFlying()

                local Char = LocalPlayer.Character
                if not Char then
                    return
                end

                local Root = Char:FindFirstChild("HumanoidRootPart")
                if not Root then
                    return
                end

                local BG = Instance.new("BodyGyro")
                BG.P = 9e4
                BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
                BG.CFrame = Root.CFrame
                BG.Parent = Root

                local BV = Instance.new("BodyVelocity")
                BV.Velocity = Vector3.new(0, 0, 0)
                BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                BV.Parent = Root

                local Controls = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}

                task.spawn(LPH_JIT_MAX(function()
                    repeat task.wait()
                        local Spd = FlySpeed * 50
                        local Cam = workspace.CurrentCamera

                        if Controls.L + Controls.R ~= 0 or Controls.F + Controls.B ~= 0 or Controls.Q + Controls.E ~= 0 then
                            BV.Velocity = (Cam.CFrame.LookVector * (Controls.F + Controls.B) + (Cam.CFrame * CFrame.new(Controls.L + Controls.R, (Controls.F + Controls.B + Controls.Q + Controls.E) * 0.2, 0).p - Cam.CFrame.p)) * Spd
                        else
                            BV.Velocity = Vector3.new(0, 0, 0)
                        end

                        BG.CFrame = Cam.CFrame
                    until not CarFlightEnabled

                    BG:Destroy()
                    BV:Destroy()
                end))

                table.insert(FlyConnections, UserInputService.InputBegan:Connect(function(Input, Processed)
                    if Processed then
                        return
                    end

                    if Input.KeyCode == Enum.KeyCode.W then
                        Controls.F = FlySpeed
                    elseif Input.KeyCode == Enum.KeyCode.S then
                        Controls.B = -FlySpeed
                    elseif Input.KeyCode == Enum.KeyCode.A then
                        Controls.L = -FlySpeed
                    elseif Input.KeyCode == Enum.KeyCode.D then
                        Controls.R = FlySpeed
                    elseif Input.KeyCode == Enum.KeyCode.E then
                        Controls.Q = FlySpeed * 2
                    elseif Input.KeyCode == Enum.KeyCode.Q then
                        Controls.E = -FlySpeed * 2
                    end
                end))

                table.insert(FlyConnections, UserInputService.InputEnded:Connect(function(Input)
                    if Input.KeyCode == Enum.KeyCode.W then
                        Controls.F = 0
                    elseif Input.KeyCode == Enum.KeyCode.S then
                        Controls.B = 0
                    elseif Input.KeyCode == Enum.KeyCode.A then
                        Controls.L = 0
                    elseif Input.KeyCode == Enum.KeyCode.D then
                        Controls.R = 0
                    elseif Input.KeyCode == Enum.KeyCode.E then
                        Controls.Q = 0
                    elseif Input.KeyCode == Enum.KeyCode.Q then
                        Controls.E = 0
                    end
                end))
            end

            LocalPlayer.CharacterAdded:Connect(function()
                if CarFlightEnabled then
                    task.wait(0.5)
                    StartFlying()
                end
            end)
        --#endregion



        --#region car mods
            local GetCar = function()
                local Char = LocalPlayer.Character
                if not Char then
                    return nil
                end

                local Hum = Char:FindFirstChildOfClass("Humanoid")
                if not Hum or not Hum.SeatPart then
                    return nil
                end

                return Hum.SeatPart.Parent.Parent.Parent
            end

            local DoCarMods = function(Car)
                if not Car then
                    return
                end

                Car:SetAttribute("Speed_MaxForward", CarMaxSpeed)
                Car:SetAttribute("Speed_MaxBackward", CarMaxReverse)
                Car:SetAttribute("Car_Torque", CarTorque)
                Car:SetAttribute("Car_BrakingTorque", CarBrakingTorque)
                Car:SetAttribute("Car_ForwardAcceleration", CarAcceleration)

                if CarNoDrift then
                    Car:SetAttribute("Suspension_Damping", 3500)
                    Car:SetAttribute("Suspension_DampingRear", 4000)
                    Car:SetAttribute("Suspension_AntiRoll", 4)
                    Car:SetAttribute("Car_BrakingAcceleration", 120)
                    Car:SetAttribute("Steering_Time", 0.15)
                end

                if CarNoDamage then
                    Car:SetAttribute("Vehicle_CollisionDamageEnabled", false)
                    Car:SetAttribute("Vehicle_CollisionDamageScale", 0)
                    Car:SetAttribute("Vehicle_CollisionDamageMinSpeed", 9999)
                    Car:SetAttribute("Vehicle_EngineDamageEnabled", false)
                    Car:SetAttribute("Vehicle_WaterDamageEnabled", false)
                    Car:SetAttribute("Vehicle_WaterDamagePerSecond", 0)
                    Car:SetAttribute("Vehicle_EngineDamageMultiplier", 0)
                    Car:SetAttribute("Vehicle_CrashSoundEnabled", false)

                    local Functional = Car:FindFirstChild("Functional")

                    if Functional then
                        local Mass = Functional:FindFirstChild("Mass")
                        if Mass then
                            local Touch = Mass:FindFirstChild("TouchInterest")
                            if Touch then
                                Touch:Destroy()
                            end
                        end
                        local Hitbox = Functional:FindFirstChild("MovingHitbox")
                        if Hitbox then
                            Hitbox:Destroy()
                        end
                    end
                end
            end



            local LastCar = nil
            local CarModClock = 0

            RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
                if not CarModsEnabled then
                    return
                end

                local Car = GetCar()

                if Car ~= LastCar then
                    LastCar = Car

                    if Car then
                        DoCarMods(Car)
                    end
                end

                if not Car then
                    return
                end

                local Now = os.clock()

                if Now - CarModClock >= 0.5 then
                    CarModClock = Now
                    DoCarMods(Car)
                end

                if CarDesyncEnabled then
                    local Functional = Car:FindFirstChild("Functional")

                    if Functional then
                        local Mass = Functional:FindFirstChild("Mass")

                        if Mass then
                            Mass.Massless = true
                        end
                    end
                end
            end))
        --#endregion



        --#region hitmarkers
            local HitReplicated = nil
            local HitMarkersInstalled = false

            local TorsoParts = {
                Torso = true;
                UpperTorso = true;
                LowerTorso = true;
            }

            local GetHits = function()
                if HitReplicated then
                    return HitReplicated
                end

                for i, v in next, filtergc("table", { Keys = { "_inboundMiddleware" } }) do
                    if rawget(v, "_name") == "ReplicateHit" and type(rawget(v, "_inboundMiddleware")) == "table" then
                        HitReplicated = v

                        break
                    end
                end

                return HitReplicated
            end

            local EstimateDamage = function(Weapon, Payload)
                if not DamageNumbers or not Weapon then
                    return nil
                end

                local Stats = nil 

                if WeaponStats.Get then
                    Stats = WeaponStats.Get(Weapon)
                end 

                if not Stats or type(Stats) ~= "table" or type(Stats.damage) ~= "table" then
                    return nil
                end

                local Key = "Other"

                if Payload.Headshot == true then
                    Key = "Head"
                else
                    local Part = Payload.Instance

                    if Part and TorsoParts[Part.Name] then
                        Key = "Torso"
                    end
                end

                local Amount = Stats.damage[Key]

                if type(Amount) ~= "number" then
                    return nil
                end

                local Falloff = Stats.damageFalloff

                if type(Falloff) == "table" and Camera then
                    local Full = Falloff.fullDamageDistance
                    local Near = Falloff.minDamageDistance
                    local Floor = Falloff.minDamageMultiplier

                    if type(Full) == "number" and type(Near) == "number" and type(Floor) == "number" and Near > Full then
                        local Distance = (Payload.Position - Camera.CFrame.Position).Magnitude
                        local Alpha = math.clamp((Distance - Full) / (Near - Full), 0, 1)

                        Amount *= 1 + (Floor - 1) * Alpha
                    end
                end

                return tostring(math.floor(Amount + 0.5))
            end

            local InstallHitMarkers = function()
                if HitMarkersInstalled then
                    return true
                end

                local Bridge = GetHits()

                if not Bridge then
                    return false
                end

                HitMarkersInstalled = true

                table.insert(Bridge._inboundMiddleware, LPH_NO_VIRTUALIZE(function(Weapon, Payload, Own, ...)
                    if HitMarkersEnabled and Own and type(Payload) == "table" and typeof(Payload.Position) == "Vector3" and Payload.ConfirmDamage then
                        hitMarkers.show(Payload.Position, EstimateDamage(Weapon, Payload), Payload.Headshot == true)
                    end

                    return Weapon, Payload, Own, ...
                end))

                return true
            end
        --#endregion



        --#region hitsounds / shoot sounds

            local soundkeys = {}
            local shootsoundkeys = {}

            for i in shootsounds do
                table.insert(shootsoundkeys, i)
            end 

            table.sort(shootsoundkeys)

            for i in sounds do 
                table.insert(soundkeys, i) 
            end

            table.sort(soundkeys)

            local hitsoundobj = Instance.new("Sound")
            hitsoundobj.Parent = workspace
            hitsoundobj.Volume = 1

            local shootsoundobj = Instance.new("Sound")
            shootsoundobj.Parent = workspace
            shootsoundobj.Volume = 1
            
            local showHitSplash = filtergc("function", {Name = "showHitSplash"}, true)
            local PlayGunshotAudio = filtergc("function", {Name = "PlayGunshotAudio"}, true)
    
            if isfunctionhooked(showHitSplash) then 
                restorefunction(showHitSplash)
            end 

            local old; old = hookfunction(showHitSplash, LPH_JIT_MAX(function(...)
                if HitSounds and HitSound then
                    hitsoundobj.SoundId = HitSound
                    hitsoundobj:Play()
                end
                return old(...)
            end))

            if isfunctionhooked(PlayGunshotAudio) then 
                restorefunction(PlayGunshotAudio)
            end 

            local old; old = hookfunction(PlayGunshotAudio, LPH_JIT_MAX(function(...)
                if ShootSounds and ShootSound then 
                    shootsoundobj.SoundId = ShootSound
                    shootsoundobj:Play()

                    return 
                end 

                return old(...)
            end))
    
            --[[if isfunctionhooked(showHitMarker) then
                restorefunction(showHitMarker)
            end

            local old; old = hookfunction(showHitMarker, LPH_JIT_MAX(function(p20, ...)
                if HitSounds and HitSound then
                    hitsoundobj.SoundId = HitSound
                    hitsoundobj:Play()
                end


                return old(p20, ...)
            end))]]

        --#endregion



        --#region toggles
            Sections.movement:Toggle({
                Name = 'flight';
                Flag = 'flight';
                Default = false;
                Callback = function(v)
                    FlightEnabled = v
                end 
            })

            Sections.movement:Toggle({
                Name = 'no fall damage';
                Flag = 'nofall';
                Default = false;
                Callback = function(v)
                    NoFallDamageEnabled = v
                end
            })

            Sections.movement:Toggle({
                Name = 'instant stance';
                Flag = 'instantstance';
                Default = false;
                Callback = function(v)
                    GameConfig.stanceChangeTime = v and 0 or StanceChangeTime
                end
            })

            Sections.movement:Slider({
                Name = 'restore delay';
                Flag = 'restoredelay';
                Min = 0;
                Max = 1;
                Decimals = 0.001;
                Default = RestoreDelay;
                Callback = function(v)
                    RestoreDelay = v;
                end 
            })
            
            local carflytoggle = Sections.movement:Toggle({
                Name = 'car fly';
                Flag = 'carfly';
                Default = false;
                Callback = function(v)
                    if CarFlightEnabled == v then return end;
                    CarFlightEnabled = v

                    if v then
                        StartFlying()
                    else
                        StopFlying()
                    end
                end 
            })
            carflytoggle:Keybind({
                Name = 'carfly key';
                Flag = "carflykey"; 
                Mode = "Toggle";
                ShowInList = true;
                Callback = function(v)
                    carflytoggle:Set(v)
                end   
            });
            
            Sections.movement:Slider({
                Name = 'fly speed';
                Flag = 'flyspeed';
                Min = 1;
                Max = 10;
                Default = 1;
                Decimals = 1;
                Callback = function(v)
                    FlySpeed = v
                end 
            })
            Sections.movement:Toggle({
                Name = 'car mods';
                Flag = 'carmods';
                Default = false;
                Callback = function(v)
                    CarModsEnabled = v
                end 
            })

            Sections.movement:Slider({
                Name = 'max speed';
                Flag = 'carmaxspeed';
                Min = 0;
                Max = 300;
                Default = 70;
                Decimals = 1;
                Callback = function(v)
                    CarMaxSpeed = v
                end
            })

            Sections.movement:Slider({
                Name = 'torque';
                Flag = 'cartorque';
                Min = 0;
                Max = 500000;
                Default = 60000;
                Decimals = 1000;
                Callback = function(v)
                    CarTorque = v
                end
            })

            Sections.movement:Slider({
                Name = 'braking torque';
                Flag = 'carbrakingtorque';
                Min = 0;
                Max = 500000;
                Default = 60000;
                Decimals = 1000;
                Callback = function(v)
                    CarBrakingTorque = v
                end
            })

            Sections.movement:Slider({
                Name = 'acceleration';
                Flag = 'caracceleration';
                Min = 0;
                Max = 200;
                Default = 24;
                Decimals = 1;
                Callback = function(v)
                    CarAcceleration = v
                end
            })

            Sections.movement:Slider({
                Name = 'max reverse speed';
                Flag = 'carmaxreverse';
                Min = 0;
                Max = 300;
                Default = 18;
                Decimals = 1;
                Callback = function(v)
                    CarMaxReverse = v
                end
            })

            Sections.movement:Toggle({
                Name = 'no drift';
                Flag = 'carnodrift';
                Default = false;
                Callback = function(v)
                    CarNoDrift = v
                end 
            })

            --Sections.movement:Toggle({
            --    Name = 'no damage';
            --    Flag = 'carnodamage';
            --    Default = false;
            --    Callback = function(v)
            --        CarNoDamage = v
            --    end 
            --})

            Sections.movement:Toggle({
                Name = 'car desync';
                Flag = 'cardesync';
                Default = false;
                Callback = function(v)
                    CarDesyncEnabled = v
                end 
            })

            Sections.exploits:Toggle({
                Name = 'trust notifications';
                Flag = 'trustnotifs';
                Default = true;
                Callback = function(v)
                    TrustNotifications = v
                end
            })

            Sections.exploits:Toggle({
                Name = 'instant loot';
                Flag = 'instaloot';
                Default = false;
                Callback = function(v)
                    InstantLoot = v
                end 
            })

            Sections.exploits:Toggle({
                Name = 'loot through walls';
                Flag = 'wallloot';
                Default = false;
                Callback = function(v)
                    WallLoot = v
                end
            })

            Sections.exploits:Slider({
                Name = 'max interaction distance';
                Flag = 'interactdist';
                Default = 10;
                Min = 0;
                Max = 100;
                Decimals = 1;
                Callback = function(v)
                    LootDist = v
                end 
            })

            Sections.exploits:Toggle({
                Name = 'sussy';
                Flag = 'sussy';
                Default = false;
                Callback = function(v)
                    local Char = LocalPlayer.Character

                    if Char then 
                        local humanoid = Char:FindFirstChildWhichIsA("Humanoid")

                        if humanoid then 
                            if v then 
                                bangAnim = Instance.new("Animation")
                                bangAnim.AnimationId = "rbxassetid://148840371" or "rbxassetid://5918726674"
                                bang = humanoid:LoadAnimation(bangAnim)
                                bang:Play(0.1, 1, 1)
                                bang:AdjustSpeed(SussySpeed)
                            elseif bang and bangAnim then 
                                bang:Stop()
		                        bangAnim:Destroy()
                            end
                        end 
                    end
                end 
            })

            local InvisToggle = Sections.exploits:Toggle({
                Name = 'invis';
                Flag = 'invis';
                Default = false;
                Callback = function(v)
                    if v == InvisEnabled then return end
                    InvisEnabled = v
                    if v then StartInvis() else StopInvis() end
                end
            })

            InvisToggle:Keybind({
                Name = 'invis key';
                Flag = "inviskey"; 
                Mode = "Toggle";
                ShowInList = true;
                Callback = function(v)
                    InvisToggle:Set(v)
                end   
            });

            Sections.exploits:Toggle({
                Name = 'invis dynamic';
                Flag = 'invisdynamic';
                Default = false;
                Callback = function(v)
                    InvisDynamic = v
                end
            })

            Sections.exploits:Slider({
                Name = 'sussy speed';
                Flag = 'ss';
                Default = SussySpeed;
                Min = SussySpeed;
                Max = 20;
                Decimals = 1;
                Callback = function(v)
                    SussySpeed = v
                end 
            })

            Sections.suicide:Button({
                Name = 'reset character';
                Callback = function()
                    if LocalPlayer.Character then 
                        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
                    end;
                end 
            })

            Sections.hit:Toggle({
                Name = 'world hitmarkers';
                Flag = 'worldhitmarkers';
                Default = false;
                Callback = function(v)
                    if v and not InstallHitMarkers() then
                        HitMarkersEnabled = false
                        hitMarkers.settings.enabled = false

                        return
                    end

                    HitMarkersEnabled = v
                    hitMarkers.settings.enabled = v

                    if not v then
                        hitMarkers.clear()
                    end
                end
            })

            Sections.hit:Toggle({
                Name = 'damage numbers';
                Flag = 'damagenumbers';
                Default = true;
                Callback = function(v)
                    DamageNumbers = v
                    hitMarkers.settings.numbers = v
                end
            })

            Sections.hit:Toggle({
                Name = 'hit cross';
                Flag = 'hitcross';
                Default = true;
                Callback = function(v)
                    hitMarkers.settings.marker = v
                end
            })

            Sections.hit:Label({Name = 'marker color'}):Colorpicker({
                Name = 'marker color';
                Flag = 'hmcolor';
                Default = Color3.fromRGB(255, 255, 255);
                Callback = function(v)
                    hitMarkers.settings.color = v
                end;
            })

            Sections.hit:Label({Name = 'headshot color'}):Colorpicker({
                Name = 'headshot color';
                Flag = 'hmheadcolor';
                Default = Color3.fromRGB(255, 96, 96);
                Callback = function(v)
                    hitMarkers.settings.headshotColor = v
                end;
            })

            Sections.hit:Slider({
                Name = 'marker lifetime';
                Flag = 'hmlifetime';
                Min = 0.1;
                Max = 3;
                Default = 0.8;
                Decimals = 0.1;
                Callback = function(v)
                    hitMarkers.settings.lifetime = v
                end
            })

            Sections.hit:Slider({
                Name = 'marker rise';
                Flag = 'hmrise';
                Min = 0;
                Max = 20;
                Default = 4;
                Decimals = 0.5;
                Callback = function(v)
                    hitMarkers.settings.rise = v
                end
            })

            Sections.hit:Slider({
                Name = 'marker size';
                Flag = 'hmsize';
                Min = 8;
                Max = 48;
                Default = 18;
                Decimals = 1;
                Callback = function(v)
                    hitMarkers.settings.size = v
                end
            })

            Sections.hit:Slider({
                Name = 'marker distance';
                Flag = 'hmdistance';
                Min = 50;
                Max = 5000;
                Default = 600;
                Decimals = 1;
                Callback = function(v)
                    hitMarkers.settings.distance = v
                end
            })

            Sections.hit:Toggle({
                Name = 'hit sounds';
                Flag = 'htsnds';
                Default = false;
                Callback = function(v)
                    HitSounds = v
                end 
            })

            Sections.hit:Dropdown({
                Name = 'sound';
                Flag = 'hitsound';
                Default = HitSound;
                Items = soundkeys;
                Callback = function(v)
                    HitSound = sounds[v]
                end 
            })

            Sections.hit:Toggle({
                Name = 'shoot sounds';
                Flag = 'shootsnds';
                Default = false;
                Callback = function(v)
                    ShootSounds = v
                end 
            })

            Sections.hit:Dropdown({
                Name = 'shoot sound';
                Flag = 'shootsound';
                Default = ShootSound;
                Items = shootsoundkeys;
                Callback = function(v)
                    ShootSound = shootsounds[v] 
                end 
            })


        --#endregion
    end 



    LPH_NO_VIRTUALIZE(function() -- server
            local FactionOrder = { "un", "fm", "ng" }

            local EventStates = {
                {
                    Name = "airdrop";
                    State = { "AirdropState", "AirdropPosition" };
                    Ends = { "AirdropLandAt", "AirdropDropAt" };
                };
                {
                    Name = "helicrash";
                    State = { "HeliCrashState", "HeliCrashPosition" };
                    Ends = { "HeliCrashImpactAt", "HeliCrashEndsAt" };
                };
                {
                    Name = "convoy";
                    State = { "ConvoyState", "ConvoyPosition" };
                    Ends = { "ConvoyEndsAt" };
                };
                {
                    Name = "winterboss";
                    State = { "WinterBossState" };
                    Ends = { "WinterBossPhaseEndsAt", "WinterBossEndsAt" };
                };
            }

            local GroupId = 904828250
            local StaffRank = 254

            local FactionNotifications = true
            local StaffNotifications = true
            local InfoInterval = 1

            local Roles = {}
            local Ranks = {}
            local Watched = {}

            local FactionLabel = Sections.server_info:Label({Name = 'factions -'})
            local StaffLabel = Sections.server_info:Label({Name = 'staff -'})
            local EventLabel = Sections.server_info:Label({Name = 'events -'})
            local InfoLabel = Sections.server_info:Label({Name = 'server -'})

            local Frames = 0
            local FrameClock = os.clock()
            local Fps = 0

            local PingItem = Stats.Network.ServerStatsItem["Data Ping"]
            local PlaceVersion = game.PlaceVersion
            local JobId = game.JobId
            local MaxPlayers = Players.MaxPlayers

            local FormatCountdown = function(Seconds)
                Seconds = math.floor(Seconds)

                if Seconds <= 0 then
                    return "now"
                end

                if Seconds >= 3600 then
                    return string.format("%dh %02dm", Seconds // 3600, Seconds % 3600 // 60)
                end

                return string.format("%dm %02ds", Seconds // 60, Seconds % 60)
            end

            local GetFaction = function(Plr)
                local Code = Plr:GetAttribute("DeployFaction")

                if type(Code) ~= "string" then
                    return nil
                end

                return Code
            end

            local GetStaffReason = function(Plr)
                if Plr:GetAttribute("CMDRCanHideUI") == true then
                    return "cmdr ui"
                end

                if Plr:GetAttribute("CMDRFlyEnabled") ~= nil then
                    return "cmdr fly"
                end

                local Rank = Ranks[Plr]

                if Rank and Rank >= StaffRank then
                    return Roles[Plr] or ("rank " .. Rank)
                end

                return nil
            end

            local CacheGroup = function(Plr)
                task.spawn(function()
                    pcall(function()
                        Ranks[Plr] = Plr:GetRankInGroup(GroupId)

                        local Role = Plr:GetRoleInGroup(GroupId)

                        if Role ~= "Guest" then
                            Roles[Plr] = Role
                        end
                    end)
                end)
            end

            local BuildFactions = function()
                local Buckets = {}

                for _, Code in FactionOrder do
                    Buckets[Code] = {}
                end

                for _, Plr in Players:GetPlayers() do
                    local Names = Buckets[GetFaction(Plr)]

                    if Names then
                        table.insert(Names, Plr.Name)
                    end
                end

                local Lines = { "factions -" }

                for _, Code in FactionOrder do
                    local Names = Buckets[Code]

                    table.sort(Names)

                    table.insert(Lines, string.format("%s: %s", Code:upper(), #Names > 0 and table.concat(Names, ", ") or "-"))
                end

                return table.concat(Lines, "\n")
            end

            local BuildStaff = function()
                local Lines = { "staff -" }
                local Found = 0

                for _, Plr in Players:GetPlayers() do
                    local Reason = GetStaffReason(Plr)

                    if Reason then
                        Found += 1

                        table.insert(Lines, string.format("%s (%s)", Plr.Name, Reason))
                    end
                end

                if Found == 0 then
                    table.insert(Lines, "none")
                end

                return table.concat(Lines, "\n")
            end

            local BuildEvents = function()
                local Now = workspace:GetServerTimeNow()
                local Lines = { "events -" }

                for _, Source in EventStates do
                    local Active = false

                    for _, Key in Source.State do
                        local State = workspace:GetAttribute(Key)

                        if State ~= nil and State ~= false and State ~= "" and State ~= "Idle" then
                            Active = true
                            break
                        end
                    end

                    local Detail = "idle"

                    if Active then
                        Detail = "active"

                        for _, Key in Source.Ends do
                            local Ends = workspace:GetAttribute(Key)

                            if type(Ends) == "number" and Ends > 0 then
                                Detail = "active " .. FormatCountdown(Ends - Now)
                                break
                            end
                        end
                    end

                    table.insert(Lines, string.format("%s: %s", Source.Name, Detail))
                end

                return table.concat(Lines, "\n")
            end

            local BuildInfo = function()
                local ClockTime = Lighting.ClockTime
                local Hour = math.floor(ClockTime)

                local Lines = {
                    "server -";
                    string.format("players: %d/%d", #Players:GetPlayers(), MaxPlayers);
                    string.format("ping: %d ms", PingItem:GetValue());
                    string.format("fps: %d", Fps);
                    string.format("version: %d", PlaceVersion);
                    string.format("time: %02d:%02d", Hour, math.floor((ClockTime - Hour) * 60));
                    string.format("job: %s", JobId);
                }

                return table.concat(Lines, "\n")
            end

            local Panels = {
                { Label = FactionLabel, Build = BuildFactions, Text = nil };
                { Label = StaffLabel, Build = BuildStaff, Text = nil };
                { Label = EventLabel, Build = BuildEvents, Text = nil };
                { Label = InfoLabel, Build = BuildInfo, Text = nil };
            }

            local DrawPanel = function(Panel)
                local Text = Panel.Build()

                if Panel.Text == Text then
                    return
                end

                Panel.Text = Text

                Panel.Label:SetText(Text)
            end

            local AnnounceFaction = function(Plr, Code)
                if not FactionNotifications or not Code or not table.find(FactionOrder, Code) then
                    return
                end

                Library:Notification({
                    Name = string.format("%s joined %s", Plr.Name, Code:upper());
                    Time = 10;
                })
            end

            local AnnounceStaff = function(Plr, Reason)
                if not StaffNotifications then
                    return
                end

                Library:Notification({
                    Name = string.format("staff in server: %s (%s)", Plr.Name, Reason);
                    Time = 15;
                })
            end

            local HookPlayer = function(Plr)
                if Watched[Plr] then
                    return
                end

                local Cons = {}
                Watched[Plr] = Cons

                CacheGroup(Plr)

                table.insert(Cons, Plr:GetAttributeChangedSignal("DeployFaction"):Connect(function()
                    AnnounceFaction(Plr, GetFaction(Plr))
                end))

                table.insert(Cons, Plr:GetAttributeChangedSignal("CMDRCanHideUI"):Connect(function()
                    if Plr:GetAttribute("CMDRCanHideUI") == true then
                        AnnounceStaff(Plr, "cmdr ui")
                    end
                end))

                table.insert(Cons, Plr:GetAttributeChangedSignal("CMDRFlyEnabled"):Connect(function()
                    AnnounceStaff(Plr, "cmdr fly")
                end))

                if Plr ~= LocalPlayer then
                    AnnounceFaction(Plr, GetFaction(Plr))

                    task.delay(2, function()
                        local Reason = GetStaffReason(Plr)

                        if Reason and Plr.Parent then
                            AnnounceStaff(Plr, Reason)
                        end
                    end)
                end
            end

            local UnhookPlayer = function(Plr)
                local Cons = Watched[Plr]

                if Cons then
                    for _, Con in Cons do
                        Con:Disconnect()
                    end

                    Watched[Plr] = nil
                end

                Roles[Plr] = nil
                Ranks[Plr] = nil
            end

            for _, Plr in Players:GetPlayers() do
                HookPlayer(Plr)
            end

            Players.PlayerAdded:Connect(HookPlayer)
            Players.PlayerRemoving:Connect(UnhookPlayer)

            RunService.RenderStepped:Connect(function()
                Frames += 1

                local Now = os.clock()

                if Now - FrameClock >= 1 then
                    Fps = math.floor(Frames / (Now - FrameClock) + 0.5)
                    Frames = 0
                    FrameClock = Now
                end
            end)

            local InfoClock = 0
            local PanelIndex = 0

            RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
                local Now = os.clock()

                if Now - InfoClock < InfoInterval / #Panels then
                    return
                end

                InfoClock = Now
                PanelIndex = PanelIndex % #Panels + 1

                DrawPanel(Panels[PanelIndex])
            end))

            for _, Panel in Panels do
                DrawPanel(Panel)
            end

            Sections.server_info:Toggle({
                Name = 'faction notifications';
                Flag = 'factionnotifs';
                Default = true;
                Callback = function(v)
                    FactionNotifications = v
                end
            })

            Sections.server_info:Toggle({
                Name = 'staff notifications';
                Flag = 'staffnotifs';
                Default = true;
                Callback = function(v)
                    StaffNotifications = v
                end
            })

            Sections.server_info:Slider({
                Name = 'refresh rate';
                Flag = 'serverrefresh';
                Min = 0.25;
                Max = 5;
                Default = 1;
                Decimals = 0.25;
                Callback = function(v)
                    InfoInterval = v
                end
            })

    end)()



    LPH_NO_VIRTUALIZE(function() --plr bs info ok thx
        --local updateplrinfoshitty;

        local currentPlayer = nil;
        
        local plrpicker;
        local plrinfo;
        
        local updateplrinfoshitty = function(plrname)
            local plr = Players:FindFirstChild(plrname);

            if not plr then 
                plrinfo:SetText("player info -\nplayer not found");
                return;
            end;
            
            if plr == LocalPlayer then 
                plrinfo:SetText("player info -\nthis is you");
                return;
            end;
            local function getCharData()
                local char = workspace:FindFirstChild("Players"):FindFirstChild(plr.Name);
                if not char then
                    if not LPH_OBFUSCATED then
                        warn("no char wtf")
                    end
                    return nil
                end;
                local humanoid = char:FindFirstChildWhichIsA("Humanoid");
                if not humanoid then
                    if not LPH_OBFUSCATED then
                        warn("no hum wtf")
                    end
                    return nil end;
                local root = char:FindFirstChild("HumanoidRootPart");
                if not root then
                    if not LPH_OBFUSCATED then
                        warn("no root wtf")
                    end
                    return nil;
                end;
                local pos = root.CFrame.Position;
                local holding = char:FindFirstChildWhichIsA("Tool");
                return humanoid.Health or nil, pos or nil, holding or "none";
            end;

            local function getHotbar()
                local holding = {};
                for indx, val in plr.Backpack:GetChildren() do
                    if val:IsA("Tool") then
                        table.insert(holding, val.Name);
                    end;
                end;
                if #holding == 0 then
                    return "nothing";
                end;
                local txt = "";
                for indx, val in holding do
                    txt = txt .. val .. (indx ~= #holding and ", " or "");
                end;
                return txt;
            end;
            local health, pos, holding = getCharData();
            local plr_data = {
                ["Trust Decision"] = plr:GetAttribute("AccountTrustDecision") or "unknown";
                ["Trust Pool"] = plr:GetAttribute("AccountTrustPool") or "unknown";
                ["Airdrop Credits"] = plr:GetAttribute("AirdropCredits") or 0;
                ["Spawn Protection"] = plr:GetAttribute("SpawnProtectionActive") or false;
                ["Menu Status"] = plr:GetAttribute("MenuStatus") or "unknown";
                ["Deploy Faction"] = plr:GetAttribute("DeployFaction") or "civ";
                ["Hotbar"] = getHotbar();
                ["Health"] = health or "unknown";
                ["Position"] = pos or "unknown";
                ["Holding"] = holding or "unknown";
            };

            local text = "player info -\n";
            for idx, val in plr_data do
                --if val == nil then
                    --[[if not LPH_OBFUSCATED then
                        val = "sum bs??";
                    else
                        val = "unknown";
                    end;]]

                --end;
                if val == nil then
                    val = "unknown";
                end;

                text = text .. idx .. ": " .. tostring(val) .. "\n";
            end;

            plrinfo:SetText(text);
        end;


        plrpicker = Sections.plr_picker:Dropdown({
            Name = "player";
            Flag = "plrinfopickerplr";
            Default = "";
            Items = {};
            Multi = false;
            Callback = function(v)
                if v == "" or v == nil then 
                    plrinfo:SetText("player info -\nselect a player first");
                    return;
                end;
                currentPlayer = v;
                updateplrinfoshitty(currentPlayer);
            end;
        });
        
        plrinfo = Sections.plr_info:Label({Name = "select a player first"});
        local plrlist = {};
        for index, val in Players:GetPlayers() do
            --plrpicker:Add(val.Name);
            table.insert(plrlist, val.Name);
        end;
        plrpicker:Refresh(plrlist);
        Players.PlayerAdded:Connect(function(plr)
            table.insert(plrlist, plr.Name);
            plrpicker:Refresh(plrlist);
        end);
        Players.PlayerRemoving:Connect(function(plr)
            if table.find(plrlist, plr.Name) then
                table.remove(plrlist, table.find(plrlist, plr.Name));
                plrpicker:Refresh(plrlist);
            end;
        end);
    
    end)()



    Window:InitWindow()
end
