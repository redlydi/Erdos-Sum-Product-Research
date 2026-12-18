import Std
/-! Genuine finite layout extraction for the affine-collision reduction.
The hypotheses are physical lists of representations, not quotient labels. -/
namespace AffineCollision.Layout

private theorem length_le_of_nodup_subset [DecidableEq α] (l u : List α)
    (hn : l.Nodup) (hs : ∀ a ∈ l, a ∈ u) : l.length ≤ u.length := by
  induction l generalizing u with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨l₁,l₂,_,he,_⟩ := List.exists_erase_eq (hs a (by simp))
    have hnd := List.nodup_cons.mp hn
    have hh : ∀ b ∈ xs, b ∈ l₁ ++ l₂ := by
      intro b hb
      have hib := hs b (by simp [hb])
      have hne : b ≠ a := by
        intro hp
        cases hp
        exact hnd.1 hb
      rw [he] at hib
      simpa [List.mem_append,hne] using hib
    have h := ih _ hnd.2 hh
    rw [he]
    simp only [List.length_append,List.length_cons] at h ⊢
    omega

private theorem nodup_map_on (f : α → β) (l : List α) (hn : l.Nodup)
    (hf : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hn' := List.nodup_cons.mp hn
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih hn'.2 (fun x hx y hy => hf x (by simp [hx]) y (by simp [hy]))⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    have : b = a := hf b (by simp [hb]) a (by simp) he
    exact hn'.1 (this ▸ hb)

private theorem filter_map_length (l : List α) (f : α → β) (p : β → Bool) :
    (l.filter (fun x => p (f x))).length = ((l.map f).filter p).length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    by_cases h : p (f a) = true <;> simp [h,ih]

private theorem filter_cover_length (l : List α) (p q : α → Bool)
    (h : ∀ a ∈ l, p a = true ∨ q a = true) :
    l.length ≤ (l.filter p).length + (l.filter q).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hi := ih (fun x hx => h x (by simp [hx]))
    have ha := h a (by simp)
    by_cases hp : p a = true <;> by_cases hq : q a = true <;>
      simp [hp, hq] at * <;> omega

/-- At most two choices in a physical row are spoiled by each forbidden endpoint:
one on the departing side and one on the arriving side. -/
theorem exists_fresh_edge [DecidableEq α] (used : List α) (src : List (α × α))
    (hl : (src.map Prod.fst).Nodup) (hr : (src.map Prod.snd).Nodup)
    (hlarge : 2 * used.length < src.length) :
    ∃ e ∈ src, e.1 ∉ used ∧ e.2 ∉ used := by
  classical
  apply Classical.byContradiction
  intro hnone
  let p : α → Bool := fun x => decide (x ∈ used)
  have hc : ∀ e ∈ src, p e.1 = true ∨ p e.2 = true := by
    intro e he
    by_cases hx : e.1 ∈ used
    · exact Or.inl (by simp [p,hx])
    · right
      have hy : e.2 ∈ used := Classical.byContradiction (fun hy => hnone ⟨e,he,hx,hy⟩)
      simp [p,hy]
  have hcount := filter_cover_length src (fun e => p e.1) (fun e => p e.2) hc
  rw [filter_map_length src Prod.fst p,filter_map_length src Prod.snd p] at hcount
  have hb (l : List α) (hn : l.Nodup) : (l.filter p).length ≤ used.length := by
    apply length_le_of_nodup_subset _ _ (List.filter_sublist.nodup hn)
    intro a ha
    simpa [p] using (List.mem_filter.mp ha).2
  have h1 := hb _ hl
  have h2 := hb _ hr
  omega

/-- Physical endpoints, each selected pair contributes its two addressed endpoints. -/
def endpoints : List (α × α) → List α
  | [] => []
  | e :: l => e.1 :: e.2 :: endpoints l

@[simp] theorem endpoints_length (l : List (α × α)) :
    (endpoints l).length = 2 * l.length := by
  induction l with
  | nil => simp [endpoints]
  | cons e l ih => simp only [endpoints,List.length_cons,ih]; omega

@[simp] theorem endpoints_append (l u : List (α × α)) :
    endpoints (l ++ u) = endpoints l ++ endpoints u := by
  induction l <;> simp [endpoints, *]

/-- Greedy distinct-endpoint update. The list order is immaterial: we append each
chosen edge after the choices made in the recursive call. -/
theorem choose_row [DecidableEq α] (src : List (α × α))
    (hl : (src.map Prod.fst).Nodup) (hr : (src.map Prod.snd).Nodup)
    (hedge : ∀ e ∈ src, e.1 ≠ e.2)
    (q : Nat) (used : List α) (hu : used.Nodup)
    (hlarge : 2 * (used.length + 2*q) < src.length) :
    ∃ out : List (α × α), out.length = q ∧ (∀ e ∈ out, e ∈ src) ∧
      (endpoints out ++ used).Nodup := by
  induction q generalizing used with
  | zero => exact ⟨[],rfl,by simp,by simpa [endpoints] using hu⟩
  | succ q ih =>
    obtain ⟨e,he,hx,hy⟩ := exists_fresh_edge used src hl hr (by omega)
    have hu' : (e.1 :: e.2 :: used).Nodup :=
      List.nodup_cons.mpr ⟨by
        intro hm
        rcases List.mem_cons.mp hm with hm|hm
        · exact hedge e he hm
        · exact hx hm,
        List.nodup_cons.mpr ⟨hy,hu⟩⟩
    obtain ⟨out,hq,hout,hvalid⟩ := ih _ hu' (by simp only [List.length_cons]; omega)
    refine ⟨out ++ [e],by simp [hq],?_,?_⟩
    · intro a ha
      rcases List.mem_append.mp ha with ha|ha
      · exact hout a ha
      · have hb : a = e := by simpa using ha
        exact hb ▸ he
    · simpa [endpoints,List.append_assoc] using hvalid

/-- The selected row lists remain in the specified order. Physical endpoint
bookkeeping uses the reverse row order solely to avoid pointless permutations. -/
def allEndpoints : List (List (α × α)) → List α
  | [] => []
  | l :: ls => allEndpoints ls ++ endpoints l

/-- Source row, with its own separate-coordinate uniqueness and one-edge guard. -/
structure Row (α : Type) where
  src : List (α × α)
  leftUnique : (src.map Prod.fst).Nodup
  rightUnique : (src.map Prod.snd).Nodup
  noLoop : ∀ e ∈ src, e.1 ≠ e.2

inductive ValidRows (q : Nat) : List (Row α) → List (List (α × α)) → Prop
  | nil : ValidRows q [] []
  | cons : ∀ {r : Row α} {rs : List (Row α)} {l : List (α × α)} {ls : List (List (α × α))},
      l.length = q → (∀ e ∈ l, e ∈ r.src) →
      ValidRows q rs ls → ValidRows q (r::rs) (l::ls)

/-- Simultaneous disjoint endpoint extraction, for every physical row. The
budget is two exclusions for each possibly used endpoint, as in the paper. -/
theorem choose_layout [DecidableEq α] (rows : List (Row α))
    (q : Nat) (used : List α) (hu : used.Nodup)
    (hlarge : ∀ r ∈ rows, 2 * (used.length + 2*q*rows.length) < r.src.length) :
    ∃ out, ValidRows q rows out ∧ (allEndpoints out ++ used).Nodup := by
  induction rows generalizing used with
  | nil => exact ⟨[],ValidRows.nil,by simpa [allEndpoints] using hu⟩
  | cons r rs ih =>
    have hr := hlarge r (by simp)
    have hmono : 2*q ≤ 2*q*(r :: rs).length := by
      rw [List.length_cons,Nat.mul_succ]
      omega
    obtain ⟨l,hl,hs,hfresh⟩ :=
      choose_row r.src r.leftUnique r.rightUnique r.noLoop q used hu (by omega)
    have hrest : ∀ a ∈ rs, 2 * ((endpoints l ++ used).length + 2*q*rs.length) < a.src.length := by
      intro a ha
      have hj := hlarge a (by simp [ha])
      simp only [List.length_append,List.length_cons,endpoints_length,hl,Nat.mul_succ] at hj ⊢
      omega
    obtain ⟨ls,hls,hall⟩ := ih _ hfresh hrest
    exact ⟨l :: ls, ValidRows.cons hl hs hls, by simpa [allEndpoints,List.append_assoc] using hall⟩

end AffineCollision.Layout
namespace AffineCollision.Layout

/-- One high-multiplicity shift with original addressed endpoints. -/
structure ShiftInput where
  shift : Int
  shift_ne : shift ≠ 0
  pairs : List (Int × Int)
  pairsUnique : pairs.Nodup
  equation : ∀ e ∈ pairs, e.2 = e.1 + shift

def ShiftInput.row (S : ShiftInput) : Row Int where
  src := S.pairs
  leftUnique := nodup_map_on Prod.fst _ S.pairsUnique (by
    rintro ⟨x₁,y₁⟩ h₁ ⟨x₂,y₂⟩ h₂ h
    have e₁ := S.equation (x₁,y₁) h₁
    have e₂ := S.equation (x₂,y₂) h₂
    dsimp at e₁ e₂ h
    exact Prod.ext h (by omega))
  rightUnique := nodup_map_on Prod.snd _ S.pairsUnique (by
    rintro ⟨x₁,y₁⟩ h₁ ⟨x₂,y₂⟩ h₂ h
    have e₁ := S.equation (x₁,y₁) h₁
    have e₂ := S.equation (x₂,y₂) h₂
    dsimp at e₁ e₂ h
    exact Prod.ext (by omega) h)
  noLoop := by
    rintro ⟨x,y⟩ hxy he
    have h := S.equation (x,y) hxy
    have hn := S.shift_ne
    dsimp at h he
    omega

/-- Clearing a common rational physical coordinate denominator reduces a line
to `den*y = num*x + intercept`; neither coefficient may vanish. -/
structure SlopeInput where
  num : Int
  den : Int
  intercept : Int
  num_ne : num ≠ 0
  den_ne : den ≠ 0
  pairs : List (Int × Int)
  pairsUnique : pairs.Nodup
  equation : ∀ e ∈ pairs, den * e.2 = num * e.1 + intercept

def tag (e : Int × Int) : (Sum Int Int) × (Sum Int Int) :=
  (Sum.inl e.1,Sum.inr e.2)

private theorem tag_inj {a b : Int × Int} (hn : tag a = tag b) : a = b := by
  obtain ⟨ax,ay⟩ := a
  obtain ⟨bx,byv⟩ := b
  simp only [tag,Prod.mk.injEq,Sum.inl.injEq,Sum.inr.injEq] at hn
  exact Prod.ext hn.1 hn.2

/-- Using tagged endpoint sides gives exactly separate global x/y
injectivity, without assuming the two numerically equal-axis banks disjoint. -/
def SlopeInput.row (S : SlopeInput) : Row (Sum Int Int) where
  src := S.pairs.map tag
  leftUnique := by
    rw [List.map_map]
    apply nodup_map_on _ _ S.pairsUnique
    rintro ⟨x₁,y₁⟩ h₁ ⟨x₂,y₂⟩ h₂ h
    simp only [Function.comp_apply,tag,Sum.inl.injEq] at h
    have e₁ := S.equation (x₁,y₁) h₁
    have e₂ := S.equation (x₂,y₂) h₂
    dsimp at e₁ e₂
    cases h
    have hy : y₁ = y₂ := Int.eq_of_mul_eq_mul_left S.den_ne (by omega)
    exact Prod.ext rfl hy
  rightUnique := by
    rw [List.map_map]
    apply nodup_map_on _ _ S.pairsUnique
    rintro ⟨x₁,y₁⟩ h₁ ⟨x₂,y₂⟩ h₂ h
    simp only [Function.comp_apply,tag,Sum.inr.injEq] at h
    have e₁ := S.equation (x₁,y₁) h₁
    have e₂ := S.equation (x₂,y₂) h₂
    dsimp at e₁ e₂
    cases h
    have hx : x₁ = x₂ := Int.eq_of_mul_eq_mul_left S.num_ne (by omega)
    exact Prod.ext hx rfl
  noLoop := by
    intro e he
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
    simp [tag]

/-- Every retained tagged pair really is a physical representation on the
given line, rather than a newly synthesized point. -/
theorem retained_slope_pair (S : SlopeInput) (e : Sum Int Int × Sum Int Int)
    (he : e ∈ S.row.src) :
    ∃ a ∈ S.pairs, tag a = e ∧ S.den * a.2 = S.num * a.1 + S.intercept := by
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp he
  exact ⟨a,ha,rfl,S.equation a ha⟩

/-- The paper's stronger `8*b*N^3` threshold is sufficient for the greedy
simultaneous choice of `b*N²` genuine pairs on each of the N shifts. -/
theorem extract_shifts (src : List ShiftInput) (N b : Nat)
    (hN : src.length = N)
    (hlarge : ∀ r ∈ src, 8*b*N^3 < r.pairs.length) :
    ∃ out, ValidRows (b*N^2) (src.map ShiftInput.row) out ∧ (allEndpoints out).Nodup := by
  have hh : ∀ r ∈ src.map ShiftInput.row,
      2 * (([] : List Int).length + 2 * (b*N^2) * (src.map ShiftInput.row).length) < r.src.length := by
    intro r hr
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hr
    simp only [List.length_nil,Nat.zero_add,List.length_map,hN,ShiftInput.row]
    have hs : 2 * (2 * (b * N^2) * N) = 4 * (b*N^3) := by
      rw [← Nat.mul_assoc 2 (2*(b*N^2)) N, ← Nat.mul_assoc 2 2 (b*N^2)]
      simp [Nat.pow_succ,Nat.mul_assoc]
    rw [hs]
    have h := hlarge z hz
    have ht : 4*(b*N^3) ≤ 8*b*N^3 := by
      rw [Nat.mul_assoc 8 b (N^3)]
      exact Nat.mul_le_mul_right _ (by decide)
    exact Nat.lt_of_le_of_lt ht h
  obtain ⟨out,hv,hd⟩ := choose_layout _ (b*N^2) [] (by simp) hh
  exact ⟨out,hv,by simpa using hd⟩

/-- `4*N^3` possible physical representations on each of N lines suffice
for `N²` pairs per line and separate global endpoint injectivity. -/
theorem extract_slopes (src : List SlopeInput) (N : Nat)
    (hN : src.length = N)
    (hlarge : ∀ r ∈ src, 4*N^3 < r.pairs.length) :
    ∃ out, ValidRows (N^2) (src.map SlopeInput.row) out ∧ (allEndpoints out).Nodup := by
  have hh : ∀ r ∈ src.map SlopeInput.row,
      2 * (([] : List (Sum Int Int)).length + 2 * N^2 * (src.map SlopeInput.row).length) < r.src.length := by
    intro r hr
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hr
    simp only [List.length_nil,Nat.zero_add,List.length_map,hN,SlopeInput.row]
    have hs : 2 * (2 * N^2 * N) = 4 * N^3 := by
      rw [← Nat.mul_assoc 2 (2*N^2) N, ← Nat.mul_assoc 2 2 (N^2)]
      simp [Nat.pow_succ,Nat.mul_assoc]
    rw [hs]
    exact hlarge z hz
  obtain ⟨out,hv,hd⟩ := choose_layout _ (N^2) [] (by simp) hh
  exact ⟨out,hv,by simpa using hd⟩

end AffineCollision.Layout
namespace AffineCollision.Layout

def total (l : List α) (w : α → Nat) : Nat :=
  match l with
  | [] => 0
  | a::l => w a + total l w

private theorem total_le (l : List α) {f g : α → Nat}
    (h : ∀ a ∈ l, f a ≤ g a) : total l f ≤ total l g := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    exact Nat.add_le_add (h a (by simp)) (ih (fun u hu => h u (by simp [hu])))

private theorem total_congr (l : List α) {f g : α → Nat}
    (h : ∀ a ∈ l, f a = g a) : total l f = total l g := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    simp only [total]
    rw [h a (by simp), ih (fun u hu => h u (by simp [hu]))]

private theorem total_const (l : List α) (u : Nat) :
    total l (fun _ => u) = l.length*u := by
  induction l <;> simp [total,Nat.succ_mul,Nat.add_comm, *]

private theorem total_append (l u : List α) (w : α → Nat) :
    total (l ++ u) w = total l w + total u w := by
  induction l <;> simp [total,Nat.add_assoc, *]

private theorem total_map (l : List α) (g : α → β) (w : β → Nat) :
    total (l.map g) w = total l (fun a => w (g a)) := by
  induction l <;> simp [total, *]

private theorem total_flat (l : List α) (g : α → List β) (w : β → Nat) :
    total (l.flatMap g) w = total l (fun a => total (g a) w) := by
  induction l <;> simp [total,total_append, *]

private theorem total_scale (l : List α) (w : α → Nat) (c : Nat) :
    total l (fun a => c*w a) = c*total l w := by
  induction l <;> simp [total,Nat.mul_add, *]

/-- In a selected group, one physical old partner fixes the new
partner after the specified shift/dilation. This form permits any exact
common denominator for the per-representation probabilities. -/
theorem partner_fiber_weight [DecidableEq β] (choices : List α) (partners : List β)
    (key : α → β) (w : α → Nat) (perChoice : Nat)
    (hkey : (choices.map key).Nodup)
    (hcover : ∀ a ∈ choices, key a ∈ partners)
    (hweight : ∀ a ∈ choices, w a ≤ perChoice) :
    total choices w ≤ partners.length * perChoice := by
  have hc : ∀ b ∈ choices.map key, b ∈ partners := by
    intro b hb
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hb
    exact hcover a ha
  have hs := length_le_of_nodup_subset (choices.map key) partners hkey hc
  rw [List.length_map] at hs
  calc total choices w ≤ total choices (fun _ => perChoice) := total_le _ hweight
       _ = choices.length * perChoice := total_const _ _
       _ ≤ partners.length * perChoice := Nat.mul_le_mul_right _ hs

/-- All multiplier lists, newest step first. -/
def multiplierWords (alphabet : List ρ) : Nat → List (List ρ)
  | 0 => [[]]
  | d+1 => alphabet.flatMap (fun r => (multiplierWords alphabet d).map (r::·))

/-- The branch list contains only actual eligible predecessor-and-shift pairs.
The tail of the fixed multiplier list specifies the preceding reachable set.
The generic state and shift types may be rationals or cleared numerators. -/
abbrev Backwards (ρ V H : Type) := ρ → List ρ → V → List (V × H)

def recon (B : Backwards ρ V H) : List ρ → V → List (List (V × H))
  | [], _ => [[]]
  | r :: rs, z =>
      (B r rs z).flatMap (fun b => (recon B rs b.1).map (b::·))

def follows (B : Backwards ρ V H) : List ρ → V → List (V × H) → Prop
  | [], _, tr => tr = []
  | _::_, _, [] => False
  | r::rs, z, b::tr => b ∈ B r rs z ∧ follows B rs b.1 tr

theorem mem_recon_iff (B : Backwards ρ V H) (rs : List ρ) (z : V)
    (tr : List (V×H)) : tr ∈ recon B rs z ↔ follows B rs z tr := by
  induction rs generalizing z tr with
  | nil => simp [recon,follows]
  | cons r rs ih =>
    cases tr with
    | nil => simp [recon,follows]
    | cons b tr =>
      constructor
      · intro hh
        obtain ⟨a,ha,hab⟩ := List.mem_flatMap.mp hh
        obtain ⟨tail,ht,hEq⟩ := List.mem_map.mp hab
        obtain ⟨h₁,h₂⟩ := List.cons.inj hEq
        subst a
        subst tail
        exact ⟨ha,(ih _ _).mp ht⟩
      · rintro ⟨h₁,h₂⟩
        exact List.mem_flatMap.mpr ⟨b,h₁,List.mem_map.mpr ⟨tr,(ih _ _).mpr h₂,rfl⟩⟩

private theorem total_one (l : List α) : total l (fun _ => 1) = l.length := by
  rw [total_const,Nat.mul_one]

/-- With one given endpoint and one given multiplier list, bounded
successive pair fibers cap the number of actual backwards histories. -/
theorem recon_length_le (B : Backwards ρ V H) (cap : Nat)
    (hcap : ∀ r rs z, (B r rs z).length ≤ cap) (rs : List ρ) (z : V) :
    (recon B rs z).length ≤ cap^rs.length := by
  induction rs generalizing z with
  | nil => simp [recon]
  | cons r rs ih =>
    change ((B r rs z).flatMap (fun b => (recon B rs b.1).map (b::·))).length ≤ _
    rw [← total_one,total_flat]
    calc
      _ = total (B r rs z) (fun b => (recon B rs b.1).length) := by
            apply total_congr
            intro b _
            rw [total_map,total_one]
      _ ≤ total (B r rs z) (fun _ => cap^rs.length) :=
            total_le _ (fun b _ => ih b.1)
      _ = (B r rs z).length * cap^rs.length := total_const _ _
      _ ≤ cap * cap^rs.length := Nat.mul_le_mul_right _ (hcap _ _ _)
      _ = cap^(r::rs).length := by simp [Nat.pow_succ,Nat.mul_comm]

/-- Products of exact local numerator weights. Valid reconstructed histories
automatically have the same length as the multiplier list. -/
def traceWeight (step : ρ → V → V × H → Nat) : List ρ → V → List (V×H) → Nat
  | [], _, _ => 1
  | r::rs, z, b::tr => step r z b * traceWeight step rs b.1 tr
  | _::_, _, [] => 0

def walksWeight (B : Backwards ρ V H) (step : ρ → V → V × H → Nat)
    (rs : List ρ) (z : V) : Nat :=
  total (recon B rs z) (traceWeight step rs z)

private theorem walksWeight_step (B : Backwards ρ V H) (step : ρ → V → V × H → Nat)
    (r : ρ) (rs : List ρ) (z : V) :
    walksWeight B step (r::rs) z =
      total (B r rs z) (fun b => step r z b * walksWeight B step rs b.1) := by
  unfold walksWeight
  rw [recon,total_flat]
  apply total_congr
  intro b _
  rw [total_map, ← total_scale]
  rfl

private theorem total_mul_reverse (l : List α) (w : α → Nat) (c : Nat) :
    total l (fun a => w a * c) = total l w * c := by
  simpa only [Nat.mul_comm] using total_scale l w c

def wordProduct (w : ρ → Nat) : List ρ → Nat
  | [] => 1
  | r::rs => w r * wordProduct w rs

private theorem fixed_word_mass (B : Backwards ρ V H) (step : ρ → V → V × H → Nat)
    (w : ρ → Nat) (cap transCap : Nat)
    (hcap : ∀ r rs z, (B r rs z).length ≤ cap)
    (hstep : ∀ r rs z b, b ∈ B r rs z → step r z b ≤ transCap*w r)
    (rs : List ρ) (z : V) :
    walksWeight B step rs z ≤ wordProduct (fun r => cap * transCap * w r) rs := by
  induction rs generalizing z with
  | nil => simp [walksWeight,recon,total,traceWeight,wordProduct]
  | cons r rs ih =>
    rw [walksWeight_step,wordProduct]
    let tail := wordProduct (fun r => cap * transCap * w r) rs
    calc
      _ ≤ total (B r rs z) (fun _ => (transCap*w r) * tail) := by
            apply total_le; intro b hb
            exact Nat.mul_le_mul (hstep _ _ _ _ hb) (ih b.1)
      _ = (B r rs z).length * ((transCap*w r) * tail) := total_const _ _
      _ ≤ cap * ((transCap*w r) * tail) := Nat.mul_le_mul_right _ (hcap _ _ _)
      _ = _ := by simp [Nat.mul_assoc,tail]

private theorem total_wordProduct (l : List ρ) (w : ρ → Nat) (d : Nat) :
    total (multiplierWords l d) (wordProduct w) = (total l w)^d := by
  induction d with
  | zero => simp [multiplierWords,wordProduct,total]
  | succ d ih =>
    rw [multiplierWords,total_flat,Nat.pow_succ]
    calc
      _ = total l (fun r => w r * total (multiplierWords l d) (wordProduct w)) := by
            apply total_congr; intro r _
            rw [total_map, ← total_scale]
            rfl
      _ = _ := by rw [ih,total_mul_reverse,Nat.mul_comm]

/-- Direct weighted backwards count, after the separately checked per-pair
sum weight cap and per-ratio product weight cap. All quantities are exact
integer numerators; probabilities use their known common denominator. -/
theorem walk_mass_upper (B : Backwards ρ V H) (step : ρ → V → V × H → Nat)
    (alphabet : List ρ) (endpoints : List V) (w : ρ → Nat) (cap transCap rounds : Nat)
    (hcap : ∀ r rs z, (B r rs z).length ≤ cap)
    (hstep : ∀ r rs z b, b ∈ B r rs z → step r z b ≤ transCap*w r) :
    total endpoints (fun z => total (multiplierWords alphabet rounds)
        (fun rs => walksWeight B step rs z)) ≤
      endpoints.length * (cap * transCap * total alphabet w)^rounds := by
  let base := cap * transCap * total alphabet w
  have hh (z : V) : total (multiplierWords alphabet rounds)
      (fun rs => walksWeight B step rs z) ≤ base^rounds := by
    calc
      _ ≤ total (multiplierWords alphabet rounds) (wordProduct (fun r => cap*transCap*w r)) :=
        total_le _ (fun rs _ => fixed_word_mass _ _ _ _ _ hcap hstep rs z)
      _ = _ := by rw [total_wordProduct,total_scale]
  calc
    _ ≤ total endpoints (fun _ => base^rounds) := total_le _ (fun z _ => hh z)
    _ = _ := total_const _ _

end AffineCollision.Layout

#print axioms AffineCollision.Layout.exists_fresh_edge
#print axioms AffineCollision.Layout.choose_row
#print axioms AffineCollision.Layout.choose_layout
#print axioms AffineCollision.Layout.extract_shifts
#print axioms AffineCollision.Layout.extract_slopes
#print axioms AffineCollision.Layout.retained_slope_pair
#print axioms AffineCollision.Layout.partner_fiber_weight
#print axioms AffineCollision.Layout.mem_recon_iff
#print axioms AffineCollision.Layout.recon_length_le
#print axioms AffineCollision.Layout.walk_mass_upper

