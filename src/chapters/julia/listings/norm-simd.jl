function norm_simd(v)
    s = zero(eltype(v))
    @simd for x in v#\label{line:julia-norm-simd}#
        s += x * x
    end
    sqrt(s)
end
