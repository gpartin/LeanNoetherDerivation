import LeanNoetherDerivation

open Lean Elab Command

/- The declaration audit follows LeanTeleportationDerivation/Audit.lean.
   Check proof dependencies in the compiled environment, including transitive axioms. -/
run_cmd do
  let env ← getEnv
  for h : index in *...env.header.moduleNames.size do
    let moduleName := env.header.moduleNames[index]
    if (`LeanNoetherDerivation).isPrefixOf moduleName then
      for declaration in env.header.moduleData[index]!.constNames do
        for axiomName in (← Lean.collectAxioms declaration) do
          unless [``propext, ``Classical.choice, ``Quot.sound].contains axiomName do
            throwError "{declaration} uses {axiomName}"
      logInfo m!"CHECKED_MODULE {moduleName}"

#print axioms LeanNoether.TauCetiComparison.native_continuous_phase_charge_conserved
#print axioms LeanNoether.TauCetiComparison.native_euler_lagrange
#print axioms LeanNoether.TauCetiComparison.charge_identification

#print axioms LeanNoether.TauCetiComparison.uniform_force
#print axioms LeanNoether.TauCetiComparison.uniform_unit_charge
