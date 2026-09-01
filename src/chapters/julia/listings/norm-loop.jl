function norm(v)
    s = zero(eltype(v))#\label{line:julia-norm-loop-init}#
    for x in v#\label{line:julia-norm-loop-for-start}#
        s += x * x#\label{line:julia-norm-loop-square}#
    end#\label{line:julia-norm-loop-for-end}#
    sqrt(s)#\label{line:julia-norm-loop-sqrt}#
end
