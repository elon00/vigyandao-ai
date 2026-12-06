import LeanVerify.Correctness
namespace LeanVerify
def vigyandao_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (vigyandao_aiExecute vigyandao_aiInitNode 101 5 true).isSome = true := by decide
example : vigyandao_aiExecute vigyandao_aiInitNode 101 5 false = none := by decide
example : vigyandao_aiExecute { vigyandao_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
