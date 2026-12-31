function normal(shader)
    shader:begin("pharm_halo", "pharm_halo")
        :sorting(3, true)
        :fog(false)
        :zb(false, false)
        :blend(true, blend.one, blend.one)
        :color_write_enable(true, true, true, false)
    shader:sampler("s_position"):texture("$user$position"):clamp():f_none()
end

function normal_ui(shader)
    shader:begin("pharm_ui", "pharm_halo")
        :zb(true, false)
        :color_write_enable(false, false, false, false)
end
