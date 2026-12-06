import LeanVerify.Transitions
namespace LeanVerify
def moldova_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= moldova_sovereign_aiQuotaCap
end LeanVerify
