local utils = require 'mp.utils'
local o = { hwdecs = 'auto-safe,no', gpus = '' }
require('mp.options').read_options(o, 'hwdec_menu')

local function show(title, items)
mp.commandv('script-message-to', 'uosc', 'open-menu',
            utils.format_json({ title = title, items = items }))
end

mp.add_key_binding(nil, 'open', function()
local current, items = mp.get_property('hwdec'), {}
for v in o.hwdecs:gmatch('[^,%s]+') do
    items[#items + 1] = { title = v == 'no' and 'Software' or v,
        value = 'set hwdec ' .. v, active = v == current }
        end
        show('Decoder (using: ' .. (mp.get_property('hwdec-current') or 'none') .. ')', items)
        end)

mp.add_key_binding(nil, 'gpu', function()
local current, items = mp.get_property('vulkan-device'), {}
for name, dev in o.gpus:gmatch('([^;=]+)=([^;]+)') do
    items[#items + 1] = { title = name, active = dev == current,
        value = { 'script-message-to', mp.get_script_name(), 'set-gpu', dev } }
        end
        show('Render GPU', items)
        end)

mp.register_script_message('set-gpu', function(dev)
local vo = mp.get_property('vo')
mp.set_property('vulkan-device', dev)
mp.set_property('vo', 'null')  -- restart video output on the new GPU
mp.set_property('vo', vo ~= '' and vo or 'gpu-next')
end)
