# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lee’s Question 6(i) on the degree-sum threshold for star decompositions of complete multipartite graphs

## Original statement

    Let \(k\ge 4\) be an integer and let \(G\) be a finite simple complete multipartite graph. Suppose that \(d_G(u)+d_G(v)\ge k^2\) for every edge \(uv\) of \(G\). Must the edges of \(G\) admit a partition into subgraphs each isomorphic to \(K_{1,k}\) or \(K_{1,k+1}\)?

## Source or original work

    Juho Lee, Star decomposition of complete multipartite graphs, arXiv:2611.24973v1 (2026). Section 6, Question (i) (printed p. 12). Definitions 2.1–2.3 (p. 2) and Lemma 3.1 (p. 3).

## Definitions and assumptions

    The vertices of \(G\) are partitioned into independent parts, with all possible edges between distinct parts. A star \(K_{1,m}\) has a center and \(m\) distinct leaves. The degree \(d_G(v)\) counts neighbors in \(G\). For a graph with edges the hypothesis is \(\sigma(G)\ge k^2\), where \(\sigma(G)\) is the minimum degree sum over its edges. The empty edge partition handles edgeless graphs.
    
    The Lean goal uses Lemma 3.1. An orientation gives each edge one direction. The outdegree at every vertex must have the form \(ka+(k+1)b\) with \(a,b\) nonnegative integers. The corresponding groups of outgoing edges are the stars of the partition.
