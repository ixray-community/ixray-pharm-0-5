function normal(shader)
    shader:begin("pharm_halo", "pharm_halo")
        :sorting(3, true)
        :fog(false)
        :zb(true, false)
        :blend(true, blend.one, blend.one)
        :color_write_enable(true, true, true, false)
end

function normal_ui(shader)
    shader:begin("pharm_ui", "pharm_halo")
        :zb(true, false)
        :color_write_enable(false, false, false, false)
end
