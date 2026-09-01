function altnorm_view(v)
    s = zero(eltype(v))
    u = @view v[2:end-1]#\label{line:julia-altnorm-view}#
    for x in u
        s += x * x
    end
    sqrt(s)
end
