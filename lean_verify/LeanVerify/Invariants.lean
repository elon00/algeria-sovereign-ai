import LeanVerify.Transitions
namespace LeanVerify
def algeria_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= algeria_sovereign_aiQuotaCap
end LeanVerify
