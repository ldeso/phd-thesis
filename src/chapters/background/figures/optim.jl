# Import dependencies
cd(@__DIR__)
using Pkg
Pkg.activate(".")
Pkg.add([
    (name="OptimizationOptimisers", version="v0.2.1"),
    (name="Zygote", version="v0.6.69"),
    (name="CairoMakie", version="v0.11.8"),
])
using OptimizationOptimisers, Zygote, CairoMakie

# Install fonts
fonts = ["Cochineal-Roman.otf", "Cochineal-Bold.otf"]
fonts_dir = joinpath(homedir(), ".local", "share", "fonts")
if !isfile(joinpath(fonts_dir, first(fonts)))
    mkpath(fonts_dir)
    for font in fonts
        url = "http://mirrors.ctan.org/fonts/cochineal/opentype/$font"
        Downloads.download(url, joinpath(fonts_dir, font))
    end
    run(`fc-cache $fonts_dir`)
end

# Set plotting theme
theme = Theme(;  # all sizes in pt (1 pt = 1 cm * 72 / 2.54)
    palette=(; marker=[:xcross]),
    fonts=(; regular="Cochineal", bold="Cochineal Bold"),
    fontsize=12,
    figure_padding=(2, 7, 0, 7),  # (left, right, bottom, top)
    colgap=5,
    colormap=:thermal,
    markersize=7,
    linewidth=1,
    size=(6, 4.5) .* (72 / 2.54),
    Axis=(; width=85√2, height=85, xautolimitmargin=(0, 0), yautolimitmargin=(0, 0)),
    Heatmap=(; colorrange=(log_z_min, log_z_max)),
    Contour=(; levels=exp10.(-1:ceil(log_z_max)), color=:black, linewidth=0.5),
    Scatter=(; cycle=:marker, color=Makie.current_default_theme().palette.color.val[2]),
    Colorbar=(; tickformat=x -> @. "10" * Makie.UnicodeFun.to_superscript(Int(x))),
    Arrows=(; color=Makie.current_default_theme().palette.color.val[6]),
    Lines=(; cycle=:linestyle),
    CairoMakie=(; pt_per_unit=1, px_per_unit=300 / 72),
)
# set_theme!(theme)

rosenbrock(u, p) = (p[1] - u[1])^2 + p[2] * (u[2] - u[1]^2)^2

u0 = [-1.0, 0.0]
p = [1.0, 100.0]
u_min = [p[1], p[1]^2]

opts = Descent(0.001), RMSProp(0.01), Momentum(0.001), Adam(0.3), Adam(1.0, (0.95, 0.999))
opt = opts[1]

maxiters = 501

f = OptimizationFunction(rosenbrock, Optimization.AutoZygote())
prob = OptimizationProblem(f, u0, p)

function traces(opt)
    u = Matrix{Float64}(undef, 2, maxiters)
    loss = Vector{Float64}(undef, maxiters)

    function callback(state, loss_val)
        u[:, state.iter] = state.u
        loss[state.iter] = loss_val
        return false
    end

    solve(prob, opt; maxiters, callback)

    return u, loss
end

u, loss = traces(opts[1])
u_steps = diff(u; dims = 2)

x = range(-2, 2, 1000)
y = range(-1, 3, 1000)
z = rosenbrock.(Iterators.product(x, y), Ref(p))

log_z_max = log10(maximum(z))
log_z_min = ceil(log_z_max) - 2 - log_z_max

contour_theme = merge!(Theme(;
    Axis=(; xlabel="x", ylabel="y", width=85, ylabelrotation=0),
), theme)

with_theme(contour_theme) do
    fig = Figure(; figure_padding=(2, 2, 0, 7))
    Axis(fig[1, 1])
    hm = heatmap!(x, y, log10.(z))
    contour!(x, y, z; color=:white)
    scatter!(u_min...)
    Colorbar(fig[1, 2], hm)
    resize_to_layout!(fig)
    save("opt-rosenbrock.png", fig)
    save("opt-rosenbrock.pdf", fig)
    fig
end

points = Point2.(eachcol(u))
vectors = Vec2.(eachcol(u_steps))
arrowsize = 7 .- 5 .* exp.(-sqrt.(vec(sum(abs2, u_steps; dims=1))))

with_theme(contour_theme) do
    fig, = contour(x, y, z)
    scatter!(u_min...)
    arrows!(points, vectors; arrowsize)
    resize_to_layout!(fig)
    save("opt-descent-res.png", fig)
    save("opt-descent-res.pdf", fig)
    fig
end

loss_theme = merge!(Theme(;
    figure_padding=(2, 10, 0, 7),  # (left, right, bottom, top)
    Axis=(; xlabel="Step", ylabel="Loss", yscale=log10, limits=(0, maxiters - 1, 1e-6, 1e2)),
), theme)

with_theme(loss_theme) do
    fig, = lines(range(0, maxiters - 1), loss)
    resize_to_layout!(fig)
    save("opt-descent-loss.png", fig)
    save("opt-descent-loss.pdf", fig)
    fig
end
