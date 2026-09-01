function altnorm_copy(v)
    s = zero(eltype(v))
    u = v[2:end-1]#\label{line:julia-altnorm-copy}#
    for x in u
        s += x * x
    end
    sqrt(s)
end
