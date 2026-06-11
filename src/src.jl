function visibility(ψ0, ψ1, Hsubs, H)
    Z = ψ0 * ψ0' - ψ1 * ψ1'
    T = ψ0 * ψ1'
    ZRs = reduced_ops(Z, Hsubs, H)
    TRs = reduced_ops(T, Hsubs, H)
    D_loc = norm(norm.(ZRs))
    D_coll = norm(sum(ZRs))
    ϕloc = optimal_phase(TRs)
    ϕcoll = optimal_collective_phase(TRs)
    QRs_at(ϕ) = map(TR -> exp(-1im * ϕ) * TR + hc, TRs)
    QRs_loc = QRs_at(ϕloc)
    QRs_coll = QRs_at(ϕcoll)
    C_loc = norm(norm.(QRs_loc))
    C_coll = norm(sum(QRs_coll))
    return (; D_loc, D_coll, C_loc, C_coll, ϕloc, ϕcoll)
end
reduced_ops(O, Hsubs, H) = map(Hsub -> partial_trace(O, H => Hsub), Hsubs)
optimal_phase(TRs) = angle(sum(tr(TR^2) for TR in TRs)) / 2
function optimal_collective_phase(TRs)
    Tcoll = sum(TRs)
    return angle(tr(Tcoll^2)) / 2
end
