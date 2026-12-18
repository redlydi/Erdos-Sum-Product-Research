# An explicit necessary size cutoff for any fixed-m unrestricted Slopes bound

Let $0<\rho=1/300000$. If at a given moment $m$ a universal threshold $N_0(m)$ exists after which every rational Slopes configuration passes $E_m(U)<N^{-2\rho m}$, then the threshold must exceed a doubly exponential scale. In fact for **every** integer $m\ge (16/\rho)^2$ there is an $N$ with
$$
 N\ge \exp\exp((\rho/16)m\log m)
$$
at which even *every selectable law* on the constructed full coordinates has $E_m>N^{-2\rho m}$. Asymptotically along any unbounded sequence of moments having a finite universal threshold,
$$
 \liminf\frac{\log\log N_0(m)}{m\log m}\ge2\rho.
$$
This specializes the moment-adapted prime-block support idea of [Round XI](dot-ac-round-11-universal-large-moment-tail.md) to an explicit lower bound on the fixed-m size threshold. It does not show that a threshold is infinite for even one fixed $m$.

**Finite construction.** All logs are natural. Take $q\ge2$, $g\ge2$ integer, split the first $gq$ primes into $g$ blocks of size $q$ and let a slope be the product of one selected prime from each block. This gives exactly $N=q^g$ true distinct positive integer slopes, of maximum $V\le p_{gq}^g$. Index slopes by $j=0,\ldots,N-1$. Use $x=jN^2+k$, $y=j(1+N^3V)+r_j x$, $1\le k\le N^2$. Both coordinates are globally distinct and each row has the prescribed slope. The aggregate abscissa takes at most $1+mN^3$ values, the aggregate ordinate at most $1+3mN^4V$, and every prime exponent of the product is in $[0,m]$. Therefore every law has collision probability at least $1/Q$, where
$$
 Q\le 8m^2 N^7 p_{gq}^{\,g}(m+1)^{gq}.
$$
No independence of output coordinates enters this support bound.

For an elementary prime bound, $2^a\le\binom{2a}a\le(2a)^{\pi(2a)}$ since each prime's power in the binomial is at most $2a$ by the factorial formula. Taking $a=\lfloor k^2/2\rfloor$ yields $p_k\le k^2$ for $k\ge32$ (then $a\log2\ge k\log(2a)$). Taking $a=\lceil4 k\log(2k)\rceil$ yields $p_k\ll k\log(2k)$ asymptotically.

**Explicit choice.** Let $q=\lfloor\sqrt m\rfloor$, $g=\lfloor\exp((\rho/4)m\log q)\rfloor$. Our range of $m$ ensures $q\ge m^{1/3}$, $gq\ge32$, $(\log8+2\log m)/(g\log q)\le1$, and $\log(m+1)/\log q\le4$. Hence
$$
 \frac{\log Q}{\log N}
 \le 8 +2\frac{\log(gq)}{\log q}
       +q\frac{\log(m+1)}{\log q}
 \le 10 + (\rho/2)m +4\sqrt m < 2\rho m.
$$
The strict final inequality follows already from $4\sqrt m\le\rho m/4$ and $10<\rho m$. Moreover $\log\log N=\log g+\log\log q\ge(\rho/4)m\log q-\log 2+\log\log q\ge (\rho/16)m\log m$ with this same explicit range. Thus the finite lower bound holds with no unspecified comparison constants.

**Leading coefficient.** Fix any $0<\epsilon<2\rho$, now take $q=\lfloor m/(\log m)^2\rfloor$ and $g=\lfloor\exp((2\rho-\epsilon)m\log q)\rfloor$. Since $\log p_{gq}\le\log(gq)+O(\log\log(2gq))$, the prime-height contribution $\log p_{gq}/\log q\le(2\rho-\epsilon)m+o(m)$. The product-exponent cost $q\log(m+1)/\log q=o(m)$. All other terms are $o(m)$, whence $Q<N^{2\rho m}$ for sufficiently large $m$. Finally $\log\log N/(m\log m)\longrightarrow 2\rho-\epsilon$. Let $\epsilon\downarrow0$ after taking the liminf. The quantifiers matter: the size constructed here varies with $m$; it provides no arbitrarily large sequence of failing sizes for a single fixed $m$.
