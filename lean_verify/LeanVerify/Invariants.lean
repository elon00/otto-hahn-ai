import LeanVerify.Transitions
namespace LeanVerify
def otto_hahn_aiCurvePrice (supply : Nat) : Nat :=
  otto_hahn_aiInitialPrice + otto_hahn_aiSlope * supply
end LeanVerify
