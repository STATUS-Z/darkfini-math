import Lake
open Lake DSL

package «darkfini» where
  leanOptions := #[⟨`autoImplicit, false⟩]

lean_lib «DarkfiniMath» where
  srcDir := "."
  roots := #[`Darkfini, `Closure]
