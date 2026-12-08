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

export type highlightSettings = {
    enabled: boolean,
    FillColor: Color3,
    FillTransparency: number,
    OutlineColor: Color3,
    OutlineTransparency: number,
    DepthMode: Enum.HighlightDepthMode,
    distance: number,
};

export type chamKind = "bha" | "backtrack" | "hl";

type entityData = {
    char: Model,
    root: BasePart?,
    cons: { RBXScriptConnection },
    bha: { [BasePart]: BoxHandleAdornment },
    backtrack: { [BasePart]: BoxHandleAdornment },
    hl: Highlight?,
    offset: Vector3,
    rewound: boolean,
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
        hl = {
            enabled = false;
            FillColor = Color3.fromRGB(126, 192, 255);
            FillTransparency = 0.65;
            OutlineColor = Color3.new(1, 1, 1);
            OutlineTransparency = 0;
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
            distance = 500;
        } :: highlightSettings;
    };
};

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
module.allowedparts = allowed;
local Players = game:GetService("Players");
local LocalPlayer = Players.LocalPlayer :: Player;
local Entities = workspace:WaitForChild("Players") :: Instance;

local c_Cache = {
    hl = {} :: { [any]: Instance };
};

local c_Players: { [string]: entityData } = {};

local c_Applied: { [string]: boolean } = {
    bha = false;
    backtrack = false;
    hl = false;
};

local notProps: { [string]: boolean } = {
    enabled = true;
    padding = true;
    distance = true;
    tick = true;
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
    hl = "hl_cham";
};

local function applyProps(inst: Instance, props: { [string]: any })
    for prop, val in props do
        if notProps[prop] then continue; end;
        if (inst :: any)[prop] ~= val then
            (inst :: any)[prop] = val;
        end;
    end;
end;

local function addAdorn(data: entityData, kind: chamKind, part: BasePart)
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

local function removeAdorn(data: entityData, kind: chamKind, part: BasePart)
    local store = (data :: any)[kind] :: { [BasePart]: BoxHandleAdornment };
    local inst = store[part];
    if inst then
        store[part] = nil;
        inst:Destroy();
    end;
end;

local function clearAdorns(data: entityData, kind: chamKind)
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

    if module.settings.bha.enabled then
        addAdorn(data, "bha", inst :: BasePart);
    end;
    if module.settings.backtrack.enabled then
        addAdorn(data, "backtrack", inst :: BasePart);
    end;
end;

local function scanChar(data: entityData, kind: chamKind)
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
    clearAdorns(data, "bha");
    clearAdorns(data, "backtrack");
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
        hl = nil;
        offset = Vector3.zero;
        rewound = false;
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
            removeAdorn(data, "bha", inst);
            removeAdorn(data, "backtrack", inst);
        end;
    end));

    if module.settings.bha.enabled then
        scanChar(data, "bha");
    end;
    if module.settings.backtrack.enabled then
        scanChar(data, "backtrack");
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

local function solveRewind(data: entityData)
    local settings = module.settings.backtrack;
    local root = data.root;

    data.rewound = false;
    data.offset = Vector3.zero;

    if not root then return; end;

    local offset = -root.AssemblyLinearVelocity * math.clamp(settings.tick, 0, 0.25);
    local magnitude = offset.Magnitude;

    if magnitude > settings.maxOffset then
        offset = offset.Unit * settings.maxOffset;
        magnitude = settings.maxOffset;
    end;

    if magnitude <= settings.minOffset then return; end;

    data.offset = offset;
    data.rewound = true;
end;

local function updateAdorns(kind: chamKind)
    local settings = (module.settings :: any)[kind] :: adornSettings;

    if not settings.enabled then
        if c_Applied[kind] then
            c_Applied[kind] = false;
            module.clear(kind);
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
    local backtrack = kind == "backtrack";

    for _, data in c_Players do
        local show = inRange(data, settings.distance);

        if backtrack then
            if show then
                solveRewind(data);
            end;
            show = show and data.rewound;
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

            if backtrack then
                inst.CFrame = CFrame.new(part.CFrame:VectorToObjectSpace(data.offset));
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
        updateAdorns("bha");
        updateAdorns("backtrack");
        updateHL();
        return;
    end;
    if kind == "bha" or kind == "backtrack" then
        updateAdorns(kind);
    elseif kind == "hl" then
        updateHL();
    end;
end;

function module.clear(kind: chamKind)
    if kind == "bha" or kind == "backtrack" then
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

function module.getRewind(name: string): Vector3?
    local data = c_Players[name];
    if not data then return nil; end;

    solveRewind(data);
    if not data.rewound then return nil; end;

    return data.offset;
end;

function module.resolve(name: string): Model?
    local data = c_Players[name];
    return data and data.char or nil;
end;

local function hookEntity(inst: Instance)
    if inst:IsA("Model") then
        attach(inst);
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
