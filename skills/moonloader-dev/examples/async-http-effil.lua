script_name('Async HTTP Effil Example')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')
local effil = require('effil')

local function asyncHttpRequest(method, url, args, resolve, reject)
    local runner = effil.thread(function(reqMethod, reqUrl, reqArgs)
        local requests = require('requests')
        local ok, response = pcall(requests.request, reqMethod, reqUrl, reqArgs)
        if ok then
            response.json, response.xml = nil, nil
            return true, response
        end
        return false, response
    end)(method, url, args)

    resolve = resolve or function() end
    reject = reject or function() end

    lua_thread.create(function()
        while true do
            local status, err = runner:status()
            if err then
                return reject(err)
            elseif status == 'completed' then
                local ok, res = runner:get()
                if ok then
                    return resolve(res)
                end
                return reject(res)
            elseif status == 'canceled' then
                return reject('Request canceled')
            end
            wait(0)
        end
    end)
end

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('pingapi', function()
        sampAddChatMessage('{38BDF8}[HTTP] {FFFFFF}Sending async GET request...', -1)
        asyncHttpRequest('GET', 'https://httpbin.org/get', nil,
            function(resp)
                local ok, parsed = pcall(decodeJson, resp.text)
                if ok and type(parsed) == 'table' then
                    sampAddChatMessage('{22C55E}[HTTP] {FFFFFF}Status ' .. tostring(resp.status_code) .. ' OK.', -1)
                else
                    sampAddChatMessage('{F59E0B}[HTTP] {FFFFFF}Received status ' .. tostring(resp.status_code), -1)
                end
            end,
            function(err)
                sampAddChatMessage('{EF4444}[HTTP] {FFFFFF}Failed: ' .. tostring(err), -1)
            end
        )
    end)

    wait(-1)
end
