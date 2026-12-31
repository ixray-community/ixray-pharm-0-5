function normal(shader, t_base, t_second)
    shader:begin("pharm", t_second)
        :sorting(3, true)
        :fog(false)
        :zb(true, false)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
    shader:sampler("s_base"):texture(t_base)
end

function normal_ui(shader, t_base, t_second)
    shader:begin("pharm_ui", t_second)
        :sorting(3, true)
        :fog(false)
        :zb(true, false)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
    shader:sampler("s_base"):texture(t_base)
end

function l_special(shader)
    shader:begin("pharm", "pharm_distort")
        :sorting(3, false)
        :blend(true, blend.srcalpha, blend.invsrcalpha)
        :zb(true, false)
        :fog(false)
        :distort(true)
end
