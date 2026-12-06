import LeanVerify.Transitions
namespace LeanVerify
def vigyandao_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= vigyandao_aiQuotaCap
end LeanVerify
