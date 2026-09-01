using Random, Lux, Optimisers, Zygote

rng = Random.seed!(0)

x = reshape(range(0, 10, 100), (1, :))#\label{line:bg-sin-x}#
y = sin.(x)#\label{line:bg-sin-y}#

arch = Chain(#\label{line:bg-sin-arch-start}#
    Dense(1 => 3, tanh),
    Dense(3 => 3, tanh),
    Dense(3 => 1),
)#\label{line:bg-sin-arch-end}#

params, states = Lux.setup(rng, arch)#\label{line:bg-sin-params}#

function loss(params)#\label{line:bg-sin-loss-direct-start}#
    f = StatefulLuxLayer{true}(arch, params, states)
    sum(abs2, f(x) .- y)
end#\label{line:bg-sin-loss-direct-end}#

opt = Adam(0.01)#\label{line:bg-sin-opt}#
opt_state = Optimisers.setup(opt, params)#\label{line:bg-sin-opt-state}#

for step in 1:1000#\label{line:bg-sin-train-start}#
    grad = only(gradient(loss, params))#\label{line:bg-sin-grad}#
    opt_state, params = Optimisers.update!(opt_state, params, grad)#\label{line:bg-sin-update}#
end#\label{line:bg-sin-train-end}#

ypred = arch(x, params)#\label{line:bg-sin-pred}#
