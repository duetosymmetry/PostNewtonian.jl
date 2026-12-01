"""
    ξ(pnsystem)

"""
ξ(s::VecOrPNSystem) = ξ(M(s), 𝑛̄(s))
ξ(M, 𝑛̄) = M * 𝑛̄

"""
    𝑗(pnsystem)

Dimensionless angular momentum variable 𝑗.
"""
𝑗(s::VecOrPNSystem) = 𝑗(ξ(s), 𝑒̄ₜ(s))
𝑗(ξ, 𝑒̄ₜ) = (1 - 𝑒̄ₜ^2)^(1//2) / ξ^(1//3)

"""
eccentricity_enhancement
"""
𝑓(s::VecOrPNSystem) = 𝑓(𝑒̄ₜ(s))
𝑓(𝑒̄ₜ) = (1 + (73/24)𝑒̄ₜ^2 + (37/96)𝑒̄ₜ^4) * (1 - 𝑒̄ₜ^2)^(-7//2)

"""
    ar(pnsystem) : add higher order terms.

Dimensionless angular momentum variable 𝑗.
"""
𝑎ᵣ(s::VecOrPNSystem) = 𝑎ᵣ(M(s), 𝑛̄(s))
𝑎ᵣ(M, 𝑛̄) = (M / 𝑛̄^2)^(1//3)

# """
#     χ(pnsystem)

# Averaged angle 𝜆 of the pnsystem.
# """
# function χ(::T) where {T<:PNSystem}
#     return (1 - 𝑒̄ₜ) * cos(𝑢)
# end