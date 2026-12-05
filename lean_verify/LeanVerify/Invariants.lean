import LeanVerify.Transitions
namespace LeanVerify
def agroprocess_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= agroprocess_aiQuotaCap
end LeanVerify
