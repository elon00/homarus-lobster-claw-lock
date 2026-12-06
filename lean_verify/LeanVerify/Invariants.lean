import LeanVerify.Transitions
namespace LeanVerify
def homarus_lobster_claw_lockSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= homarus_lobster_claw_lockMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
