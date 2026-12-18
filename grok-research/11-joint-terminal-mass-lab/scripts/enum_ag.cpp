// Exact joint-terminal histograms for the small-prime hypercube
// with the CRT-aligned additive grid (variable part (sum q, sum r q)).
//
// Different valuation-sum classes kappa are different slope products, so
// their histograms are separate terminals. Within one kappa the aligned
// baselines coincide, so the histograms add.
//
// Also records:
//   * distinct-slope subhistogram (every entry of the word a different slope)
//   * generic / multiset bank: histograms NOT added across different multisets
//   * cube-ratio power-sum bank: histograms added only for equal (sum r, sum r^2)
//
// Usage:
//   enum_ag full <d> <j>
//   enum_ag bin <d> <j> <S> <T>          # balanced-kappa count at one bin
//   enum_ag search <d> <j>               # exact lower bound by local search
//   enum_ag sigma <d> <j> <seed> <trials> <sigmamax>

#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <map>
#include <random>
#include <string>
#include <tuple>
#include <unordered_map>
#include <utility>
#include <vector>

using namespace std;

static const int PRIMES[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};

struct Tup {
  vector<int> r;
  vector<int> kappa;
  vector<int> multi;
  int sumr = 0;
  int sumsq = 0;
  bool distinct = false;
};

static vector<int> slopes_of(int d) {
  int N = 1 << d;
  vector<int> s(N, 1);
  for (int mask = 0; mask < N; ++mask) {
    int r = 1;
    for (int i = 0; i < d; ++i)
      if (mask & (1 << i)) r *= PRIMES[i];
    s[mask] = r;
  }
  return s;
}

static vector<Tup> all_cross_tuples(int d, int j) {
  auto slopes = slopes_of(d);
  int N = 1 << d;
  vector<Tup> out;
  vector<int> idx(j, 0);
  auto push = [&]() {
    Tup t;
    t.r.resize(j);
    t.kappa.assign(d, 0);
    bool all_eq = true;
    for (int a = 0; a < j; ++a) {
      int mask = idx[a];
      t.r[a] = slopes[mask];
      if (a && t.r[a] != t.r[0]) all_eq = false;
      for (int b = 0; b < d; ++b)
        if (mask & (1 << b)) t.kappa[b]++;
      t.sumr += t.r[a];
      t.sumsq += t.r[a] * t.r[a];
    }
    if (all_eq) return;
    t.multi = t.r;
    sort(t.multi.begin(), t.multi.end());
    vector<int> uniq = t.multi;
    uniq.erase(unique(uniq.begin(), uniq.end()), uniq.end());
    t.distinct = (int)uniq.size() == j;
    out.push_back(std::move(t));
  };
  if (j == 0) return out;
  vector<int> rad(j, 0);
  while (true) {
    for (int a = 0; a < j; ++a) idx[a] = rad[a];
    push();
    int p = j - 1;
    while (p >= 0) {
      rad[p]++;
      if (rad[p] < N) break;
      rad[p] = 0;
      --p;
    }
    if (p < 0) break;
  }
  return out;
}

struct HistStats {
  uint64_t ss = 0;
  uint32_t mx = 0;
  int argS = -1, argT = -1;
  uint64_t sum = 0;
};

static HistStats reduce(const uint32_t* acc, size_t n, int Tdim) {
  HistStats h;
  for (size_t i = 0; i < n; ++i) {
    uint32_t v = acc[i];
    if (!v) continue;
    h.sum += v;
    h.ss += uint64_t(v) * v;
    if (v > h.mx) {
      h.mx = v;
      h.argS = (int)(i / Tdim);
      h.argT = (int)(i % Tdim);
    }
  }
  return h;
}

struct Acc {
  vector<uint32_t> a;
  int Tdim = 0;
  int Sdim = 0;
  void init(int S, int T) {
    Sdim = S;
    Tdim = T;
    a.assign((size_t)Sdim * Tdim, 0);
  }
  void clear() { memset(a.data(), 0, a.size() * sizeof(uint32_t)); }
  uint32_t* data() { return a.data(); }
};

static void add_fast(const int* r, int j, int L, uint32_t* A, uint32_t* D, bool dist,
                     int Tdim) {
  if (j == 2) {
    const int r0 = r[0], r1 = r[1];
    for (int q0 = 0; q0 < L; ++q0) {
      for (int q1 = 0; q1 < L; ++q1) {
        int S = q0 + q1;
        int T = r0 * q0 + r1 * q1;
        size_t id = (size_t)S * Tdim + T;
        A[id]++;
        if (dist) D[id]++;
      }
    }
    return;
  }
  if (j == 3) {
    const int r0 = r[0], r1 = r[1], r2 = r[2];
    for (int q0 = 0; q0 < L; ++q0) {
      for (int q1 = 0; q1 < L; ++q1) {
        const int s0 = q0 + q1;
        const int t0 = r0 * q0 + r1 * q1;
        for (int q2 = 0; q2 < L; ++q2) {
          size_t id = (size_t)(s0 + q2) * Tdim + (t0 + r2 * q2);
          A[id]++;
          if (dist) D[id]++;
        }
      }
    }
    return;
  }
  if (j == 4) {
    const int r0 = r[0], r1 = r[1], r2 = r[2], r3 = r[3];
    for (int q0 = 0; q0 < L; ++q0) {
      for (int q1 = 0; q1 < L; ++q1) {
        const int s01 = q0 + q1;
        const int t01 = r0 * q0 + r1 * q1;
        for (int q2 = 0; q2 < L; ++q2) {
          const int s0 = s01 + q2;
          const int t0 = t01 + r2 * q2;
          if (!dist) {
            uint32_t* base = A + (size_t)s0 * Tdim + t0;
            for (int q3 = 0; q3 < L; ++q3) base[(size_t)q3 * Tdim + r3 * q3]++;
          } else {
            for (int q3 = 0; q3 < L; ++q3) {
              size_t id = (size_t)(s0 + q3) * Tdim + (t0 + r3 * q3);
              A[id]++;
              D[id]++;
            }
          }
        }
      }
    }
    return;
  }
  if (j == 5) {
    const int r0 = r[0], r1 = r[1], r2 = r[2], r3 = r[3], r4 = r[4];
    for (int q0 = 0; q0 < L; ++q0)
      for (int q1 = 0; q1 < L; ++q1)
        for (int q2 = 0; q2 < L; ++q2)
          for (int q3 = 0; q3 < L; ++q3) {
            int s0 = q0 + q1 + q2 + q3;
            int t0 = r0 * q0 + r1 * q1 + r2 * q2 + r3 * q3;
            for (int q4 = 0; q4 < L; ++q4) {
              size_t id = (size_t)(s0 + q4) * Tdim + (t0 + r4 * q4);
              A[id]++;
              if (dist) D[id]++;
            }
          }
    return;
  }
  if (j == 6) {
    const int r0 = r[0], r1 = r[1], r2 = r[2], r3 = r[3], r4 = r[4], r5 = r[5];
    for (int q0 = 0; q0 < L; ++q0)
      for (int q1 = 0; q1 < L; ++q1)
        for (int q2 = 0; q2 < L; ++q2)
          for (int q3 = 0; q3 < L; ++q3)
            for (int q4 = 0; q4 < L; ++q4) {
              int s0 = q0 + q1 + q2 + q3 + q4;
              int t0 = r0 * q0 + r1 * q1 + r2 * q2 + r3 * q3 + r4 * q4;
              for (int q5 = 0; q5 < L; ++q5) {
                size_t id = (size_t)(s0 + q5) * Tdim + (t0 + r5 * q5);
                A[id]++;
                if (dist) D[id]++;
              }
            }
    return;
  }
  cerr << "unsupported j\n";
  exit(2);
}

// There is a bug in the non-dist j==4 fast path:
// base[(size_t)q3 * Tdim + r3 * q3] = A[(s0+q3)*Tdim + t0 + r3*q3] ONLY if
// base = A + s0*Tdim + t0 and we add q3*Tdim + r3*q3.
// base[q3*Tdim + r3*q3] = A[s0*Tdim + t0 + q3*Tdim + r3*q3]
// = A[(s0+q3)*Tdim + (t0 + r3*q3)]. YES that is correct.
// Good.

static string kappa_str(const vector<int>& k) {
  string s = "[";
  for (size_t i = 0; i < k.size(); ++i) {
    if (i) s += ",";
    s += to_string(k[i]);
  }
  s += "]";
  return s;
}

static void mode_full(int d, int j) {
  if (j < 2 || j > 6) {
    cerr << "j out of range\n";
    exit(2);
  }
  int N = 1 << d;
  int L = N * N;
  auto tups = all_cross_tuples(d, j);
  int maxr = 1;
  for (int mask = 0; mask < N; ++mask) {
    int r = 1;
    for (int i = 0; i < d; ++i)
      if (mask & (1 << i)) r *= PRIMES[i];
    maxr = max(maxr, r);
  }
  int Sdim = j * (L - 1) + 1;
  int Tdim = j * maxr * (L - 1) + 1;
  size_t cells = (size_t)Sdim * Tdim;
  double gb = cells * 4.0 / (1 << 30);
  uint64_t iters = 1;
  for (int k = 0; k < j; ++k) iters *= (uint64_t)L;
  iters *= (uint64_t)tups.size();
  cerr << "d=" << d << " j=" << j << " N=" << N << " L=" << L
       << " cross_tuples=" << tups.size() << " cells=" << cells
       << " gb=" << gb << " iters=" << iters << "\n";
  if (gb > 1.5) {
    cout << "{\"d\":" << d << ",\"j\":" << j
         << ",\"skipped\":true,\"reason\":\"histogram larger than 1.5GB\"}\n";
    return;
  }
  if (iters > 200000000000ULL) {
    cout << "{\"d\":" << d << ",\"j\":" << j
         << ",\"skipped\":true,\"reason\":\"iteration budget\"}\n";
    return;
  }
  bool track_sub = (gb < 0.08);  // multiset + powersum arrays
  sort(tups.begin(), tups.end(), [](const Tup& a, const Tup& b) {
    if (a.kappa != b.kappa) return a.kappa < b.kappa;
    if (a.sumr != b.sumr) return a.sumr < b.sumr;
    if (a.sumsq != b.sumsq) return a.sumsq < b.sumsq;
    return a.multi < b.multi;
  });

  Acc AK, AD, AM, AC;
  AK.init(Sdim, Tdim);
  AD.init(Sdim, Tdim);
  if (track_sub) {
    AM.init(Sdim, Tdim);
    AC.init(Sdim, Tdim);
  }

  auto t0 = chrono::steady_clock::now();
  uint64_t best_mx = 0, best_ss = 0;
  int bestS = -1, bestT = -1;
  vector<int> bestK;
  uint64_t total_ss = 0, total_dist_ss = 0, total_rep_ss = 0;
  uint32_t global_dist_mx = 0, global_rep_mx = 0;
  int distS = -1, distT = -1, repS = -1, repT = -1;
  vector<int> distK, repK;
  uint64_t generic_mx = 0, generic_ss = 0;
  uint64_t cr_mx = 0, cr_ss = 0;
  uint64_t seen = 0;
  vector<pair<uint64_t, string>> top;

  auto flush_sub = [&](Acc& acc, uint64_t& gmx, uint64_t& gss) {
    if (!track_sub) return;
    auto h = reduce(acc.data(), acc.a.size(), acc.Tdim);
    gss += h.ss;
    if (h.mx > gmx) gmx = h.mx;
    acc.clear();
  };

  size_t i = 0;
  while (i < tups.size()) {
    size_t k0 = i;
    while (i < tups.size() && tups[i].kappa == tups[k0].kappa) ++i;
    // process [k0, i) one powersum / multiset at a time
    AK.clear();
    AD.clear();
    if (track_sub) {
      AM.clear();
      AC.clear();
    }
    size_t p = k0;
    while (p < i) {
      size_t c0 = p;
      while (p < i && tups[p].sumr == tups[c0].sumr && tups[p].sumsq == tups[c0].sumsq)
        ++p;
      size_t m = c0;
      while (m < p) {
        size_t m0 = m;
        while (m < p && tups[m].multi == tups[m0].multi) ++m;
        for (size_t t = m0; t < m; ++t) {
          add_fast(tups[t].r.data(), j, L, AK.data(), AD.data(), tups[t].distinct,
                   Tdim);
          if (track_sub)
            add_fast(tups[t].r.data(), j, L, AM.data(), AM.data(), false, Tdim);
          // The multiset adder above double-counts if dist flag writes both.
          // add_fast(..., D=AM, dist=false) writes only A. Good, A is AM.
          ++seen;
        }
        flush_sub(AM, generic_mx, generic_ss);
      }
      if (track_sub) {
        // powersum group was accumulated into AC? I only filled AM per multiset.
        // Rebuild CR by a dedicated add into AC over [c0, p).
        for (size_t t = c0; t < p; ++t)
          add_fast(tups[t].r.data(), j, L, AC.data(), AC.data(), false, Tdim);
        flush_sub(AC, cr_mx, cr_ss);
      }
    }
    auto hall = reduce(AK.data(), AK.a.size(), Tdim);
    auto hdist = reduce(AD.data(), AD.a.size(), Tdim);
    // repeated = all - distinct, binwise
    uint32_t rep_mx = 0;
    uint64_t rep_ss = 0;
    int rS = -1, rT = -1;
    for (size_t id = 0; id < AK.a.size(); ++id) {
      uint32_t a = AK.a[id];
      uint32_t dv = AD.a[id];
      uint32_t rv = a - dv;
      if (!rv) continue;
      rep_ss += uint64_t(rv) * rv;
      if (rv > rep_mx) {
        rep_mx = rv;
        rS = (int)(id / Tdim);
        rT = (int)(id % Tdim);
      }
    }
    if (hall.sum != (i - k0) * iters / tups.size()) {
      // iters/tups.size() is L^j only if every tuple is cross and L^j fits.
    }
    uint64_t expect = (i - k0);
    for (int k = 0; k < j; ++k) expect *= (uint64_t)L;
    if (hall.sum != expect) {
      cerr << "SUM MISMATCH kappa " << kappa_str(tups[k0].kappa) << " got "
           << hall.sum << " expect " << expect << "\n";
      exit(3);
    }
    total_ss += hall.ss;
    total_dist_ss += hdist.ss;
    total_rep_ss += rep_ss;
    top.push_back({hall.mx, kappa_str(tups[k0].kappa)});
    if (hall.mx > best_mx) {
      best_mx = hall.mx;
      best_ss = hall.ss;
      bestS = hall.argS;
      bestT = hall.argT;
      bestK = tups[k0].kappa;
    }
    if (hdist.mx > global_dist_mx) {
      global_dist_mx = hdist.mx;
      distS = hdist.argS;
      distT = hdist.argT;
      distK = tups[k0].kappa;
    }
    if (rep_mx > global_rep_mx) {
      global_rep_mx = rep_mx;
      repS = rS;
      repT = rT;
      repK = tups[k0].kappa;
    }
  }

  auto t1 = chrono::steady_clock::now();
  double sec = chrono::duration<double>(t1 - t0).count();
  sort(top.begin(), top.end(), [](auto& a, auto& b) { return a.first > b.first; });
  cout << "{";
  cout << "\"d\":" << d << ",\"j\":" << j << ",\"N\":" << N << ",\"L\":" << L;
  cout << ",\"cross_tuples\":" << tups.size();
  cout << ",\"max_count\":" << best_mx;
  cout << ",\"max_S\":" << bestS << ",\"max_T\":" << bestT;
  cout << ",\"max_kappa\":" << kappa_str(bestK);
  cout << ",\"max_kappa_ss\":" << best_ss;
  cout << ",\"ss_cross\":" << total_ss;
  cout << ",\"max_dist\":" << global_dist_mx;
  cout << ",\"dist_S\":" << distS << ",\"dist_T\":" << distT;
  cout << ",\"dist_kappa\":" << (distK.empty() ? string("[]") : kappa_str(distK));
  cout << ",\"ss_dist\":" << total_dist_ss;
  cout << ",\"max_rep\":" << global_rep_mx;
  cout << ",\"rep_S\":" << repS << ",\"rep_T\":" << repT;
  cout << ",\"rep_kappa\":" << (repK.empty() ? string("[]") : kappa_str(repK));
  cout << ",\"ss_rep\":" << total_rep_ss;
  if (track_sub) {
    cout << ",\"generic_max\":" << generic_mx << ",\"generic_ss\":" << generic_ss;
    cout << ",\"cr_max\":" << cr_mx << ",\"cr_ss\":" << cr_ss;
  } else {
    cout << ",\"generic_max\":null,\"generic_ss\":null,\"cr_max\":null,\"cr_ss\":null";
  }
  cout << ",\"seconds\":" << sec;
  cout << ",\"top_kappas\":[";
  int nt = min(8, (int)top.size());
  for (int t = 0; t < nt; ++t) {
    if (t) cout << ",";
    cout << "{\"count\":" << top[t].first << ",\"kappa\":" << top[t].second << "}";
  }
  cout << "]}\n";
  cerr << "done d=" << d << " j=" << j << " max=" << best_mx << " in " << sec << "s\n";
}

static int64_t count_bin_one(const int* r, int j, int L, int64_t S, int64_t T) {
  // j == 4 specialized pivot. General j uses odometer with early abort via free vars.
  if (j != 4) {
    cerr << "bin count implemented for j=4\n";
    exit(2);
  }
  int p = -1, o = -1;
  for (int i = 0; i < 4 && p < 0; ++i)
    for (int k = i + 1; k < 4; ++k)
      if (r[i] != r[k]) {
        p = i;
        o = k;
        break;
      }
  if (p < 0) return 0;
  int fr[2], nf = 0;
  for (int i = 0; i < 4; ++i)
    if (i != p && i != o) fr[nf++] = i;
  int64_t det = (int64_t)r[p] - r[o];
  int64_t cnt = 0;
  for (int a = 0; a < L; ++a) {
    for (int b = 0; b < L; ++b) {
      int qs[2] = {a, b};
      int64_t sf = 0, tf = 0;
      for (int t = 0; t < 2; ++t) {
        sf += qs[t];
        tf += (int64_t)r[fr[t]] * qs[t];
      }
      int64_t rhs_s = S - sf;
      int64_t rhs_t = T - tf;
      int64_t num = rhs_t - (int64_t)r[o] * rhs_s;
      if (num % det) continue;
      int64_t qp = num / det;
      int64_t qo = rhs_s - qp;
      if ((uint64_t)qp < (uint64_t)L && (uint64_t)qo < (uint64_t)L) cnt++;
    }
  }
  return cnt;
}

static vector<Tup> balanced_tuples(int d, int j, int level) {
  auto all = all_cross_tuples(d, j);
  vector<Tup> out;
  for (auto& t : all) {
    bool ok = true;
    for (int v : t.kappa)
      if (v != level) ok = false;
    if (ok) out.push_back(std::move(t));
  }
  return out;
}

static int64_t count_bin_class(const vector<Tup>& tups, int j, int L, int64_t S,
                              int64_t T) {
  int64_t c = 0;
  for (auto& t : tups) c += count_bin_one(t.r.data(), j, L, S, T);
  return c;
}

static void mode_bin(int d, int j, int64_t S, int64_t T) {
  int N = 1 << d;
  int L = N * N;
  int level = j / 2;
  auto tups = balanced_tuples(d, j, level);
  auto t0 = chrono::steady_clock::now();
  int64_t c = count_bin_class(tups, j, L, S, T);
  double sec = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  cout << "{\"d\":" << d << ",\"j\":" << j << ",\"N\":" << N << ",\"L\":" << L
       << ",\"level\":" << level << ",\"tuples\":" << tups.size() << ",\"S\":" << S
       << ",\"T\":" << T << ",\"count\":" << c << ",\"seconds\":" << sec
       << ",\"kind\":\"exact_bin\"}\n";
}

static void mode_search(int d, int j) {
  if (j != 4) {
    cerr << "search implemented for j=4\n";
    exit(2);
  }
  int N = 1 << d;
  int L = N * N;
  int level = j / 2;
  auto tups = balanced_tuples(d, j, level);
  cerr << "search d=" << d << " balanced tuples " << tups.size() << " L=" << L << "\n";
  // Mean of (S, T) under uniform q and uniform tuples in the class.
  long double sumS = 0, sumT = 0;
  long double n = (long double)tups.size();
  for (auto& t : tups) {
    sumS += j * (L - 1) / 2.0L;
    for (int v : t.r) sumT += v * (L - 1) / 2.0L;
  }
  int S0 = (int)llround(sumS / n);
  int64_t T0 = (int64_t)llround(sumT / n);
  auto eval = [&](int S, int64_t T) { return count_bin_class(tups, j, L, S, T); };
  auto t0 = chrono::steady_clock::now();
  int bestS = S0;
  int64_t bestT = T0;
  int64_t best = eval(bestS, bestT);
  cerr << "center " << bestS << " " << bestT << " count " << best << "\n";
  // Coordinate hill climb with a few step sizes, from the center and from
  // several deterministic shifts. Every evaluation is exact.
  vector<pair<int, int64_t>> starts = {{0, 0}, {-4, 0}, {4, 0}, {0, -20}, {0, 20},
                                       {-8, -40}, {8, 40}, {2, -10}, {-2, 15}};
  for (auto [ds, dt] : starts) {
    int S = S0 + ds;
    int64_t T = T0 + dt;
    if (S < 0) S = 0;
    if (T < 0) T = 0;
    int64_t cur = eval(S, T);
    bool moved = true;
    int guard = 0;
    while (moved && guard < 40) {
      moved = false;
      ++guard;
      int64_t local = cur;
      int nS = S;
      int64_t nT = T;
      int steps[] = {1, 2, 5, 10, 20};
      for (int st : steps) {
        const int Sd[] = {st, -st, 0, 0, st, -st};
        const int Td[] = {0, 0, st, -st, st, -st};
        for (int k = 0; k < 6; ++k) {
          int SS = S + Sd[k];
          int64_t TT = T + (int64_t)Td[k] * max(1, (int)(T0 / max(L, 1)));
          // Also try pure T steps of size st * maxr-ish: use st * L / 4
          if (Sd[k] == 0) TT = T + (int64_t)st * max(1, L / 8);
          if (Sd[k] == 0 && Td[k] < 0) TT = T - (int64_t)st * max(1, L / 8);
          if (SS < 0 || TT < 0) continue;
          int64_t v = eval(SS, TT);
          if (v > local) {
            local = v;
            nS = SS;
            nT = TT;
          }
        }
      }
      if (local > cur) {
        cur = local;
        S = nS;
        T = nT;
        moved = true;
        cerr << "  climb " << S << " " << T << " -> " << cur << "\n";
      }
    }
    if (cur > best) {
      best = cur;
      bestS = S;
      bestT = T;
    }
  }
  double sec = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  cout << "{\"d\":" << d << ",\"j\":" << j << ",\"N\":" << N << ",\"L\":" << L
       << ",\"level\":" << level << ",\"tuples\":" << tups.size()
       << ",\"center_S\":" << S0 << ",\"center_T\":" << T0
       << ",\"best_S\":" << bestS << ",\"best_T\":" << bestT
       << ",\"count\":" << best
       << ",\"kind\":\"exact_lower_bound\",\"seconds\":" << sec << "}\n";
  cerr << "search best " << best << " at " << bestS << "," << bestT << " in " << sec
       << "s\n";
}

static void mode_sigma(int d, int j, uint64_t seed, int trials, int sigmamax) {
  if (!(d == 2 && j == 4)) {
    cerr << "sigma search is for the d=2 j=4 benchmark\n";
    exit(2);
  }
  int N = 1 << d;
  int L = N * N;
  auto slopes = slopes_of(d);
  // Per-line positive integer steps. Histograms are separated by valuation
  // class: different classes have different slope products.
  mt19937_64 rng(seed);
  uniform_int_distribution<int> dist(1, sigmamax);
  const int Kcap = j + 1;
  auto eval_sigma = [&](const array<int, 4>& sig) {
    int maxr = 0;
    for (int m = 0; m < N; ++m) maxr = max(maxr, slopes[m]);
    int Sdim = j * sigmamax * (L - 1) + 1;
    int Tdim = j * maxr * sigmamax * (L - 1) + 1;
    vector<uint32_t> acc((size_t)Kcap * Kcap * (size_t)Sdim * Tdim, 0);
    uint32_t mx = 0;
    for (int a = 0; a < N; ++a)
      for (int b = 0; b < N; ++b)
        for (int c = 0; c < N; ++c)
          for (int e = 0; e < N; ++e) {
            int rs[4] = {slopes[a], slopes[b], slopes[c], slopes[e]};
            int sg[4] = {sig[a], sig[b], sig[c], sig[e]};
            int masks[4] = {a, b, c, e};
            if (rs[0] == rs[1] && rs[1] == rs[2] && rs[2] == rs[3]) continue;
            int k0 = 0, k1 = 0;
            for (int t = 0; t < 4; ++t) {
              k0 += (masks[t] & 1) ? 1 : 0;
              k1 += (masks[t] & 2) ? 1 : 0;
            }
            uint32_t* base =
                acc.data() + ((size_t)k0 * Kcap + k1) * (size_t)Sdim * Tdim;
            for (int q0 = 0; q0 < L; ++q0) {
              int s0 = sg[0] * q0;
              int t0 = rs[0] * s0;
              for (int q1 = 0; q1 < L; ++q1) {
                int s1 = s0 + sg[1] * q1;
                int t1 = t0 + rs[1] * sg[1] * q1;
                for (int q2 = 0; q2 < L; ++q2) {
                  int s2 = s1 + sg[2] * q2;
                  int t2 = t1 + rs[2] * sg[2] * q2;
                  for (int q3 = 0; q3 < L; ++q3) {
                    int S = s2 + sg[3] * q3;
                    int Tv = t2 + rs[3] * sg[3] * q3;
                    uint32_t nv = ++base[(size_t)S * Tdim + Tv];
                    if (nv > mx) mx = nv;
                  }
                }
              }
            }
          }
    return mx;
  };
  array<int, 4> base{1, 1, 1, 1};
  auto t0 = chrono::steady_clock::now();
  uint32_t base_mx = eval_sigma(base);
  uint32_t best = base_mx;
  array<int, 4> bests = base;
  int tried = 1;
  for (int t = 0; t < trials; ++t) {
    array<int, 4> sg;
    for (int i = 0; i < 4; ++i) sg[i] = dist(rng);
    uint32_t v = eval_sigma(sg);
    ++tried;
    if (v > best) {
      best = v;
      bests = sg;
      cerr << "sigma improve " << v << " sig " << sg[0] << "," << sg[1] << ","
           << sg[2] << "," << sg[3] << "\n";
    }
  }
  double sec = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  cout << "{\"d\":2,\"j\":4,\"base_count\":" << base_mx << ",\"best_count\":" << best
       << ",\"best_sigma\":[" << bests[0] << "," << bests[1] << "," << bests[2] << ","
       << bests[3] << "],\"trials\":" << tried << ",\"sigmamax\":" << sigmamax
       << ",\"seed\":" << seed << ",\"seconds\":" << sec
       << ",\"kind\":\"sigma_search\"}\n";
}

static void mode_peaks(int d, int j) {
  if (j < 2 || j > 6) {
    cerr << "j out of range\n";
    exit(2);
  }
  int N = 1 << d;
  int L = N * N;
  auto tups = all_cross_tuples(d, j);
  int maxr = 1;
  for (int v : slopes_of(d)) maxr = max(maxr, v);
  int Sdim = j * (L - 1) + 1;
  int Tdim = j * maxr * (L - 1) + 1;
  double gb = (double)Sdim * Tdim * 4.0 / (1 << 30);
  if (gb > 1.5) {
    cout << "{\"kind\":\"peak_sums\",\"skipped\":true}\n";
    return;
  }
  uint64_t iters = 1;
  for (int k = 0; k < j; ++k) iters *= (uint64_t)L;
  iters *= (uint64_t)tups.size();
  if (iters > 200000000000ULL) {
    cout << "{\"kind\":\"peak_sums\",\"skipped\":true,\"reason\":\"budget\"}\n";
    return;
  }
  Acc H;
  H.init(Sdim, Tdim);
  struct Agg {
    uint64_t peak_sum = 0;
    uint32_t best = 0;
    int n = 0;
    int n_sat = 0;
    int bestS = -1, bestT = -1;
  };
  map<string, Agg> by;
  uint64_t pivot = 1;
  for (int k = 0; k < j - 2; ++k) pivot *= (uint64_t)L;
  auto t0 = chrono::steady_clock::now();
  uint64_t global_sum = 0;
  uint32_t global_best = 0;
  int n_sat = 0;
  for (auto& t : tups) {
    H.clear();
    add_fast(t.r.data(), j, L, H.data(), nullptr, false, Tdim);
    uint32_t mx = 0;
    int aS = -1, aT = -1;
    for (int s = 0; s < Sdim; ++s) {
      uint32_t* row = H.data() + (size_t)s * Tdim;
      for (int tv = 0; tv < Tdim; ++tv) {
        if (row[tv] > mx) {
          mx = row[tv];
          aS = s;
          aT = tv;
        }
      }
    }
    string key = kappa_str(t.kappa);
    Agg& g = by[key];
    g.peak_sum += mx;
    g.n++;
    if (mx > g.best) {
      g.best = mx;
      g.bestS = aS;
      g.bestT = aT;
    }
    if (mx == pivot) {
      g.n_sat++;
      n_sat++;
    }
    global_sum += mx;
    if (mx > global_best) global_best = mx;
  }
  double sec = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  vector<pair<uint64_t, string>> top;
  for (auto& kv : by) top.push_back({kv.second.peak_sum, kv.first});
  sort(top.begin(), top.end(), [](auto& a, auto& b) { return a.first > b.first; });
  cout << "{\"kind\":\"peak_sums\",\"d\":" << d << ",\"j\":" << j << ",\"N\":" << N
       << ",\"L\":" << L << ",\"pivot\":" << pivot << ",\"tuples\":" << tups.size()
       << ",\"peak_sum\":" << global_sum << ",\"max_tuple\":" << global_best
       << ",\"n_saturated\":" << n_sat << ",\"seconds\":" << sec << ",\"top\":[";
  int nt = min(6, (int)top.size());
  for (int i = 0; i < nt; ++i) {
    const Agg& g = by[top[i].second];
    if (i) cout << ",";
    cout << "{\"kappa\":" << top[i].second << ",\"peak_sum\":" << g.peak_sum
         << ",\"n\":" << g.n << ",\"best\":" << g.best << ",\"n_sat\":" << g.n_sat
         << ",\"best_S\":" << g.bestS << ",\"best_T\":" << g.bestT << "}";
  }
  cout << "]}\n";
  cerr << "peaks d=" << d << " j=" << j << " sum=" << global_sum << " in " << sec
       << "s\n";
}

// Exact per-line translations of the d=2, j=4 balanced class.
// Different multisets of one product are shifted by sum m_i beta_i.
static void mode_shifts(int box) {
  const int d = 2, j = 4, N = 4, L = 16;
  auto slopes = slopes_of(d);
  // Three multisets inside kappa (2,2): {1,1,6,6}, {2,2,3,3}, {1,2,3,6}.
  struct Pack {
    vector<int> multi;
    map<pair<int, int>, uint32_t> h;
    uint32_t mx = 0;
    int mS = -1, mT = -1;
  };
  vector<Pack> packs(3);
  packs[0].multi = {1, 1, 6, 6};
  packs[1].multi = {2, 2, 3, 3};
  packs[2].multi = {1, 2, 3, 6};
  auto match = [](const vector<int>& a, const vector<int>& b) {
    return a == b;
  };
  for (int a = 0; a < N; ++a)
    for (int b = 0; b < N; ++b)
      for (int c = 0; c < N; ++c)
        for (int e = 0; e < N; ++e) {
          int rs[4] = {slopes[a], slopes[b], slopes[c], slopes[e]};
          int masks[4] = {a, b, c, e};
          int k0 = 0, k1 = 0;
          for (int t = 0; t < 4; ++t) {
            k0 += masks[t] & 1;
            k1 += (masks[t] & 2) ? 1 : 0;
          }
          if (k0 != 2 || k1 != 2) continue;
          vector<int> multi(rs, rs + 4);
          sort(multi.begin(), multi.end());
          Pack* p = nullptr;
          for (auto& pk : packs)
            if (match(pk.multi, multi)) p = &pk;
          if (!p) continue;
          for (int q0 = 0; q0 < L; ++q0)
            for (int q1 = 0; q1 < L; ++q1)
              for (int q2 = 0; q2 < L; ++q2)
                for (int q3 = 0; q3 < L; ++q3) {
                  int S = q0 + q1 + q2 + q3;
                  int T = rs[0] * q0 + rs[1] * q1 + rs[2] * q2 + rs[3] * q3;
                  uint32_t nv = ++p->h[{S, T}];
                  if (nv > p->mx) {
                    p->mx = nv;
                    p->mS = S;
                    p->mT = T;
                  }
                }
        }
  auto apply = [&](const array<int, 4>& beta) {
    // lines in slope order 1,2,3,6 have masks 0,1,2,3 and betas in that mask order
    // mask 0 slope 1, mask 1 slope 2, mask 2 slope 3, mask 3 slope 6.
    auto shift_of = [&](const vector<int>& multi) {
      int s = 0, t = 0;
      for (int r : multi) {
        int mask = 0;
        int rr = r;
        // slope 1->0, 2->1, 3->2, 6->3
        if (rr == 1) mask = 0;
        else if (rr == 2) mask = 1;
        else if (rr == 3) mask = 2;
        else mask = 3;
        s += beta[mask];
        t += rr * beta[mask];
      }
      return pair<int, int>(s, t);
    };
    unordered_map<uint64_t, uint32_t> acc;
    acc.reserve(20000);
    uint32_t mx = 0;
    const int OFF = 100000;
    for (auto& p : packs) {
      auto sh = shift_of(p.multi);
      for (auto& kv : p.h) {
        int S = kv.first.first + sh.first;
        int T = kv.first.second + sh.second;
        uint64_t key = (uint64_t)(S + OFF) << 32 | (uint32_t)(T + OFF);
        uint32_t nv = acc[key] += kv.second;
        if (nv > mx) mx = nv;
      }
    }
    return mx;
  };
  array<int, 4> zero{0, 0, 0, 0};
  uint32_t z = apply(zero);
  if (z != 3192) {
    cerr << "shift zero-check failed: " << z << "\n";
    exit(3);
  }
  uint32_t best = z;
  array<int, 4> bestb = zero;
  auto t0 = chrono::steady_clock::now();
  int tried = 0;
  for (int a = -box; a <= box; ++a)
    for (int b = -box; b <= box; ++b)
      for (int c = -box; c <= box; ++c)
        for (int e = -box; e <= box; ++e) {
          array<int, 4> beta{a, b, c, e};
          uint32_t v = apply(beta);
          ++tried;
          if (v > best) {
            best = v;
            bestb = beta;
          }
        }
  double sec = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  uint64_t upper = 0;
  for (auto& p : packs) upper += p.mx;
  cout << "{\"kind\":\"shift_search\",\"d\":2,\"j\":4,\"box\":" << box
       << ",\"trials\":" << tried << ",\"zero_count\":" << z
       << ",\"best_count\":" << best << ",\"best_beta\":[" << bestb[0] << ","
       << bestb[1] << "," << bestb[2] << "," << bestb[3]
       << "],\"peak_sum_upper\":" << upper << ",\"seconds\":" << sec
       << ",\"packs\":[";
  for (int i = 0; i < 3; ++i) {
    if (i) cout << ",";
    cout << "{\"multi\":[" << packs[i].multi[0] << "," << packs[i].multi[1] << ","
         << packs[i].multi[2] << "," << packs[i].multi[3] << "],\"max\":" << packs[i].mx
         << ",\"S\":" << packs[i].mS << ",\"T\":" << packs[i].mT
         << ",\"bins\":" << packs[i].h.size() << "}";
  }
  cout << "]}\n";
  cerr << "shifts best " << best << " beta " << bestb[0] << "," << bestb[1] << ","
       << bestb[2] << "," << bestb[3] << " in " << sec << "s\n";
}

static void mode_grid(int sigmamax) {
  const int d = 2, j = 4, N = 4, L = 16;
  auto slopes = slopes_of(d);
  int maxr = 0;
  for (int v : slopes) maxr = max(maxr, v);
  const int Kcap = j + 1;
  auto eval_sigma = [&](const array<int, 4>& sig) {
    int Sdim = j * sigmamax * (L - 1) + 1;
    int Tdim = j * maxr * sigmamax * (L - 1) + 1;
    vector<uint32_t> acc((size_t)Kcap * Kcap * (size_t)Sdim * Tdim, 0);
    uint32_t mx = 0;
    int winS = -1, winT = -1, wk0 = -1, wk1 = -1;
    for (int a = 0; a < N; ++a)
      for (int b = 0; b < N; ++b)
        for (int c = 0; c < N; ++c)
          for (int e = 0; e < N; ++e) {
            int rs[4] = {slopes[a], slopes[b], slopes[c], slopes[e]};
            int sg[4] = {sig[a], sig[b], sig[c], sig[e]};
            int masks[4] = {a, b, c, e};
            if (rs[0] == rs[1] && rs[1] == rs[2] && rs[2] == rs[3]) continue;
            int k0 = 0, k1 = 0;
            for (int t = 0; t < 4; ++t) {
              k0 += masks[t] & 1;
              k1 += (masks[t] & 2) ? 1 : 0;
            }
            uint32_t* base =
                acc.data() + ((size_t)k0 * Kcap + k1) * (size_t)Sdim * Tdim;
            for (int q0 = 0; q0 < L; ++q0) {
              int s0 = sg[0] * q0;
              int t0 = rs[0] * s0;
              for (int q1 = 0; q1 < L; ++q1) {
                int s1 = s0 + sg[1] * q1;
                int t1 = t0 + rs[1] * sg[1] * q1;
                for (int q2 = 0; q2 < L; ++q2) {
                  int s2 = s1 + sg[2] * q2;
                  int t2 = t1 + rs[2] * sg[2] * q2;
                  for (int q3 = 0; q3 < L; ++q3) {
                    int S = s2 + sg[3] * q3;
                    int Tv = t2 + rs[3] * sg[3] * q3;
                    uint32_t nv = ++base[(size_t)S * Tdim + Tv];
                    if (nv > mx) {
                      mx = nv;
                      winS = S;
                      winT = Tv;
                      wk0 = k0;
                      wk1 = k1;
                    }
                  }
                }
              }
            }
          }
    return tuple<uint32_t, int, int, int, int>(mx, winS, winT, wk0, wk1);
  };
  auto t0 = chrono::steady_clock::now();
  uint32_t best = 0;
  array<int, 4> bests{1, 1, 1, 1};
  int bS = -1, bT = -1, bk0 = -1, bk1 = -1;
  int tried = 0;
  uint32_t base_mx = 0;
  for (int a = 1; a <= sigmamax; ++a)
    for (int b = 1; b <= sigmamax; ++b)
      for (int c = 1; c <= sigmamax; ++c)
        for (int e = 1; e <= sigmamax; ++e) {
          array<int, 4> sg{a, b, c, e};
          auto got = eval_sigma(sg);
          uint32_t v = get<0>(got);
          ++tried;
          if (a == 1 && b == 1 && c == 1 && e == 1) base_mx = v;
          if (v > best) {
            best = v;
            bests = sg;
            bS = get<1>(got);
            bT = get<2>(got);
            bk0 = get<3>(got);
            bk1 = get<4>(got);
            cerr << "grid " << v << " sig " << a << "," << b << "," << c << "," << e
                 << "\n";
          }
        }
  double sec = chrono::duration<double>(chrono::steady_clock::now() - t0).count();
  cout << "{\"kind\":\"sigma_grid\",\"d\":2,\"j\":4,\"sigmamax\":" << sigmamax
       << ",\"trials\":" << tried << ",\"base_count\":" << base_mx
       << ",\"best_count\":" << best << ",\"best_sigma\":[" << bests[0] << ","
       << bests[1] << "," << bests[2] << "," << bests[3] << "],\"best_S\":" << bS
       << ",\"best_T\":" << bT << ",\"best_kappa\":[" << bk0 << "," << bk1
       << "],\"seconds\":" << sec << "}\n";
}

int main(int argc, char** argv) {
  ios::sync_with_stdio(false);
  cin.tie(nullptr);
  if (argc < 2) {
    cerr << "usage: enum_ag full|bin|search|sigma|peaks|shifts|grid ...\n";
    return 2;
  }
  string mode = argv[1];
  if (mode == "full") {
    if (argc != 4) return 2;
    mode_full(stoi(argv[2]), stoi(argv[3]));
  } else if (mode == "bin") {
    if (argc != 6) return 2;
    mode_bin(stoi(argv[2]), stoi(argv[3]), stoll(argv[4]), stoll(argv[5]));
  } else if (mode == "search") {
    if (argc != 4) return 2;
    mode_search(stoi(argv[2]), stoi(argv[3]));
  } else if (mode == "sigma") {
    if (argc != 7) return 2;
    mode_sigma(stoi(argv[2]), stoi(argv[3]), stoull(argv[4]), stoi(argv[5]),
               stoi(argv[6]));
  } else if (mode == "peaks") {
    if (argc != 4) return 2;
    mode_peaks(stoi(argv[2]), stoi(argv[3]));
  } else if (mode == "shifts") {
    int box = argc >= 3 ? stoi(argv[2]) : 8;
    mode_shifts(box);
  } else if (mode == "grid") {
    int sm = argc >= 3 ? stoi(argv[2]) : 3;
    mode_grid(sm);
  } else {
    cerr << "unknown mode\n";
    return 2;
  }
  return 0;
}
