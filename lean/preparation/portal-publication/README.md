# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can a finite graph and an infinite graph be indistinguishable under the noisy voter model?

## Original statement

    Do there exist a finite rooted graph $(G,u)$, an infinite rooted graph $(H,v)$ of bounded degree, and a common noise parameter $\varepsilon\in(0,1)$ for which the graphs are indistinguishable from the noisy voter observations at their roots?
    
    For $t\geq 1$, write $X^G_{1:t}(u)=(X^G_1(u),\ldots,X^G_t(u))$ for the observed prefix on $G$ and use $X^H_{1:t}(v)$ for the prefix on $H$. Indistinguishability means that there is no sequence of sets $A_t\subseteq\{0,1\}^t$ that makes both of the following limits hold.
    $$
    \Pr_G\!\left(X^G_{1:t}(u)\in A_t\right)\longrightarrow 1,
    \qquad
    \Pr_H\!\left(X^H_{1:t}(v)\notin A_t\right)\longrightarrow 1
    \qquad (t\to\infty).
    $$

## Source or original work

    Itai Benjamini, Hagai Helman Tov and Maksim Zhukovskii, Global information from local observations of the noisy voter model on a graph, Annals of Probability, volume 51, issue 5, pages 1963–1992, 2023. DOI 10.1214/23-AOP1637. The final sentence of subsection Seven point One on page thirty-three of arXiv version two. Section One on page two defines the model and distinguishability.

## Definitions and assumptions

    Both graphs are connected, undirected and simple, and every vertex has a nonempty finite neighbor set. Bounded degree on $H$ means that there exists $D\in\mathbb{N}$ with $\deg_H(w)\leq D$ for every $w\in V(H)$.
    
    At time zero the vertices have independent Bernoulli opinions with parameter $1/2$. At each positive integer time the vertices update simultaneously. Each vertex independently takes a fresh Bernoulli opinion with parameter $1/2$ with probability $\varepsilon$, or with probability $1-\varepsilon$ copies the opinion at the preceding time of a uniformly chosen neighbor. The refresh decisions, fresh opinions and neighbor choices are mutually independent across vertices and times and independent of the initial opinions.
