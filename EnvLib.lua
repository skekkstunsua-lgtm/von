local Environment = {}

repeat task.wait() until game and game.Players and game.Players.LocalPlayer 

local UserInputService = game:GetService('UserInputService')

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

function Environment.Kick(...)
    game.Players.LocalPlayer:Kick("Contact a developer ", ...)

    return task.wait(99e9) 
end 

function Environment.CheckExecutor()
    local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled 

    if IsMobile then 
        Environment.Kick("Mobile is not spuported.")
        
        return 
    end 

    for i, v in next, ExecFunctions do 
        if type(v) ~= 'function' then 
            Environment.Kick("Shit executor")
        end 
    end 
end 
local oldFunc = filtergc
function Environment.filtergc(Type, Filters, First, ...)
    --if type(filtergc) == 'function' then 
    --    return filtergc(Type, Filters, First, ...)
    if type(oldFunc) == "function" then
        return oldFunc(Type, Filters, First, ...)
    end 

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
end 

return Environment 
