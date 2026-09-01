function total_loss(losses, λs, p)
    sum(loss(λ, p) for (loss, λ) in zip(losses, λs))
end
