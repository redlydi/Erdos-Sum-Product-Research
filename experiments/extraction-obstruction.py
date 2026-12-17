"""Exact optimal extraction size for the fixed-weight compatibility example."""
from math import comb, log, log2


def largest_compatible(k, r, s):
    total = comb(r, k)
    chosen = slack = 0
    for t in range(min(k,s),-1,-1):
        layer = comb(s,t)*comb(r-s,k-t)
        score = 2*comb(r-k+t,k)-total
        take = layer if score>=0 else min(layer,slack//(-score))
        chosen += take
        slack += take*score
        if take<layer:
            assert score<0 and slack < -score
            break
    assert slack>=0 and 0<chosen<=total
    return total, chosen


if __name__=="__main__":
    print("k rank log2_loss loss_over_k_log2_k")
    for k in (8,16,32,64,128,256,512,1024):
        r=int(k*k/log(k))
        total,chosen=largest_compatible(k,r,k)
        gap=log2(total)-log2(chosen)
        print(k,r,f"{gap:.6f}",f"{gap/(k*log2(k)):.6f}")
