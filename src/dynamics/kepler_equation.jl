function mean_anomaly_to_eccentric_anomaly(𝑢, 𝑒ₜ)
    𝑢 - 𝑒ₜ * sin(𝑢)
end

function kepler_equation(𝑢, 𝑝)
    𝑙, 𝑒ₜ = 𝑝
    𝑙 - mean_anomaly_to_eccentric_anomaly(𝑢, 𝑒ₜ)
end

