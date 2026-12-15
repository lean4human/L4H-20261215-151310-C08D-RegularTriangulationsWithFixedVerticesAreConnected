# Connectivity of regular triangulations on a fixed vertex set

## Original statement

For every dimension $d$ and every finite nonempty point set in $\mathbb{R}^d$, any two regular triangulations using exactly that set of vertices can be joined by flips through regular triangulations with precisely the same vertices.

## Source or original work

The Open Problems Project cites Lionel Pournin and Thomas Liebling for the fixed vertex conclusion, building on work by Gelfand, Kapranov and Zelevinsky.

## Definitions and assumptions

A regular triangulation consists of projections of lower faces of a lifting by heights. Each step is a circuit replacement with common link. No point may be added or dropped.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Flip Graph Connectivity in 3D

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000028

File SHA-256: f60c19d8df0bb37a7ac758ab8d2742fa5ebc7268b75f074bb4048b64f18d0f45

Problem 28, Partial and Related Results, regular triangulations on fixed vertices

Settled in the positive for flip graphs of \emph{regular triangulations}
in any dimension in~\cite{pl-cpfgr-07},
based on earlier work of Gelfand, Kapranov and Zelevinsky.
The result in~\cite{pl-cpfgr-07} connects by flips that neither remove
nor add vertices (i.e., 2-to-3 or 3-to-2 flips in 3D),
whereas the earlier work by Gelfand et al. permits all flips
(e.g., 1-to-4 and 4-to-1 flips in 3D).
