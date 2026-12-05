import LeanVerify.Correctness
namespace LeanVerify
def hotels_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hotels_aiMint hotels_aiInit 2 (2 * hotels_aiUnitCostWei)).isSome = true := by decide
example : hotels_aiMint { hotels_aiInit with locked := 2 } 1 hotels_aiUnitCostWei = none := by decide
example : hotels_aiAcceptOwner hotels_aiInit 0 = none := by decide
end LeanVerify
