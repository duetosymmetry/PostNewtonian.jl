"""
    BBH{NT, ST, PNOrder}

The [`PNSystem`](@ref) subtype describing a quasispherical binary black hole system.

The `state` vector here holds the fundamental variables `M₁`, `M₂`, `χ⃗₁`, `χ⃗₂`, `R`, `v`,
with the spins unpacked into three components each, and `R` unpacked into four — for a total
of 13 elements.

Optionally, `Φ` may also be tracked as the 14th element of the `state` vector.  This is just
the integral of the orbital angular frequency `Ω`, and holds little interest for general
systems beyond a convenient description of how "far" the system has evolved.
"""
struct EccentricBBH{NT,ST<:DenseVector{NT},PNOrder, NITType<:NIT} <: EccentricNonPrecessingSystem{NT,ST,PNOrder, NITType}
    state::ST

    EccentricBBH{NT,ST,PNOrder,NITType}(state) where {NT,ST,PNOrder,NITType} = new{NT,ST,PNOrder,NITType}(state)

    function EccentricBBH(; PNOrder=max_pn_order, NITType::Type{<:NIT}, kwargs...)
        eBBH = EccentricBBH{NT,ST,PN,NITType} where {NT,ST<:DenseVector{NT},PN}
        (NT, ST, PNOrder, state) = prepare_system(eBBH; PNOrder=PNOrder, kwargs...)
        return new{NT,ST,PNOrder,NITType}(state)
    end
    function EccentricBBH(state; PNOrder=max_pn_order, NITType::Type{<:NIT})
        NT = eltype(state)
        ST = typeof(state)
        PN = prepare_pn_order(PNOrder)
        @assert length(state) == length(symbols(EccentricBBH{NT,ST,PN,NITType}))
        return new{NT,ST,PN, NITType}(state)
    end
end

function pack_state(::Type{<:EccentricBBH{<:Any,<:Any,<:Any,Averaged}}; M₁, M₂, 𝑛̄, 𝑒̄ₜ, 𝑙̄, 𝜆̄)
    [M₁; M₂; 𝑛̄; 𝑒̄ₜ; 𝑙̄; 𝜆̄]
end

function pack_state(::Type{<:EccentricBBH{<:Any,<:Any,<:Any,Full}}; M₁, M₂, 𝑛, 𝑒ₜ, 𝑙, 𝜆)
    [M₁; M₂; 𝑛; 𝑒ₜ; 𝑙; 𝜆]
end

state(pnsystem::EccentricBBH) = pnsystem.state

function symbols(::Type{<:EccentricBBH{<:Any,<:Any,<:Any,Averaged}})
    (:M₁, :M₂, :𝑛̄, :𝑒̄ₜ, :𝑙̄, :𝜆̄)
end

function ascii_symbols(::Type{<:EccentricBBH{<:Any,<:Any,<:Any,Averaged}})
    (:M1, :M2, :nbar, :etbar, :lbar, :lambdabar)
end

function symbols(::Type{<:EccentricBBH{<:Any,<:Any,<:Any,Full}})
    (:M₁, :M₂, :𝑛, :𝑒ₜ, :𝑙, :𝜆)
end

function ascii_symbols(::Type{<:EccentricBBH{<:Any,<:Any,<:Any,Full}})
    (:M1, :M2, :n, :et, :l, :lambda)
end