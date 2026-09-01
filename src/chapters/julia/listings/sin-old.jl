using Random, Flux, Zygote#\label{line:julia-sin-old-imports}#

rng = Random.seed!(0)

x = reshape(range(0, 10; length = 100), (1, :))#\label{line:julia-sin-old-x}#
y = sin.(x)

f = f64(Chain(#\label{line:julia-sin-old-arch-start}#
    Dense(1, 3, tanh),
    Dense(3, 3, tanh),
    Dense(3, 1),
))#\label{line:julia-sin-old-arch-end}#

x_d = rand(rng, 1, 4) .* 10
y_d = sin.(x_d)

function deriv(f, x)#\label{line:julia-sin-old-deriv-start}#
    Zygote.pushforward(f, x)(1)
end#\label{line:julia-sin-old-deriv-end}#

function loss()#\label{line:julia-sin-old-loss-start}#
    sum(abs2, f(x_d) .- y_d) + sum(abs2, deriv(f, x) .- cos.(x))
end#\label{line:julia-sin-old-loss-end}#

opt = ADAM(0.01)#\label{line:julia-sin-old-opt}#

for step in 1:1000
    Flux.train!(loss, params(f), [()], opt)#\label{line:julia-sin-old-update}#
end

ypred = f(x)#\label{line:julia-sin-old-pred}#
