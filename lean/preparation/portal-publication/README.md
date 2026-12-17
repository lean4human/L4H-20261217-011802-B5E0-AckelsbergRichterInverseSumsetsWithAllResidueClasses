# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ackelsberg–Richter inverse sumset theorem with one set meeting every residue class

## Original statement

    There is a positive integer $h$. Set $H=h\mathbb{N}_{>0}$. There are $A_0,B_0\subseteq H$, $B_1\subseteq\mathbb{N}_{>0}\setminus H$, and $a_0,b_0\in\{0,\ldots,h-1\}$ with
    $$A=A_0-a_0,\qquad B=(B_0\cup B_1)-b_0.$$
    At least one of the following holds.
    
    1. The complement of $B_1$ in $\mathbb{N}_{>0}\setminus H$ has natural density zero. There are an irrational $\theta\in\mathbb R$ and closed arcs $I,J$ in $\mathbb T=\mathbb R/\mathbb Z$. For $\phi:H\to\mathbb T$ given by $\phi(n)=n\theta\bmod 1$,
       $$A_0\subseteq\phi^{-1}(I),\qquad B_0\subseteq\phi^{-1}(J),$$
       $$d\bigl(\phi^{-1}(I)\setminus A_0\bigr)=d\bigl(\phi^{-1}(J)\setminus B_0\bigr)=0.$$
    2. Along the given sequence $\mathbf N$,
       $$d_{\mathbf N}\bigl((\mathbb{N}_{>0}\setminus H)\setminus B_1\bigr)=d_{\mathbf N}(B_0)=0,$$
       and for every $t\in H$,
       $$d_{\mathbf N}\bigl(A\triangle(A-t)\bigr)=d_{\mathbf N}\bigl(B\triangle(B-t)\bigr)=0.$$
       Here $\triangle$ denotes symmetric difference.

## Source or original work

    Ethan Ackelsberg and Florian K. Richter, An inverse theorem for sumsets of sets of positive density in the integers (2026), arXiv version 1, Theorem 1.4 on printed page 5. This gives a conditional answer to Erdős Problems 335.

## Definitions and assumptions

    Write $\mathbb{N}_{>0}=\{1,2,\ldots\}$ and $[M]=\{1,\ldots,M\}$. Let $A,B\subseteq\mathbb{N}_{>0}$ have natural densities $d(A)$ and $d(B)$, where $d(S)=\lim_{M\to\infty}|S\cap[M]|/M$ whenever the limit exists. Assume $d(A)>0$, $d(A)+d(B)<1$, and $B\cap(a\mathbb{N}_{>0}+b)\ne\varnothing$ for every $a,b\in\mathbb{N}_{>0}$.
    
    Let $\mathbf N=(N_s)_{s\ge 1}$ be a sequence in $\mathbb{N}_{>0}$ with $N_s\to\infty$. Write $d_{\mathbf N}(S)=\lim_{s\to\infty}|S\cap[N_s]|/N_s$ whenever the limit exists. Assume the sumset $A+B=\{a+b:a\in A,\ b\in B\}$ satisfies $d_{\mathbf N}(A+B)=d(A)+d(B)$.
