local module = {
    rconnection = {
        playeraddedcons = {};
        playerremovingcons = {};
        charaddedcons = {};
        charremovingcons = {};

    }; -- nil | RBXScriptConnection
    settings = {
        bha = {
            enabled = false;
            Color3 = Color3.new(1, 1, 1);
            Transparency = 0;
            AlwaysOnTop = true;
        }; -- key prop -> value;
        hl = {
            enabled = false;
        }; -- key prop -> value;
    };
};

local allowed = {}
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
local LocalPlayer = Players.LocalPlayer;

local c_Cache = {
    hl = {};
};

local c_Players = {}; -- key : Player -> { char, cons, bha = { part -> BoxHandleAdornment } }

local function applyProps(inst, props)
    for prop, val in props do
        if prop == "enabled" then continue; end;
        if inst[prop] ~= val then
            inst[prop] = val;
        end;
    end;
end;

local function addBHA(data, part)
    if data.bha[part] then return; end;

    local old = part:FindFirstChild("bha_cham");
    if old then old:Destroy(); end;

    local bhaInst = Instance.new("BoxHandleAdornment");
    bhaInst.Name = "bha_cham";
    applyProps(bhaInst, module.settings.bha);
    bhaInst.Adornee = part;
    bhaInst.Size = part.Size + Vector3.new(0.01, 0.01, 0.01);
    bhaInst.Parent = part;
    data.bha[part] = bhaInst;
end;

local function removeBHA(data, part)
    local inst = data.bha[part];
    if inst then
        data.bha[part] = nil;
        inst:Destroy();
    end;
end;

local function checkInst(data, inst)
    if not module.settings.bha.enabled then return; end;
    if inst:IsA("BasePart") and allowed[inst.Name] then
        addBHA(data, inst);
    end;
end;

local function scanChar(data)
    for _, inst in data.char:GetDescendants() do
        checkInst(data, inst);
    end;
end;

local function clearBHA(data)
    for part, inst in data.bha do
        inst:Destroy();
    end;
    table.clear(data.bha);
end;

local function detach(plr)
    local data = c_Players[plr];
    if not data then return; end;

    c_Players[plr] = nil;
    for _, con in data.cons do
        con:Disconnect();
    end;
    clearBHA(data);
end;

local function attach(plr, char)
    detach(plr);
    if not char then return; end;

    local data = { char = char; cons = {}; bha = {}; };
    c_Players[plr] = data;

    table.insert(data.cons, char.DescendantAdded:Connect(function(inst)
        checkInst(data, inst);
    end));
    table.insert(data.cons, char.DescendantRemoving:Connect(function(inst)
        removeBHA(data, inst);
    end));

    scanChar(data);
end;

local function doHL(char)

end;

local function updateBHA()
    if not module.settings.bha.enabled then
        module.clear("bha");
        return;
    end;

    for plr, data in c_Players do
        scanChar(data);
        for part, inst in data.bha do
            if inst.Parent then
                applyProps(inst, module.settings.bha);
            else
                data.bha[part] = nil;
            end;
        end;
    end;
end;

local function updateHL()
    if not module.settings.hl.enabled then
        module.clear("hl");
        return;
    end;
end;


function module.update(kind: nil | "bha" | "hl")
    if not kind then
        updateBHA();
        updateHL();
    end;
    if kind == "bha" then
        updateBHA();
    elseif kind == "hl" then
        updateHL();
    end;
end;

function module.clear(kind: "bha" | "hl")
    if kind == "bha" then
        for _, data in c_Players do
            clearBHA(data);
        end;
        return;
    end;

    for _, v in c_Cache[kind] do
        v:Destroy();
    end;
    table.clear(c_Cache[kind]);
end;

local function hookPlayer(plr)
    if plr == LocalPlayer then return; end;

    module.rconnection.charaddedcons[plr.Name] = plr.CharacterAdded:Connect(function(char)
        attach(plr, char);
    end);
    module.rconnection.charremovingcons[plr.Name] = plr.CharacterRemoving:Connect(function()
        detach(plr);
    end);

    if plr.Character then
        attach(plr, plr.Character);
    end;
end;

local function unhookPlayer(plr)
    for _, key in { "charaddedcons", "charremovingcons" } do
        local con = module.rconnection[key][plr.Name];
        if con then
            con:Disconnect();
            module.rconnection[key][plr.Name] = nil;
        end;
    end;
    detach(plr);
end;

do
    for _, plr in Players:GetPlayers() do
        hookPlayer(plr);
    end;
    module.rconnection.playerremovingcons[1] = Players.PlayerRemoving:Connect(unhookPlayer);
    module.rconnection.playeraddedcons[1] = Players.PlayerAdded:Connect(hookPlayer);
end


return module;
