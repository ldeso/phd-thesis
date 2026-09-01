using Random, Lux, Optimisers, Zygote#\label{line:julia-sin-new-imports}#

rng = Random.seed!(0)

x = reshape(range(0, 10, 100), (1, :))#\label{line:julia-sin-new-x}#
y = sin.(x)

arch = Chain(#\label{line:julia-sin-new-arch-start}#
    Dense(1 => 3, tanh),
    Dense(3 => 3, tanh),
    Dense(3 => 1),
)#\label{line:julia-sin-new-arch-end}#

params, states = Lux.setup(rng, arch)#\label{line:julia-sin-new-params}#

x_d = rand(rng, 1, 4) .* 10
y_d = sin.(x_d)

function deriv(f, x)#\label{line:julia-sin-new-deriv-start}#
    u = ones(size(x))
    jacobian_vector_product(f, AutoForwardDiff(), x, u)
end#\label{line:julia-sin-new-deriv-end}#

function loss(params)#\label{line:julia-sin-new-loss-start}#
    f = StatefulLuxLayer{true}(arch, params, states)
    sum(abs2, f(x_d) .- y_d) + sum(abs2, deriv(f, x) .- cos.(x))
end#\label{line:julia-sin-new-loss-end}#

opt = Adam(0.01)#\label{line:julia-sin-new-opt}#
opt_state = Optimisers.setup(opt, params)#\label{line:julia-sin-new-opt-state}#

for step in 1:1000
    grad = only(gradient(loss, params))#\label{line:julia-sin-new-grad}#
    opt_state, params = Optimisers.update!(opt_state, params, grad)#\label{line:julia-sin-new-update}#
end

ypred = arch(x, params)#\label{line:julia-sin-new-pred}#
