using ChainRulesCore

function ChainRulesCore.rrule(config::RuleConfig{>:HasReverseMode},#\label{line:julia-loss-manual-rrule-start}#
                              ::typeof(total_loss), losses, λs, p)
    l = total_loss(losses, λs, p)

    function total_loss_pullback(Δl)#\label{line:julia-loss-manual-pullback-start}#
        first_loss, other_losses... = losses#\label{line:julia-loss-manual-pullback-split-losses}#
        first_λ, other_λs... = λs#\label{line:julia-loss-manual-pullback-split-weights}#

        l, pullback = rrule_via_ad(config, first_loss, first_λ, p)#\label{line:julia-loss-manual-pullback-rrule-first}#
        _, first_Δλ, Δp = pullback(Δl)#\label{line:julia-loss-manual-pullback-pullback-first}#

        Δλs = similar(λs, typeof(first_Δλ))#\label{line:julia-loss-manual-pullback-weights-init}#
        Δλs[1] = first_Δλ#\label{line:julia-loss-manual-pullback-weights-first}#

        other_Δλs = @view Δλs[2:end]#\label{line:julia-loss-manual-pullback-view}#
        other_idx = eachindex(other_Δλs)#\label{line:julia-loss-manual-pullback-index}#

        for (loss, λ, i) in zip(other_losses, other_λs, other_idx)#\label{line:julia-loss-manual-pullback-for-start}#
            l, pullback = rrule_via_ad(config, loss, λ, p)#\label{line:julia-loss-manual-pullback-rrule-other}#
            _, other_Δλ, other_Δp = pullback(Δl)#\label{line:julia-loss-manual-pullback-pullback-other}#
            other_Δλs[i] = other_Δλ#\label{line:julia-loss-manual-pullback-weights-other}#
            Δp += other_Δp#\label{line:julia-loss-manual-pullback-params-other}#
        end#\label{line:julia-loss-manual-pullback-for-end}#

        Δself = NoTangent()
        Δlosses = NoTangent()

        Δself, Δlosses, Δλs, Δp
    end#\label{line:julia-loss-manual-pullback-end}#

    l, total_loss_pullback
end#\label{line:julia-loss-manual-rrule-end}#
