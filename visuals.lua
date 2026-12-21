--!strict

export type instanceTable = { [string]: Instance };

export type adornSettings = {
    enabled: boolean,
    Color3: Color3,
    Transparency: number,
    AlwaysOnTop: boolean,
    Shading: Enum.AdornShading,
    padding: number,
    distance: number,
};

export type backtrackSettings = {
    enabled: boolean,
    Color3: Color3,
    Transparency: number,
    AlwaysOnTop: boolean,
    Shading: Enum.AdornShading,
    padding: number,
    distance: number,
    tick: number,
    maxOffset: number,
    minOffset: number,
};

export type predictionSettings = {
    enabled: boolean,
    Color3: Color3,
    Transparency: number,
    AlwaysOnTop: boolean,
    Shading: Enum.AdornShading,
    padding: number,
    distance: number,
    time: number,
    useReceiveAge: boolean,
    maxOffset: number,
    minOffset: number,
};

export type highlightSettings = {
    enabled: boolean,
    FillColor: Color3,
    FillTransparency: number,
    OutlineColor: Color3,
    OutlineTransparency: number,
    DepthMode: Enum.HighlightDepthMode,
    distance: number,
};

export type chamKind = "bha" | "backtrack" | "prediction" | "hl";

export type gameName = "armo" | "infected lands" | "vast" | "undefined";

export type markerSettings = {
    enabled: boolean,
    marker: boolean,
    numbers: boolean,
    lifetime: number,
    rise: number,
    size: number,
    distance: number,
    color: Color3,
    headshotColor: Color3,
};

type offsetState = {
    offset: Vector3,
    valid: boolean,
};

type entityData = {
    char: Model,
    root: BasePart?,
    cons: { RBXScriptConnection },
    bha: { [BasePart]: BoxHandleAdornment },
    backtrack: { [BasePart]: BoxHandleAdornment },
    prediction: { [BasePart]: BoxHandleAdornment },
    hl: Highlight?,
    offsets: { [string]: offsetState },
};

type connectionBag = { [any]: RBXScriptConnection };

type entry = {
    attachment: Attachment,
    gui: BillboardGui,
    marker: ImageLabel,
    number: TextLabel,
    origin: Vector3,
    born: number,
    active: boolean,
};

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local LocalPlayer = Players.LocalPlayer :: Player;

local module = {
    World = {
        connections = {} :: { [string]: RBXScriptConnection };
        oldvalues = {} :: { [string]: any };
        hasold = {} :: { [string]: boolean };
        settings = {} :: { [string]: any };
        instTable = {} :: instanceTable;
    };
    Chams = {
        rconnection = {
            playeraddedcons = {} :: connectionBag;
            playerremovingcons = {} :: connectionBag;
            charaddedcons = {} :: connectionBag;
            charremovingcons = {} :: connectionBag;
        };
        settings = {
            bha = {
                enabled = false;
                Color3 = Color3.new(1, 1, 1);
                Transparency = 0;
                AlwaysOnTop = true;
                Shading = Enum.AdornShading.XRayShaded;
                padding = 0.01;
                distance = 500;
            } :: adornSettings;
            backtrack = {
                enabled = false;
                Color3 = Color3.fromRGB(255, 126, 192);
                Transparency = 0.35;
                AlwaysOnTop = true;
                Shading = Enum.AdornShading.XRayShaded;
                padding = 0.01;
                distance = 500;
                tick = 0.2;
                maxOffset = 7;
                minOffset = 0.01;
            } :: backtrackSettings;
            prediction = {
                enabled = false;
                Color3 = Color3.fromRGB(126, 255, 162);
                Transparency = 0.35;
                AlwaysOnTop = true;
                Shading = Enum.AdornShading.XRayShaded;
                padding = 0.01;
                distance = 500;
                time = 0;
                useReceiveAge = false;
                maxOffset = 25;
                minOffset = 0.01;
            } :: predictionSettings;
            hl = {
                enabled = false;
                FillColor = Color3.fromRGB(126, 192, 255);
                FillTransparency = 0.65;
                OutlineColor = Color3.new(1, 1, 1);
                OutlineTransparency = 0;
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                distance = 500;
            } :: highlightSettings;
            gameName = "undefined" :: gameName;
        };
    };
    Hitmarker = {
        settings = {
            enabled = false;
            marker = true;
            numbers = true;
            lifetime = 0.8;
            rise = 4;
            size = 18;
            distance = 600;
            color = Color3.fromRGB(255, 255, 255);
            headshotColor = Color3.fromRGB(255, 96, 96);
        } :: markerSettings;
    };
};

local gameName: gameName = "undefined"
if game.PlaceId == 87257407887054 then
    gameName = "armo"
elseif game.PlaceId == 122789100578830 then
    gameName = "infected lands"
elseif game.GameId == 10777902230 then
    gameName = "vast"
end
module.Chams.settings.gameName = gameName

local allowed: { [string]: boolean } = {}
for _, n in {
    "Head", "Left Arm", "Left Leg", "Right Arm", "Right Leg", "Torso",
    "UpperTorso", "LowerTorso",
    "LeftUpperArm", "LeftLowerArm", "LeftHand",
    "RightUpperArm", "RightLowerArm", "RightHand",
    "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
    "RightUpperLeg", "RightLowerLeg", "RightFoot",
} do
    allowed[n] = true
end
module.Chams.allowedparts = allowed

local Entities
if gameName == "armo" then
    Entities = workspace :: Instance
elseif gameName == "infected lands" then
    Entities = workspace:WaitForChild("Players") or workspace
elseif gameName == "vast" then
    Entities = workspace :: Instance
else
    Entities = workspace :: Instance
end

local notProps: { [string]: boolean } = {
    enabled = true;
    padding = true;
    distance = true;
    tick = true;
    time = true;
    useReceiveAge = true;
    maxOffset = true;
    minOffset = true;
};

do
    local probe = Instance.new("BoxHandleAdornment");
    local ok = pcall(function()
        probe.Shading = Enum.AdornShading.XRayShaded;
    end);
    probe:Destroy();

    if not ok then
        notProps.Shading = true;
    end;
end;

module.Chams.shadingSupported = not notProps.Shading;

local function differs(a: any, b: any): boolean
    if typeof(a) == "number" and typeof(b) == "number" then
        return math.abs(a - b) > 1e-4;
    end;
    return a ~= b;
end;

local adornNames: { [string]: string } = {
    bha = "bha_cham";
    backtrack = "bt_cham";
    prediction = "pd_cham";
    hl = "hl_cham";
};

local offsetKinds: { [string]: boolean } = {
    backtrack = true;
    prediction = true;
};

local adornKinds: { string } = { "bha", "backtrack", "prediction" };

local c_Cache = {
    hl = {} :: { [any]: Instance };
};

local c_Players: { [string]: entityData } = {};

local c_Applied: { [string]: boolean } = {
    bha = false;
    backtrack = false;
    prediction = false;
    hl = false;
};

local c_Pool: { entry } = {};
local c_Active: { entry } = {};
local c_Limit = 48;

local anchor = workspace.Terrain;

local function LoadFont(): Font
    local Folder = "Vergil/Assets"
    local TtfPath = Folder .. "/ProggyClean.ttf"
    local JsonPath = Folder .. "/ProggyClean.json"

    if not isfolder("Vergil") then
        makefolder("Vergil")
    end

    if not isfolder(Folder) then
        makefolder(Folder)
    end

    if not isfile(TtfPath) then
        writefile(TtfPath, game:HttpGet("https://github.com/bluescan/proggyfonts/raw/master/ProggyOriginal/ProggyClean.ttf"))
    end

    writefile(JsonPath, HttpService:JSONEncode({
        name = "ProggyClean",
        faces = {
            { name = "Regular", weight = 400, style = "normal", assetId = getcustomasset(TtfPath) },
        },
    }))

    return Font.new(getcustomasset(JsonPath), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end

local font: Font = LoadFont();

function module.World.SetInstanceTable(tbl: instanceTable)
    module.World.instTable = tbl;
end;

local function applyWorld(obj: Instance, prop: string, k: string)
    local t = module.World.settings[k];
    if t ~= nil and differs((obj :: any)[prop], t) then
        (obj :: any)[prop] = t;
    end;
end;

local function enableConnection(inst: string, prop: string)
    local obj = module.World.instTable[inst];
    if not obj then
        return;
    end;

    local k = inst .. prop;
    local conn = module.World.connections[k];

    if conn then
        conn:Disconnect();
    end;

    if not module.World.hasold[k] then
        module.World.oldvalues[k] = (obj :: any)[prop];
        module.World.hasold[k] = true;
    end;

    module.World.connections[k] = obj:GetPropertyChangedSignal(prop):Connect(function()
        applyWorld(obj, prop, k);
    end);
    applyWorld(obj, prop, k);
end;

local function disableConnection(inst: string, prop: string)
    local obj = module.World.instTable[inst];
    if not obj then
        return;
    end;

    local k = inst .. prop;
    local conn = module.World.connections[k];

    if conn then
        conn:Disconnect();
        module.World.connections[k] = nil;
    end;

    if module.World.hasold[k] then
        pcall(function()
            (obj :: any)[prop] = module.World.oldvalues[k];
        end);
        module.World.oldvalues[k] = nil;
        module.World.hasold[k] = nil;
    end;
end;

function module.World.SetConnection(inst: string, prop: string, toggle: boolean)
    if toggle then
        enableConnection(inst, prop);
    elseif toggle == false then
        disableConnection(inst, prop);
    end;
end;

function module.World.SetSetting(inst: string, prop: string, value: any)
    if inst and prop and value ~= nil then
        local k = inst .. prop;
        module.World.settings[k] = value;
        local obj = module.World.instTable[inst];
        if module.World.connections[k] and obj then
            applyWorld(obj, prop, k);
        end;
    end;
end;

local function applyProps(inst: Instance, props: { [string]: any })
    for prop, val in props do
        if notProps[prop] then continue; end;
        if (inst :: any)[prop] ~= val then
            (inst :: any)[prop] = val;
        end;
    end;
end;

local function addAdorn(data: entityData, kind: string, part: BasePart)
    local store = (data :: any)[kind] :: { [BasePart]: BoxHandleAdornment };
    if store[part] then return; end;

    local name = adornNames[kind];
    local old = part:FindFirstChild(name);
    if old then old:Destroy(); end;

    local settings = (module.Chams.settings :: any)[kind] :: adornSettings;
    local bhaInst = Instance.new("BoxHandleAdornment");
    bhaInst.Name = name;
    applyProps(bhaInst, settings :: any);
    bhaInst.Adornee = part;
    bhaInst.Size = part.Size + Vector3.one * settings.padding;
    bhaInst.Visible = false;
    bhaInst.Parent = part;
    store[part] = bhaInst;
end;

local function removeAdorn(data: entityData, kind: string, part: BasePart)
    local store = (data :: any)[kind] :: { [BasePart]: BoxHandleAdornment };
    local inst = store[part];
    if inst then
        store[part] = nil;
        inst:Destroy();
    end;
end;

local function clearAdorns(data: entityData, kind: string)
    local store = (data :: any)[kind] :: { [BasePart]: BoxHandleAdornment };
    for _, inst in store do
        inst:Destroy();
    end;
    table.clear(store);
end;

local function clearHL(data: entityData)
    local inst = data.hl;
    if inst then
        data.hl = nil;
        c_Cache.hl[inst] = nil;
        inst:Destroy();
    end;
end;

local function isRigPart(data: entityData, inst: Instance): boolean
    return inst:IsA("BasePart") and inst.Parent == data.char and allowed[inst.Name] == true;
end;

local function checkInst(data: entityData, inst: Instance)
    if not isRigPart(data, inst) then return; end;

    for _, kind in adornKinds do
        if ((module.Chams.settings :: any)[kind] :: adornSettings).enabled then
            addAdorn(data, kind, inst :: BasePart);
        end;
    end;
end;

local function scanChar(data: entityData, kind: string)
    for _, inst in data.char:GetChildren() do
        if isRigPart(data, inst) then
            addAdorn(data, kind, inst :: BasePart);
        end;
    end;
end;

local function detach(name: string)
    local data = c_Players[name];
    if not data then return; end;

    c_Players[name] = nil;
    for _, con in data.cons do
        con:Disconnect();
    end;
    for _, kind in adornKinds do
        clearAdorns(data, kind);
    end;
    clearHL(data);
end;

local function attach(char: Model)
    detach(char.Name);
    if char.Name == LocalPlayer.Name then return; end;

    local data: entityData = {
        char = char;
        root = char:FindFirstChild("HumanoidRootPart") :: BasePart?;
        cons = {};
        bha = {};
        backtrack = {};
        prediction = {};
        hl = nil;
        offsets = {
            backtrack = { offset = Vector3.zero; valid = false; };
            prediction = { offset = Vector3.zero; valid = false; };
        };
    };
    c_Players[char.Name] = data;

    table.insert(data.cons, char.DescendantAdded:Connect(function(inst)
        if inst.Name == "HumanoidRootPart" and inst:IsA("BasePart") then
            data.root = inst;
        end;
        checkInst(data, inst);
    end));
    table.insert(data.cons, char.DescendantRemoving:Connect(function(inst)
        if inst == data.root then
            data.root = nil;
        end;
        if inst:IsA("BasePart") then
            for _, kind in adornKinds do
                removeAdorn(data, kind, inst);
            end;
        end;
    end));

    for _, kind in adornKinds do
        if ((module.Chams.settings :: any)[kind] :: adornSettings).enabled then
            scanChar(data, kind);
        end;
    end;
end;

local function inRange(data: entityData, distance: number): boolean
    local root = data.root;
    if not root then return false; end;

    local camera = workspace.CurrentCamera;
    if not camera then return false; end;

    local offset = root.Position - camera.CFrame.Position;
    return offset:Dot(offset) <= distance * distance;
end;

local function solveOffset(data: entityData, kind: string): offsetState
    local state = data.offsets[kind];
    local root = data.root;

    state.valid = false;
    state.offset = Vector3.zero;

    if not root then return state; end;

    local velocity = root.AssemblyLinearVelocity;
    local offset: Vector3;
    local limit: number;
    local floor: number;

    if kind == "prediction" then
        local settings = module.Chams.settings.prediction;
        local span = settings.time;

        if settings.useReceiveAge then
            span += root.ReceiveAge;
        end;

        offset = velocity * math.max(span, 0);
        limit = settings.maxOffset;
        floor = settings.minOffset;
    else
        local settings = module.Chams.settings.backtrack;

        offset = -velocity * math.clamp(settings.tick, 0, 0.25);
        limit = settings.maxOffset;
        floor = settings.minOffset;
    end;

    local magnitude = offset.Magnitude;

    if magnitude > limit then
        offset = offset.Unit * limit;
        magnitude = limit;
    end;

    if magnitude <= floor then return state; end;

    state.offset = offset;
    state.valid = true;

    return state;
end;

local function updateAdorns(kind: string)
    local settings = (module.Chams.settings :: any)[kind] :: adornSettings;

    if not settings.enabled then
        if c_Applied[kind] then
            c_Applied[kind] = false;
            module.Chams.clear(kind :: chamKind);
        end;
        return;
    end;

    if not c_Applied[kind] then
        c_Applied[kind] = true;
        for _, data in c_Players do
            scanChar(data, kind);
        end;
    end;

    local padding = Vector3.one * settings.padding;
    local offsetKind = offsetKinds[kind] == true;

    for _, data in c_Players do
        local show = inRange(data, settings.distance);
        local offset = Vector3.zero;

        if offsetKind then
            if show then
                local state = solveOffset(data, kind);
                show = state.valid;
                offset = state.offset;
            else
                show = false;
            end;
        end;

        local store = (data :: any)[kind] :: { [BasePart]: BoxHandleAdornment };

        for part, inst in store do
            if not inst.Parent then
                store[part] = nil;
                continue;
            end;

            if not show then
                if inst.Visible then
                    inst.Visible = false;
                end;
                continue;
            end;

            applyProps(inst, settings :: any);

            local size = part.Size + padding;
            if inst.Size ~= size then
                inst.Size = size;
            end;

            if offsetKind then
                inst.CFrame = CFrame.new(part.CFrame:VectorToObjectSpace(offset));
            end;

            if not inst.Visible then
                inst.Visible = true;
            end;
        end;
    end;
end;

local function updateHL()
    local settings = module.Chams.settings.hl;

    if not settings.enabled then
        if c_Applied.hl then
            c_Applied.hl = false;
            module.Chams.clear("hl");
        end;
        return;
    end;

    c_Applied.hl = true;

    for _, data in c_Players do
        if not inRange(data, settings.distance) then
            clearHL(data);
            continue;
        end;

        local existing = data.hl;

        if existing and existing.Parent then
            applyProps(existing, settings :: any);
            continue;
        end;

        if existing then
            clearHL(data);
        end;

        local inst = Instance.new("Highlight");
        inst.Name = adornNames.hl;
        inst.Adornee = data.char;
        applyProps(inst, settings :: any);
        inst.Parent = data.char;
        data.hl = inst;
        c_Cache.hl[inst] = inst;
    end;
end;

function module.Chams.update(kind: chamKind?)
    if not kind then
        for _, v in adornKinds do
            updateAdorns(v);
        end;
        updateHL();
        return;
    end;
    if kind == "hl" then
        updateHL();
    else
        updateAdorns(kind);
    end;
end;

function module.Chams.clear(kind: chamKind)
    if kind ~= "hl" then
        for _, data in c_Players do
            clearAdorns(data, kind);
        end;
        return;
    end;

    for _, data in c_Players do
        clearHL(data);
    end;

    for _, v in c_Cache.hl do
        v:Destroy();
    end;
    table.clear(c_Cache.hl);
end;

local function readOffset(name: string, kind: chamKind): Vector3?
    local data = c_Players[name];
    if not data then return nil; end;

    local state = solveOffset(data, kind);
    if not state.valid then return nil; end;

    return state.offset;
end;

function module.Chams.getRewind(name: string): Vector3?
    return readOffset(name, "backtrack");
end;

function module.Chams.getPrediction(name: string): Vector3?
    return readOffset(name, "prediction");
end;

function module.Chams.resolve(name: string): Model?
    local data = c_Players[name];
    return data and data.char or nil;
end;

local function hookEntity(inst: Instance)
    if inst:IsA("Model") then
        task.wait(0.1);
        for _, plrInst in Players:GetPlayers() do
            if plrInst.Name == inst.Name then
                attach(inst);
                break;
            end;
            continue;
        end;
    end;
end;

local function unhookEntity(inst: Instance)
    detach(inst.Name);
end;

do
    for _, inst in Entities:GetChildren() do
        hookEntity(inst);
    end;
    module.Chams.rconnection.playeraddedcons[1] = Entities.ChildAdded:Connect(hookEntity);
    module.Chams.rconnection.playerremovingcons[1] = Entities.ChildRemoved:Connect(unhookEntity);
end

local function build(): entry
    local attachment = Instance.new("Attachment");
    attachment.Name = "hm_anchor";
    attachment.Visible = false;
    attachment.Parent = anchor;

    local gui = Instance.new("BillboardGui");
    gui.Name = "hm_gui";
    gui.Adornee = attachment;
    gui.AlwaysOnTop = true;
    gui.LightInfluence = 0;
    gui.Size = UDim2.fromOffset(140, 40);
    gui.Enabled = false;
    gui.Parent = attachment;

    local marker = Instance.new("ImageLabel");
    marker.Name = "hm_marker";
    marker.BackgroundTransparency = 1;
    marker.AnchorPoint = Vector2.new(0.5, 0.5);
    marker.Position = UDim2.new(0.5, 0, 0.5, -8);
    marker.Size = UDim2.fromOffset(24, 24);
    marker.Image = "rbxassetid://9563789443";
    marker.ImageColor3 = Color3.new(1, 1, 1);
    marker.ImageTransparency = 0;
    marker.ScaleType = Enum.ScaleType.Fit;
    marker.Parent = gui;

    local number = Instance.new("TextLabel");
    number.Name = "hm_number";
    number.BackgroundTransparency = 1;
    number.AnchorPoint = Vector2.new(0.5, 0);
    number.Size = UDim2.new(1, 0, 0, 20);
    number.Position = UDim2.new(0.5, 0, 0.5, 7);
    number.FontFace = font;
    number.Text = "";
    number.TextSize = 18;
    number.TextStrokeTransparency = 0;
    number.TextXAlignment = Enum.TextXAlignment.Center;
    number.Parent = gui;

    return {
        attachment = attachment;
        gui = gui;
        marker = marker;
        number = number;
        origin = Vector3.zero;
        born = 0;
        active = false;
    };
end

local function release(item: entry)
    item.active = false;
    item.gui.Enabled = false;
    table.insert(c_Pool, item);
end

local function acquire(): entry
    local item = table.remove(c_Pool);

    if item then
        return item;
    end

    if #c_Active >= c_Limit then
        local oldest = table.remove(c_Active, 1);

        if oldest then
            oldest.active = false;
            oldest.gui.Enabled = false;

            return oldest;
        end;
    end;

    return build();
end

function module.Hitmarker.show(position: Vector3, text: string?, headshot: boolean)
    local settings = module.Hitmarker.settings;

    if not settings.enabled then
        return;
    end;

    local camera = workspace.CurrentCamera;

    if camera then
        local offset = position - camera.CFrame.Position;

        if offset:Dot(offset) > settings.distance * settings.distance then
            return;
        end;
    end;

    local item = acquire();
    local tint = headshot and settings.headshotColor or settings.color;

    item.origin = position;
    item.born = os.clock();
    item.active = true;

    item.attachment.WorldPosition = position;

    item.marker.Visible = settings.marker;
    item.marker.ImageColor3 = tint;
    item.marker.ImageTransparency = 0;
    item.marker.Size = UDim2.fromOffset(settings.size + 6, settings.size + 6);

    item.number.Visible = settings.numbers and text ~= nil;
    item.number.Text = text or "";
    item.number.TextColor3 = tint;
    item.number.TextSize = settings.size;
    item.number.TextTransparency = 0;
    item.number.TextStrokeTransparency = 0;

    item.gui.Size = UDim2.fromOffset(140, settings.size * 2 + 12);
    item.gui.MaxDistance = settings.distance;
    item.gui.Enabled = true;

    table.insert(c_Active, item);
end

function module.Hitmarker.clear()
    for index = #c_Active, 1, -1 do
        local item = c_Active[index];

        table.remove(c_Active, index);
        release(item);
    end;
end

function module.Hitmarker.unload()
    module.Hitmarker.clear();

    for _, item in c_Pool do
        item.attachment:Destroy();
    end;

    table.clear(c_Pool);
end

function module.Hitmarker.CreateTracer(origin, direction, data) 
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
end 

local function step()
    if #c_Active == 0 then
        return;
    end;

    local settings = module.Hitmarker.settings;
    local now = os.clock();
    local lifetime = math.max(settings.lifetime, 0.05);

    for index = #c_Active, 1, -1 do
        local item = c_Active[index];
        local alpha = (now - item.born) / lifetime;

        if alpha >= 1 or not item.active then
            table.remove(c_Active, index);
            release(item);
            continue;
        end;

        local fade = alpha * alpha;

        item.attachment.WorldPosition = item.origin + Vector3.yAxis * (settings.rise * alpha);
        item.marker.ImageTransparency = fade;
        item.number.TextTransparency = fade;
        item.number.TextStrokeTransparency = fade;
    end;
end

RunService.RenderStepped:Connect(step);

return module;
