import LeanVerify.Correctness
namespace LeanVerify
def guglielmo_marconi_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (guglielmo_marconi_aiDisburse guglielmo_marconi_aiInitReserve 7 200).isSome = true := by decide
example : guglielmo_marconi_aiDisburse guglielmo_marconi_aiInitReserve 9 200 = none := by decide
example : guglielmo_marconi_aiDisburse guglielmo_marconi_aiInitReserve 7 600 = none := by decide
end LeanVerify
