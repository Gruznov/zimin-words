-- Isolated exporter/checker controls for the pinned Lean 4.19 String constructor.
namespace L6Strings

theorem literal : ("a" : String).data = ['a'] := rfl
theorem explicitCtor : (String.mk ['a']).data = ['a'] := rfl
theorem unicode : ("é文" : String).data = ['é', '文'] := rfl
theorem empty : ("" : String).data = [] := rfl

end L6Strings
