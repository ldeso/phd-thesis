using ChainRulesCore#\label{line:julia-loss-auto-import}#

function ChainRulesCore.rrule(config::RuleConfig{>:HasReverseMode},#\label{line:julia-loss-auto-rrule-start}#
                              ::typeof(total_loss), losses, λs, p)
    l = total_loss(losses, λs, p)#\label{line:julia-loss-auto-loss-value}#

    function total_loss_pullback(Δl)#\label{line:julia-loss-auto-pullback-start}#
        backprops = rrule_via_ad.(config, losses, λs, Ref(p))#\label{line:julia-loss-auto-pullback-rrules}#
        jvps = [pullback(Δl) for (l, pullback) in backprops]#\label{line:julia-loss-auto-pullback-pullbacks}#

        Δλs = [Δλ for (_, Δλ, _) in jvps]#\label{line:julia-loss-auto-pullback-weights}#
        Δp = sum(Δp for (_, _, Δp) in jvps)#\label{line:julia-loss-auto-pullback-params}#

        Δself = NoTangent()#\label{line:julia-loss-auto-pullback-self}#
        Δlosses = NoTangent()#\label{line:julia-loss-auto-pullback-losses}#

        Δself, Δlosses, Δλs, Δp#\label{line:julia-loss-auto-pullback-result}#
    end#\label{line:julia-loss-auto-pullback-end}#

    l, total_loss_pullback#\label{line:julia-loss-auto-rrule-result}#
end#\label{line:julia-loss-auto-rrule-end}#
