import Lake
open Lake DSL

package «darkfini» where
  leanOptions := #[⟨`autoImplicit, false⟩]

lean_lib «DarkfiniMath» where
  srcDir := "."
  roots := #[`Darkfini, `Closure, `Optimization, `Gates, `Derived, `Coherence, `Discovery]

@[default_target]
lean_lib «DarkfiniAll» where
  srcDir := "."
  roots := #[`Darkfini, `Closure, `Optimization, `Gates, `Derived, `Coherence, `Discovery]
