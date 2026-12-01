"""
    Evolution expression for 𝑛̄
        TODO
"""
@pn_expression function 𝑛̄̇(pnsystem)
    return (ξ^(5//3) * 𝑛̄^2 * ν) / (5(1 - 𝑒̄ₜ^2)^(7//2)) * (
        (96 + 292𝑒̄ₜ^2 + 37𝑒̄ₜ^4) +
        (ξ^(2//3) / 56(1 - 𝑒̄ₜ^2)) * (20368 − 14784ν + (219880 −
            159600ν) * 𝑒̄ₜ^2 + (197022 − 141708ν) * 𝑒̄ₜ^4 + (11717 − 8288ν) * 𝑒̄ₜ^6))
end

"""
    Evolution expression for 𝑙̄
        TODO
"""
@pn_expression function 𝑙̄̇(pnsystem)
    return 𝑛̄
end

"""
    Evolution expression for 𝑛̄
        TODO
"""
@pn_expression function 𝑒̄̇ₜ(pnsystem)
    return -(ξ^(5//3) * 𝑛̄ * ν * 𝑒̄ₜ) / (15(1 - 𝑒̄ₜ^2)^(5//2)) * (
        (304 + 121𝑒̄ₜ^2) +
        (ξ^(2//3) / 168(1 - 𝑒̄ₜ^2)) * (340968 − 228704ν + (80632 − 651252ν) * 𝑒̄ₜ^2 + (125361 − 93184ν) * 𝑒̄ₜ^4))
end

"""
    Expression for 𝑘̄
        TODO
"""
@pn_expression function 𝑘̄(pnsystem)
    return (ξ^(2//3) / (1 - 𝑒̄ₜ^2)) * (3 + ξ^(2//3) / (4(1 - 𝑒̄ₜ^2)) * ((51 - 26ν)𝑒̄ₜ^2 + (78 - 28ν)))
end

"""
    Evolution expression for 𝜆̄
        TODO
"""
function 𝜆̄̇(pnsystem)
    return (1 + 𝑘̄(pnsystem)) * 𝑛̄(pnsystem)
end
