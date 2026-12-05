import LeanVerify.Correctness
namespace LeanVerify
def agroprocess_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (agroprocess_aiExecute agroprocess_aiInitNode 101 5 true).isSome = true := by decide
example : agroprocess_aiExecute agroprocess_aiInitNode 101 5 false = none := by decide
example : agroprocess_aiExecute { agroprocess_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
