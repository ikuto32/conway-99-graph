#!/usr/bin/env bash
# Compile the files of this directory against Tau Ceti (https://github.com/TauCetiProject/TauCeti).
#
# The files whose name does not start with Tc (ShortVector*, ModSeven, Screen, Outside,
# Blichfeldt, Biplane*) only need Mathlib (and each other).  The Tc*.lean files import them and
# Tau Ceti, so every file is compiled to an .olean file in ./.olean, which is put on LEAN_PATH.
#
# Needs a Lake project that has Tau Ceti as a dependency with its modules built; by default the
# clone of the Riemann Hypothesis project is used.  The Tau Ceti modules used here are built from
# source once (no download) with
#   lake build TauCeti.LinearAlgebra.IntegralLattice.Milgram \
#              TauCeti.LinearAlgebra.IntegralLattice.PosDef.Minkowski \
#              TauCeti.LinearAlgebra.FiniteBilinearModule.GaussSum \
#              TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.GaussSum \
#              TauCeti.LinearAlgebra.FiniteBilinearModule.OddCyclic.Decomposition \
#              TauCeti.Combinatorics.SimpleGraph.StronglyRegular.Spectrum \
#              TauCeti.Analysis.Fourier.Poisson.Lattice \
#              TauCeti.Analysis.Distribution.SchwartzSpace.Gaussian \
#              TauCeti.LinearAlgebra.IntegralLattice.PosDef.Covolume
# run in that project (the module names are the import lines of the Tc*.lean files).
#
# Usage: bash build_tauceti.sh [FILE ...]      (default: all files, in dependency order)
#        TAUCETI_PROJECT=<dir of a Lake project requiring TauCeti> bash build_tauceti.sh
set -e
HERE="$(cd "$(dirname "$0")" && (pwd -W 2>/dev/null || pwd))"
PROJECT="${TAUCETI_PROJECT:-C:/projects/riemann-hypothesis}"
OUT="$HERE/.olean"
mkdir -p "$OUT"
FILES=("$@")
if [ ${#FILES[@]} -eq 0 ]; then
  FILES=(ShortVector ShortVector2 ShortVector3 ModSeven Screen Outside
         TcDefs TcBridge TcRank TcEigenLattice TcExponent TcGaussSignOdd TcMain
         TcDivSubgroup TcDual TcIndex TcDet
         TcGroup TcModSevenKernel Blichfeldt TcBlichfeldt
         TcNonSplit1 TcNonSplit2 TcNonSplit3 TcBounds TcSmith TcWitt TcProjections
         Biplane Biplane2 Biplane3 ShortVectorGeneral ShortVectorGeneral2
         LPDefs LPBound LPSmall LPSmall4a LPSmall4b LPSmall4c LPSmall4d LPSmall4
         LPCert1 LPCert2 LPCert TcLPBound TcLPFinal
         LPDefs5 LPSmallInj5 LPCert5a LPCert5
         LPSmall5a LPSmall5b LPSmall5c LPSmall5w1 LPSmall5w2 LPSmall5w3 LPSmall5w4 LPSmall5w5
         LPSmall5p1 LPSmall5p2 LPSmall5p3 LPSmall5p4 LPSmall5s1 LPSmall5s2 LPSmall5s3 LPSmall5s4
         LPSmall5 TcLPFinal5
         Biplane4 TcLambda1 TcLambda2 TwoStep1 TwoStep2 TwoStep3 TwoStep4 TwoStepCert1 TrigSeven
         TwoStepCert30a TwoStepCert30 TcTwoStepFinal TcTwoStepFinal32 Norm16)
fi
cd "$PROJECT"
for f in "${FILES[@]}"; do
  [ -f "$HERE/$f.lean" ] || { echo "skip $f (no such file)"; continue; }
  echo "== $f"
  LEAN_PATH="$OUT" lake env lean -R "$HERE" -o "$OUT/$f.olean" -i "$OUT/$f.ilean" "$HERE/$f.lean"
done
