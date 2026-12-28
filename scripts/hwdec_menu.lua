local utils = require 'mp.utils'

mp.add_key_binding(nil, 'open', function()
    local current = mp.get_property('hwdec')
    local items = {}
    for _, v in ipairs({'auto-safe', 'nvdec', 'vaapi', 'vulkan', 'no'}) do
        items[#items + 1] = {
            title = v == 'no' and 'Software' or v,
            value = 'set hwdec ' .. v,
            active = v == current,
        }
    end
    mp.commandv('script-message-to', 'uosc', 'open-menu', utils.format_json({
        title = 'Decoder (using: ' .. (mp.get_property('hwdec-current') or 'none') .. ')',
        items = items,
    }))
end)
