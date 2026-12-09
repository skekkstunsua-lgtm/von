
--!strict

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

type entry = {
    attachment: Attachment,
    gui: BillboardGui,
    marker: ImageLabel,
    number: TextLabel,
    origin: Vector3,
    born: number,
    active: boolean,
};

local module = {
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

local RunService = game:GetService("RunService");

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

    writefile(JsonPath, game:GetService("HttpService"):JSONEncode({
        name = "ProggyClean",
        faces = {
            { name = "Regular", weight = 400, style = "normal", assetId = getcustomasset(TtfPath) },
        },
    }))

    return Font.new(getcustomasset(JsonPath), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end

local font: Font = LoadFont();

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

function module.show(position: Vector3, text: string?, headshot: boolean)
    local settings = module.settings;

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

function module.clear()
    for index = #c_Active, 1, -1 do
        local item = c_Active[index];

        table.remove(c_Active, index);
        release(item);
    end;
end

function module.unload()
    module.clear();

    for _, item in c_Pool do
        item.attachment:Destroy();
    end;

    table.clear(c_Pool);
end

local function step()
    if #c_Active == 0 then
        return;
    end;

    local settings = module.settings;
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
