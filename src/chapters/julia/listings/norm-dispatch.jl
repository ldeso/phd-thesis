function norm(v::AbstractVector{Int})#\label{line:julia-norm-dispatch-int-start}#
    s = 0#\label{line:julia-norm-dispatch-int-init}#
    for x in v#\label{line:julia-norm-dispatch-int-for-start}#
        s += x * x#\label{line:julia-norm-dispatch-int-square}#
    end#\label{line:julia-norm-dispatch-int-for-end}#
    sqrt(s)#\label{line:julia-norm-dispatch-int-sqrt}#
end#\label{line:julia-norm-dispatch-int-end}#

function norm(v::AbstractVector{Float64})#\label{line:julia-norm-dispatch-float64-start}#
    s = 0.0#\label{line:julia-norm-dispatch-float64-init}#
    for x in v
        s += x * x
    end
    sqrt(s)
end#\label{line:julia-norm-dispatch-float64-end}#

function norm(v::AbstractVector{Float32})#\label{line:julia-norm-dispatch-float32-start}#
    s = 0.0f0#\label{line:julia-norm-dispatch-float32-init}#
    for x in v
        s += x * x
    end
    sqrt(s)
end#\label{line:julia-norm-dispatch-float32-end}#
