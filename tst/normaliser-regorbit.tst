# Assisted-by: OpenAI Codex (GPT-6), regular-orbit refiner regressions.
#@local H, expected, ref, covariant, left, right, ops, s, i, p
gap> START_TEST("normaliser-regorbit.tst");
gap> LoadPackage("graphbacktracking", false);
true

# Exact normaliser equality must retain the exchange of two regular orbits.
gap> H := Group((1,2,3)(4,5,6));;
gap> expected := Normalizer(SymmetricGroup(6), H);;
gap> Size(expected);
36
gap> ref := _MakeGroupConjugacyOrbital(H, H,
>     rec(orbitals := "always", blocks := "root", regOrbit := "always",
>         regOrbitPropose := false), "RegularOrbitRegression");;
gap> GB_SimpleSearch(PartitionStack(6),
>     [BTKit_Refiner.InGroup(SymmetricGroup(6)), ref]) = expected;
true

# Labels must transport even when an orbit exchange changes the cache key.
gap> covariant := function()
>     local left, right, s, i, p;
>     left := _BTKit.makeNormaliserRegOrbitDeduction(H, [1,2,4], fail, 6, false)[1];
>     for s in Concatenation(AsList(expected), [(1,2,4,5,3)]) do
>         right := _BTKit.makeNormaliserRegOrbitDeduction(H ^ s,
>             OnTuples([1,2,4], s), fail, 6, false)[1];
>         if Length(left) <> Length(right) then return false; fi;
>         for i in [1 .. Length(left)] do
>             for p in [1..6] do
>                 if left[i](p) <> right[i](p ^ s) then return false; fi;
>             od;
>         od;
>     od;
>     return true;
> end;;
gap> covariant();
true
gap> STOP_TEST("normaliser-regorbit.tst");
