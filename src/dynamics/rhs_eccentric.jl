"""
TODO
"""
@pn_expression function EccentricRHS!(u̇, pnsystem)

    causes_domain_error!(u̇, pnsystem) && return nothing
    # M₁; M₂; 𝑛; 𝑒ₜ; 𝑙; 𝜆
    u̇[1] = 0
    u̇[2] = 0
    u̇[3] = 𝑛̄̇(pnsystem)
    u̇[4] = 𝑒̄̇ₜ(pnsystem)
    u̇[5] = 𝑙̄̇(pnsystem)
    u̇[6] = 𝜆̄̇(pnsystem)

    return nothing
end

"""
    EccentricRHS!

A `SciMLBase.ODEFunction` wrapper
`TODO`
"""

EccentricRHS!(u̇, u, p, t) = (p.state.=u; EccentricRHS!(u̇, p))

"""
    EccentricRHS

A `SciMLBase.ODEFunction` wrapper
`TODO`
"""
EccentricRHS(pnsystem::Type{<:EccentricNonPrecessingSystem}) =
    ODEFunction{true,FullSpecialize}(EccentricRHS!; sys=symbol_cache(pnsystem))
