import LeanVerify.Transitions
namespace LeanVerify
def bch_dao_cashtoken_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_dao_cashtoken_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
