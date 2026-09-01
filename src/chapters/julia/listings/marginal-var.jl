using SpecialFunctions

function marginal_var(kappa, d = 2, alpha = 2)#\label{line:julia-marginal-var-entry-start}#
    marginal_var(kappa, Val(d), Val(alpha))#\label{line:julia-marginal-var-convert}#
end#\label{line:julia-marginal-var-entry-end}#

function marginal_var(kappa, ::Val{1}, ::Val{2})#\label{line:julia-marginal-var-1-2-start}#
    inv(4 * kappa^3)
end#\label{line:julia-marginal-var-1-2-end}#

function marginal_var(kappa, ::Val{2}, ::Val{2})#\label{line:julia-marginal-var-2-2-start}#
    inv(4 * (π * kappa^2))
end#\label{line:julia-marginal-var-2-2-end}#

function marginal_var(kappa, ::Val{D}, ::Val{A}) where {D,A}#\label{line:julia-marginal-var-generic-start}#
    kappa, d, alpha, pi = promote(kappa, D, A, π)
    nu = alpha - d/2
    gamma(nu) / (gamma(nu + d/2) * (4pi)^(d/2) * kappa^(2nu))
end#\label{line:julia-marginal-var-generic-end}#
