import ZiminF38.L4.Final

/-! Exact regression controls, outside the dependency closure of Final. -/
namespace ZiminF38.L4.Tests
open L3
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem empty_and_no_returns : H [] = 480 ∧ totalPay [] = 0 ∧
    totalPay [7,7,7,0,0,0,0] = 0 ∧ H [7,7,7,0,0,0,0] = 459 :=
  ⟨H_nil, totalPay_nil, by decide +kernel⟩

theorem missing_and_ordered :
    D3 [] = 0 ∧ D3 [1,1,1] = 18 ∧ D3 [1,1,1,1] = 23 ∧
    D3 [1,1,1,1,2] = 29 ∧ D3 [1,1,1,2,1] = 28 ∧
    D3 [2,2,2,2,2,2,2,2] = 48 := by decide +kernel

/-- Equal rank-three labels and different actual closing widths. -/
theorem closing_matters :
    (scan [0,1,2,3,0]).map Charge.label = (scan [0,1,2,3,0,0]).map Charge.label ∧
    totalPay [0,1,2,3,0] = 3 ∧ totalPay [0,1,2,3,0,0] = 5 ∧
    totalPay [0,1,2,3,4,0] = 3 ∧ totalPay [0,1,2,3,4,0,0] = 4 := by
  decide +kernel

private def mixed : List Letter := [0,1,0,1,0,0,1]

/-- ababaab has a repeated label and a fourth window of a different width. -/
theorem local_period_only :
    (scan mixed).map Charge.label = [[0,1,0],[1,0,1],[0,1,0],[1,0,0,1]] ∧
    (scan mixed).map (fun a => sizes a.internal) = [[1],[1],[1],[2]] ∧
    (scan mixed).map (pay mixed) = [3,3,6,3] ∧
    (scan mixed).map allowance = [39,6,6,6] := by decide +kernel

private def six : List Letter := [7,0,1,2,3,4,5,6,0,1]

theorem rank_six_entry :
    (scan six).map (fun a => a.before.length) = [8,7] ∧
    (scan six).map (pay six) = [6,3] ∧ (scan six).map allowance = [6,3] ∧
    totalPay six = 9 := by decide +kernel

theorem asymmetric_prices :
    beta3 [1,2,2,1] = 20 ∧ beta3 [2,1,1,2] = 18 ∧
    alpha3 [2,1,1,2,2] = 5 ∧ beta3 [2,1,1,2,2] = 13 ∧
    alpha3 [1,1,2,2,1,1] = 5 ∧ beta3 [1,1,2,2,1,1] = 10 ∧
    alpha3 [1,1,2,2,1,1,2] = 5 ∧ beta3 [1,1,2,2,1,1,2] = 5 := by
  decide +kernel

private def seven : List Letter :=
  ([0,1,2,3,4,5,6,7,0] : List Letter).flatMap (List.replicate 2)

theorem doubled_seven :
    (scan seven).map (fun a => a.internal.length) = [7] ∧
    (scan seven).map allowance = [6] ∧ totalPay seven = 6 := by decide +kernel

end ZiminF38.L4.Tests
