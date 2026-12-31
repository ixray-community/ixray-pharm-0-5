function normal(shader, t_base, t_second)
    shader:begin("pharm", t_second)
        :sorting(2, true)
        :fog(false)
        :zb(true, true)
    shader:dx10texture("s_base", t_base)
    shader:dx10sampler("smp_base")
end

function normal_ui(shader, t_base, t_second)
    shader:begin("pharm_ui", t_second)
        :sorting(1, false)
        :fog(false)
        :zb(true, true)
    shader:dx10texture("s_base", t_base)
    shader:dx10sampler("smp_base")
end
