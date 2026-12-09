import ZiminF33

/-!
Audit of the library; not imported by it. Run with `lake env lean ZiminF33/Audit.lean`.
The first command goes through *all* declarations of the library, so nothing depends on the list
of names below it being complete.
-/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut theorems := 0
  let mut others := 0
  let mut compiler := 0
  let mut used : NameSet := {}
  for (name, info) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless (`ZiminF33).isPrefixOf env.header.moduleNames[idx.toNat]! do continue
    if info.isUnsafe || info.isPartial then
      -- The compiler stores auxiliary constants with internal names such as `_cstage1` or `_spec_2`,
      -- some of them as unsafe axioms. The kernel does not let safe declarations refer to them.
      if name.isInternal then
        compiler := compiler + 1
        continue
      throwError "unsafe or partial: {name}"
    if info matches .axiomInfo _ then throwError "axiom declared: {name}"
    if info matches .opaqueInfo _ then throwError "opaque constant: {name}"
    if info matches .thmInfo _ then theorems := theorems + 1 else others := others + 1
    for ax in ← liftCoreM (collectAxioms name) do
      unless allowed.contains ax do throwError "{name} depends on {ax}"
      used := used.insert ax
  logInfo m!"AUDIT OK: {theorems} theorems and {others} other constants; axioms used: {used.toList}; \
    {compiler} unsafe compiler constants skipped"

open ZiminF33

#check ZiminF33.instance_succ_iff
#check ZiminF33.instance_three_iff
#check ZiminF33.instance_iff_morphic
#check ZiminF33.free_iff_morphic
#check ZiminF33.occursAt_iff_take_drop
#check ZiminF33.factor_iff_occursAt
#check ZiminF33.Free.of_factor
#check ZiminF33.Instance.two_pow_le
#check ZiminF33.free_of_length
#check ZiminF33.separated_occurrences
#check ZiminF33.window_bound
#check ZiminF33.occurrences_in_window
#check ZiminF33.IsCube.not_nonCubeForm
#check ZiminF33.isCube_iff
#check ZiminF33.isNonCubeForm_iff
#check ZiminF33.A1.instance_two
#check ZiminF33.A1.three_le_length
#check ZiminF33.mem_opened_iff
#check ZiminF33.not_opened_of_present
#check ZiminF33.window_closed
#check ZiminF33.window_aged
#check ZiminF33.window_opened
#check ZiminF33.window_absent
#check ZiminF33.run_concat
#check ZiminF33.openings_concat
#check ZiminF33.openingCount_concat
#check ZiminF33.windowStep_cast
#check ZiminF33.age_bounds
#check ZiminF33.Smoke.M_satisfiesA1
#check ZiminF33.Smoke.aaa_cube
#check ZiminF33.Smoke.aaa_instance
#check ZiminF33.Smoke.aba_nonCube
#check ZiminF33.Smoke.aba_instance
#check ZiminF33.Smoke.a6_free
#check ZiminF33.Smoke.a6_occurrences
#check ZiminF33.Smoke.a6_openingCount
#check ZiminF33.Smoke.a6_ages
#check ZiminF33.Smoke.a6_step6
#check ZiminF33.Smoke.a7_step7
#check ZiminF33.Smoke.a7_openingCount
#check ZiminF33.Smoke.a7_instance
#check ZiminF33.Smoke.a7_contains
#check ZiminF33.Smoke.abaaba_free
#check ZiminF33.Smoke.abaaba_step6
#check ZiminF33.Smoke.abaaba_openingCount
#check ZiminF33.Smoke.touching_copies
#check ZiminF33.OccursAt.getElem?
#check ZiminF33.nonCube_overlap
#check ZiminF33.nonCube_not_three
#check ZiminF33.suffix_iff_occursAt
#check ZiminF33.occursAt_concat_iff
#check ZiminF33.run_suffix
#check ZiminF33.suffix_test_iff
#check ZiminF33.ends_iff
#check ZiminF33.windowInvariant
#check ZiminF33.openingCount_eq_one
#check ZiminF33.openingCount_eq_zero
#check ZiminF33.one_opening
#check ZiminF33.CertificateData.Valid.run_mem
#check ZiminF33.telescoping
#check ZiminF33.length_le
#check ZiminF33.Controls.overlap_needs_nonCube
#check ZiminF33.Controls.overlap_needs_lt
#check ZiminF33.Controls.cube_occurs_four_times
#check ZiminF33.Controls.one_opening_needs_free
#check ZiminF33.Controls.ucert_valid
#check ZiminF33.Controls.ucheck_four
#check ZiminF33.Controls.unary_bound
#check ZiminF33.Controls.unary_bound_sharp
#check ZiminF33.IndexedCertificate.run_concat
#check ZiminF33.IndexedCertificate.Valid.decode_run
#check ZiminF33.IndexedCertificate.Valid.telescoping
#check ZiminF33.IndexedCertificate.Valid.length_le
#check ZiminF33.Controls.repeated_state
#check ZiminF33.Controls.both_used
#check ZiminF33.Controls.icert_valid
#check ZiminF33.Controls.icert_bound
#check ZiminF33.Cert.code_append
#check ZiminF33.Cert.code_lt
#check ZiminF33.Cert.code_injective
#check ZiminF33.Cert.code_mod
#check ZiminF33.Cert.suffix_iff_code
#check ZiminF33.Cert.decode_code
#check ZiminF33.Cert.code_decode
#check ZiminF33.Cert.M_size
#check ZiminF33.Cert.M_satisfiesA1
#check ZiminF33.Cert.weight_nonneg
#check ZiminF33.Cert.sum_weight
#check ZiminF33.Cert.wordInfo_spec
#check ZiminF33.Cert.wordCodes_eq
#check ZiminF33.Cert.endCheck_spec
#check ZiminF33.Cert.endCheckRange_spec
#check ZiminF33.Cert.suffix_spec
#check ZiminF33.Cert.lookup_aged
#check ZiminF33.Cert.lookup_insert
#check ZiminF33.Cert.lookup_moved
#check ZiminF33.Cert.opened_eq
#check ZiminF33.Cert.sum_opened
#check ZiminF33.Cert.state_of_checkMove
#check ZiminF33.Cert.rowValid_of_checkRow
#check ZiminF33.Cert.checkRange_spec
#check ZiminF33.Cert.source_eq
#check ZiminF33.Cert.source_potential
#check ZiminF33.Cert.sample_checked
#check ZiminF33.Cert.sample_valid
#check ZiminF33.Cert.page_checked
#check ZiminF33.Cert.row_checked
#check ZiminF33.Cert.cert_valid
#check ZiminF33.upper_bound
#check ZiminF33.upper_bound_morphic
#check ZiminF33.contains_of_length
#check ZiminF33.exists_ABACABA
#check ZiminF33.contains_three_iff
#check ZiminF33.scan_eq_false
#check ZiminF33.checkFrom_spec
#check ZiminF33.checkFree_append
#check ZiminF33.free_of_checkFree
#check ZiminF33.witness_length
#check ZiminF33.witness_checked
#check ZiminF33.witness_free
#check ZiminF33.contains_iff_morphic
#check ZiminF33.unavoidableAt_iff_morphic
#check ZiminF33.lower_bound
#check ZiminF33.lower_bound_morphic
#check ZiminF33.exists_free_of_le
#check ZiminF33.unavoidableAt_iff
#check ZiminF33.morphicUnavoidableAt_iff
#check ZiminF33.f_3_3
#check ZiminF33.f_3_3_morphic
#check ZiminF33.longest_free
#check ZiminF33.WitnessExamples.accepted
#check ZiminF33.WitnessExamples.rejected
#check ZiminF33.WitnessExamples.long_instance
#check ZiminF33.WitnessExamples.long_instance_not_normal
#check ZiminF33.WitnessExamples.witness_not_extended

#print axioms ZiminF33.instance_succ_iff
#print axioms ZiminF33.instance_three_iff
#print axioms ZiminF33.instance_iff_morphic
#print axioms ZiminF33.free_iff_morphic
#print axioms ZiminF33.occursAt_iff_take_drop
#print axioms ZiminF33.factor_iff_occursAt
#print axioms ZiminF33.Free.of_factor
#print axioms ZiminF33.Instance.two_pow_le
#print axioms ZiminF33.free_of_length
#print axioms ZiminF33.separated_occurrences
#print axioms ZiminF33.window_bound
#print axioms ZiminF33.occurrences_in_window
#print axioms ZiminF33.IsCube.not_nonCubeForm
#print axioms ZiminF33.isCube_iff
#print axioms ZiminF33.isNonCubeForm_iff
#print axioms ZiminF33.A1.instance_two
#print axioms ZiminF33.A1.three_le_length
#print axioms ZiminF33.mem_opened_iff
#print axioms ZiminF33.not_opened_of_present
#print axioms ZiminF33.window_closed
#print axioms ZiminF33.window_aged
#print axioms ZiminF33.window_opened
#print axioms ZiminF33.window_absent
#print axioms ZiminF33.run_concat
#print axioms ZiminF33.openings_concat
#print axioms ZiminF33.openingCount_concat
#print axioms ZiminF33.windowStep_cast
#print axioms ZiminF33.age_bounds
#print axioms ZiminF33.Smoke.M_satisfiesA1
#print axioms ZiminF33.Smoke.aaa_cube
#print axioms ZiminF33.Smoke.aaa_instance
#print axioms ZiminF33.Smoke.aba_nonCube
#print axioms ZiminF33.Smoke.aba_instance
#print axioms ZiminF33.Smoke.a6_free
#print axioms ZiminF33.Smoke.a6_occurrences
#print axioms ZiminF33.Smoke.a6_openingCount
#print axioms ZiminF33.Smoke.a6_ages
#print axioms ZiminF33.Smoke.a6_step6
#print axioms ZiminF33.Smoke.a7_step7
#print axioms ZiminF33.Smoke.a7_openingCount
#print axioms ZiminF33.Smoke.a7_instance
#print axioms ZiminF33.Smoke.a7_contains
#print axioms ZiminF33.Smoke.abaaba_free
#print axioms ZiminF33.Smoke.abaaba_step6
#print axioms ZiminF33.Smoke.abaaba_openingCount
#print axioms ZiminF33.Smoke.touching_copies
#print axioms ZiminF33.OccursAt.getElem?
#print axioms ZiminF33.nonCube_overlap
#print axioms ZiminF33.nonCube_not_three
#print axioms ZiminF33.suffix_iff_occursAt
#print axioms ZiminF33.occursAt_concat_iff
#print axioms ZiminF33.run_suffix
#print axioms ZiminF33.suffix_test_iff
#print axioms ZiminF33.ends_iff
#print axioms ZiminF33.windowInvariant
#print axioms ZiminF33.openingCount_eq_one
#print axioms ZiminF33.openingCount_eq_zero
#print axioms ZiminF33.one_opening
#print axioms ZiminF33.CertificateData.Valid.run_mem
#print axioms ZiminF33.telescoping
#print axioms ZiminF33.length_le
#print axioms ZiminF33.Controls.overlap_needs_nonCube
#print axioms ZiminF33.Controls.overlap_needs_lt
#print axioms ZiminF33.Controls.cube_occurs_four_times
#print axioms ZiminF33.Controls.one_opening_needs_free
#print axioms ZiminF33.Controls.ucert_valid
#print axioms ZiminF33.Controls.ucheck_four
#print axioms ZiminF33.Controls.unary_bound
#print axioms ZiminF33.Controls.unary_bound_sharp
#print axioms ZiminF33.IndexedCertificate.run_concat
#print axioms ZiminF33.IndexedCertificate.Valid.decode_run
#print axioms ZiminF33.IndexedCertificate.Valid.telescoping
#print axioms ZiminF33.IndexedCertificate.Valid.length_le
#print axioms ZiminF33.Controls.repeated_state
#print axioms ZiminF33.Controls.both_used
#print axioms ZiminF33.Controls.icert_valid
#print axioms ZiminF33.Controls.icert_bound
#print axioms ZiminF33.Cert.code_append
#print axioms ZiminF33.Cert.code_lt
#print axioms ZiminF33.Cert.code_injective
#print axioms ZiminF33.Cert.code_mod
#print axioms ZiminF33.Cert.suffix_iff_code
#print axioms ZiminF33.Cert.decode_code
#print axioms ZiminF33.Cert.code_decode
#print axioms ZiminF33.Cert.M_size
#print axioms ZiminF33.Cert.M_satisfiesA1
#print axioms ZiminF33.Cert.weight_nonneg
#print axioms ZiminF33.Cert.sum_weight
#print axioms ZiminF33.Cert.wordInfo_spec
#print axioms ZiminF33.Cert.wordCodes_eq
#print axioms ZiminF33.Cert.endCheck_spec
#print axioms ZiminF33.Cert.endCheckRange_spec
#print axioms ZiminF33.Cert.suffix_spec
#print axioms ZiminF33.Cert.lookup_aged
#print axioms ZiminF33.Cert.lookup_insert
#print axioms ZiminF33.Cert.lookup_moved
#print axioms ZiminF33.Cert.opened_eq
#print axioms ZiminF33.Cert.sum_opened
#print axioms ZiminF33.Cert.state_of_checkMove
#print axioms ZiminF33.Cert.rowValid_of_checkRow
#print axioms ZiminF33.Cert.checkRange_spec
#print axioms ZiminF33.Cert.source_eq
#print axioms ZiminF33.Cert.source_potential
#print axioms ZiminF33.Cert.sample_checked
#print axioms ZiminF33.Cert.sample_valid
#print axioms ZiminF33.Cert.page_checked
#print axioms ZiminF33.Cert.row_checked
#print axioms ZiminF33.Cert.cert_valid
#print axioms ZiminF33.upper_bound
#print axioms ZiminF33.upper_bound_morphic
#print axioms ZiminF33.contains_of_length
#print axioms ZiminF33.exists_ABACABA
#print axioms ZiminF33.contains_three_iff
#print axioms ZiminF33.scan_eq_false
#print axioms ZiminF33.checkFrom_spec
#print axioms ZiminF33.checkFree_append
#print axioms ZiminF33.free_of_checkFree
#print axioms ZiminF33.witness_length
#print axioms ZiminF33.witness_checked
#print axioms ZiminF33.witness_free
#print axioms ZiminF33.contains_iff_morphic
#print axioms ZiminF33.unavoidableAt_iff_morphic
#print axioms ZiminF33.lower_bound
#print axioms ZiminF33.lower_bound_morphic
#print axioms ZiminF33.exists_free_of_le
#print axioms ZiminF33.unavoidableAt_iff
#print axioms ZiminF33.morphicUnavoidableAt_iff
#print axioms ZiminF33.f_3_3
#print axioms ZiminF33.f_3_3_morphic
#print axioms ZiminF33.longest_free
#print axioms ZiminF33.WitnessExamples.accepted
#print axioms ZiminF33.WitnessExamples.rejected
#print axioms ZiminF33.WitnessExamples.long_instance
#print axioms ZiminF33.WitnessExamples.long_instance_not_normal
#print axioms ZiminF33.WitnessExamples.witness_not_extended
