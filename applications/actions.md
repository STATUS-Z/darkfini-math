# Actions — the application layer

`App` reads a chain as an endomorphism on states.

```latex
\mathsf{App} : \mathsf{Chain} \to (S\to S)
```

## Reading

A chain denotes a function on the state space. Composition of chains is
composition of functions, so the application layer is a functor from `Syn` to
the endomorphism monoid of `S`.

## The bundle

```latex
\mathcal{B}_t = \bigl(G_t,\;C_t,\;P_t,\;F_t\bigr)
```

```latex
G_t = \bigl(V_t,\;E_t,\;A_t,\;T_t\bigr)
```

## The execution-plane extension

```latex
\mathcal{B}^{\star}_t = \bigl(G_t,\;C_t,\;P_t,\;F_t,\;\mathcal{N}_t,\;\mathcal{T}_t,\;\mathcal{R}_t,\;\mathcal{M}_t,\;\Pi_t\bigr)
```

## Nodes, transport, resources, meters

```latex
\mathcal{N}_t = \{n_i\}
```

```latex
n_i = \bigl(\mathrm{id}_i,\;\mu_i,\;\pi_i,\;\omega_i,\;\tau_i\bigr)
```

```latex
\mathcal{T}_t = \bigl(\mathcal{F}_t,\;\rho_t,\;\Lambda_t,\;\mathrm{reach}_t\bigr)
```

```latex
\mathcal{R}_t = \bigl(\mathrm{provider}_t,\;\rho_t^{\mathrm{res}},\;\kappa_t^{\mathrm{res}},\;\mathrm{scope}_t\bigr)
```

```latex
\mathcal{M}_t = \bigl(\mathrm{ipc}_t,\;\mathrm{mpki}_t,\;\mathrm{bw}_t,\;\mathrm{cycles}_t\bigr)
```

```latex
\Pi_t = \bigl(\text{induction profile},\;\text{NAS step},\;\text{transport step},\;\text{draw decision}\bigr)
```

## Gate row

- id: `APP-ACTIONS`
- layer: `applications`
- formulas: `F-028` … `F-036`
- verified: see `gates/status.json`
