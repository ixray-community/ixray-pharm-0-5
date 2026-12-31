function normal(shader, t_base, t_second)
    shader:begin("pharm", t_second)
        :sorting(2, true)
        :fog(false)
        :zb(true, true)
    shader:sampler("s_base"):texture(t_base)
end

function normal_ui(shader, t_base, t_second)
    shader:begin("pharm_ui", t_second)
        :sorting(1, false)
        :fog(false)
        :zb(true, true)
    shader:sampler("s_base"):texture(t_base)
end
