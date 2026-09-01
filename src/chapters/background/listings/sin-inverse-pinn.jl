using Random, Lux, Optimisers, Zygote

rng = Random.seed!(0)

x = reshape(range(0, 10, 100), (1, :))
y = sin.(x)

arch = Chain(
    Dense(1 => 3, tanh),
    Dense(3 => 3, tanh),
    Dense(3 => 1),
)

params, states = Lux.setup(rng, arch)

x_d = rand(rng, 1, 4) .* 10
y_d = sin.(x_d)

function deriv(f, x)#\label{line:bg-sin-deriv-start}#
    u = ones(size(x))
    jacobian_vector_product(f, AutoForwardDiff(), x, u)
end#\label{line:bg-sin-deriv-end}#

function loss(params)
    f = StatefulLuxLayer{true}(arch, params, states)
    sum(abs2, f(x_d) .- y_d) + sum(abs2, deriv(f, x) .- cos.(x))#\label{line:bg-sin-loss-inverse-pinn}#
end

opt = Adam(0.01)
opt_state = Optimisers.setup(opt, params)

for step in 1:1000
    grad = only(gradient(loss, params))
    opt_state, params = Optimisers.update!(opt_state, params, grad)
end

f = StatefulLuxLayer{true}(arch, params, states)
ypred = f(x)
