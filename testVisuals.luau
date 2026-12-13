--!strict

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

type offsetState = {
    offset: Vector3,
    valid: boolean,
};

export type gameName = "armo" | "infected lands" | "undefined";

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

local module = {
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
if game.PlaceId == 87257407887054 then
    module.settings.gameName = "armo";
elseif game.PlaceId == 122789100578830 then
    module.settings.gameName = "infected lands";
end;

local allowed: { [string]: boolean } = {}
for _, n in {
    "Head", "Left Arm", "Left Leg", "Right Arm", "Right Leg", "Torso", -- ARMO
    "UpperTorso", "LowerTorso", -- infectedlands extra shits
    "LeftUpperArm", "LeftLowerArm", "LeftHand",
    "RightUpperArm", "RightLowerArm", "RightHand",
    "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
    "RightUpperLeg", "RightLowerLeg", "RightFoot",
} do
    allowed[n] = true
end
module.allowedparts = allowed;
local Players = game:GetService("Players");
local LocalPlayer = Players.LocalPlayer :: Player;

local Entities;
if module.settings.gameName == "armo" then
    Entities = workspace :: Instance;
elseif module.settings.gameName == "infected lands" then
    Entities = workspace:WaitForChild("Players") :: Instance;
end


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

module.shadingSupported = not notProps.Shading;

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

    local settings = (module.settings :: any)[kind] :: adornSettings;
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

local adornKinds: { string } = { "bha", "backtrack", "prediction" };

local function checkInst(data: entityData, inst: Instance)
    if not isRigPart(data, inst) then return; end;

    for _, kind in adornKinds do
        if ((module.settings :: any)[kind] :: adornSettings).enabled then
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
        if ((module.settings :: any)[kind] :: adornSettings).enabled then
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
        local settings = module.settings.prediction;
        local span = settings.time;

        if settings.useReceiveAge then
            span += root.ReceiveAge;
        end;

        offset = velocity * math.max(span, 0);
        limit = settings.maxOffset;
        floor = settings.minOffset;
    else
        local settings = module.settings.backtrack;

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
    local settings = (module.settings :: any)[kind] :: adornSettings;

    if not settings.enabled then
        if c_Applied[kind] then
            c_Applied[kind] = false;
            module.clear(kind :: chamKind);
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
    local settings = module.settings.hl;

    if not settings.enabled then
        if c_Applied.hl then
            c_Applied.hl = false;
            module.clear("hl");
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

function module.update(kind: chamKind?)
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

function module.clear(kind: chamKind)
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

function module.getRewind(name: string): Vector3?
    return readOffset(name, "backtrack");
end;

function module.getPrediction(name: string): Vector3?
    return readOffset(name, "prediction");
end;

function module.resolve(name: string): Model?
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
    module.rconnection.playeraddedcons[1] = Entities.ChildAdded:Connect(hookEntity);
    module.rconnection.playerremovingcons[1] = Entities.ChildRemoved:Connect(unhookEntity);
end


return module;
