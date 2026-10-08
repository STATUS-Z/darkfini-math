# darkfini-math

The **stratified object** $\mathfrak{D}$: syntax, semantics, metamathematics,
applications, alignment, and gate.

$$
\boxed{
\mathfrak{D}
=
\bigl(
\mathsf{Syn},\;
\mathsf{Sem},\;
\mathsf{Met},\;
\mathsf{App},\;
\mathsf{Align},\;
\mathsf{Gate}
\bigr)
}
$$

## The six layers

$$
\begin{aligned}
\mathsf{Syn}
&=
\left\langle
\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}
\right\rangle, \\
\mathsf{Sem}
&=
\mathsf{Sem}_{\mathrm{type}}
\times
\mathsf{Sem}_{\mathrm{cat}}
\times
\mathsf{Sem}_{\mathrm{op}}
\times
\mathsf{Sem}_{\mathrm{modal}}, \\
\mathsf{Met}
&=
\mathrm{Lean}_4
\times
\mathrm{TheoremSet}, \\
\mathsf{App}
&:
\mathsf{Chain}
\to
(S\to S), \\
\mathsf{Align}
&=
\mathrm{Arr}(\mathcal{D}), \\
\mathsf{Gate}
&=
\{r=(n,v,e)\}.
\end{aligned}
$$

## Acceptance

$$
\mathrm{Merge}(\mathrm{PR})=1
\;\Longleftrightarrow\;
\mathfrak{D}\models
\bigl(
\forall r\in\mathsf{Gate}:\;
r.v\neq\bot
\;\lor\;
r.e\neq\bot
\bigr)
\;\land\;
\mathrm{NoSilentDefaults}=1.
$$

## Syntax

$$
\mathsf{Chain}
::=
\epsilon
\mid
\mathsf{T}\,\mathsf{Chain}
\mid
\mathsf{N}\,\mathsf{Chain}
\mid
\mathsf{C}\,\mathsf{Chain}
\mid
\mathsf{O}\,\mathsf{Chain}
\mid
\mathsf{E}\,\mathsf{Chain}
\mid
\mathsf{I}\,\mathsf{Chain}
\mid
\mathsf{X}
$$

$$
x,y\in\mathsf{Darkfini}
\;\Longrightarrow\;
x\circ y\in\mathsf{Darkfini}
$$

## The seven axioms

$$
\mathsf{T}:\quad
\exists d^{\star}>0
:\;
\mathrm{constraint}(S,d^{\star})=0
$$

$$
\mathsf{N}:\quad
\exists f:\Sigma\to\Sigma
:\;
f(\sigma)\subset\sigma
\;\land\;
\mathrm{indist}(f(\sigma),\sigma)=1
$$

$$
\mathsf{C}:\quad
\Gamma(\mathcal{C}_{i_1},\dots,\mathcal{C}_{i_n})
=
\sum_k\mathcal{C}_{i_k}
$$

$$
\mathsf{O}:\quad
\mathrm{NoCloning}(\psi)=1
\;\Longrightarrow\;
\forall\mathcal{O}:
\mathcal{O}(\psi)=\psi
\;\Longrightarrow\;
\mathcal{O}=\mathbb{I}
$$

$$
\mathsf{E}:\quad
\gamma\in\Sigma
\;\land\;
\mathrm{behavior}(\gamma,\Sigma)\to\mathrm{desired}
$$

$$
\mathsf{I}:\quad
\Sigma_T
=
\Delta_T\circ\dots\circ\Delta_1(\Sigma_0)
$$

$$
\mathsf{X}:\quad
\mathrm{exit}(\Sigma^{\star})=\bot
\;\land\;
\Sigma^{\star}
=
\lim_{t\to\infty}\Sigma_t
$$

## Semantics

### Categorical

$$
F
=
\mathsf{T}
+
\mathsf{N}
+
\mathsf{C}
+
\mathsf{O}
+
\mathsf{E}
+
\mathsf{I},
\qquad
\mathsf{Darkfini}_{\mathrm{cat}}
=
\mu X.\,
\bigl(1+F(X)\bigr)
$$

### Operadic

$$
\mathcal{D}
=
\mathrm{FreeOperad}
\bigl(
\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}
\bigr),
\qquad
\mathsf{Chain}
=
\mathrm{Tree}(\mathcal{D})
$$

### Translations

$$
\begin{aligned}
\tau_{\mathrm{type}\to\mathrm{cat}}
&:
\mathsf{Sem}_{\mathrm{type}}
\to
\mathsf{Sem}_{\mathrm{cat}}, \\
\tau_{\mathrm{cat}\to\mathrm{op}}
&:
\mathsf{Sem}_{\mathrm{cat}}
\to
\mathsf{Sem}_{\mathrm{op}}, \\
\tau_{\mathrm{op}\to\mathrm{modal}}
&:
\mathsf{Sem}_{\mathrm{op}}
\to
\mathsf{Sem}_{\mathrm{modal}}.
\end{aligned}
$$

## Alignment

$$
\mathcal{A}_{\mathrm{align}}
=
\mathrm{Arr}(\mathcal{D})
$$

$$
\mathrm{Align}_{I}(\Gamma)
\;\Longleftrightarrow\;
\forall s\in\mathrm{dom}(\Gamma):\;
I(\Gamma(s))=I(s)
$$

$$
\mathcal{A}_{I}
=
\left\{
\Gamma\in\mathrm{Arr}(\mathcal{D})
:
\mathrm{Align}_{I}(\Gamma)
\right\}
$$

$$
\mathcal{T}_{\mathrm{align}}
:
\mathcal{A}_{I_1}
\times
\mathcal{A}_{I_2}
\to
\mathcal{A}_{I_1\circ I_2}
$$

## The gate row

$$
r
=
\bigl(
\mathrm{id},\;
\mathrm{layer},\;
\mathrm{chain},\;
\mathrm{invariant},\;
\mathrm{witness},\;
\mathrm{status},\;
\mathrm{reason}
\bigr)
$$

$$
H
=
\{(n_k,v_k,e_k)\}_{k=1}^{m}
$$

$$
\forall k
:\quad
(v_k\neq\bot)\lor(e_k\neq\bot)
$$

$$
\mathrm{adm}(c)
=
\mathbf{1}\!\left[
E(c)=4
\;\land\;
R(\pi_c)=1
\;\land\;
\exists r\in H:
r.n=c
\;\land\;
r.v\neq\bot
\right]
$$

## Capacity and fitness

$$
\mathcal{V}_t(\tau)
=
\int_0^{\tau}
\frac{
\rho_t(\lambda)+\rho_t^{\mathrm{res}}(\lambda)
}{
1+\kappa_t(\lambda)+\kappa_t^{\mathrm{res}}(\lambda)
}
\,d\lambda
$$

$$
F(a)
=
\bigl(1-E_{\mathrm{log}}(a)\bigr)
+
\lambda
\left[
1-\frac{L(a)}{\tau_2}
\right]_{+}
$$

## Run it

```sh
make gate
```

Every formula above has a row in `gates/status.json`. A formula that is not
there is not a claim.
