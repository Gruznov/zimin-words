import ZiminF35.L5.Final
import ZiminF35.CheckFree

open ZiminF35 (Free free_of_checkFree)
open ZiminF35.L2 ZiminF35.L3 ZiminF35.L4 ZiminF35.L5
namespace Tests.F35L5

set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

private def asymmetric : List Letter := [0,0,0,1,1,2,3,0,1,1,2,3,0,1,1,2,3,4]
private def forward : ChainId := ⟨1,3,4,11⟩
private def backward : ChainId := ⟨0,3,5,12⟩
private def abcd : List Letter := [0,1,2,3]
private def adcb : List Letter := [0,3,2,1]
private def aChain := physical asymmetric forward
example : Free 3 asymmetric := free_of_checkFree (by decide +kernel)
example : (pieces asymmetric).map Span.size=[2,16] ∧ (pieces asymmetric.reverse).map Span.size=[17,1] := by decide +kernel
example : opposite asymmetric forward=backward ∧ opposite asymmetric.reverse backward=forward := by decide +kernel
example : chainList asymmetric abcd=[forward] ∧ chainList asymmetric.reverse adcb=[backward] := by decide +kernel
example : (marksIn asymmetric forward).length=8 ∧ (marksIn asymmetric.reverse backward).length=8 ∧
    (used asymmetric forward).card=4 ∧ (used asymmetric.reverse backward).card=4 := by decide +kernel
example : (physical asymmetric forward).phase=0 ∧ (physical asymmetric.reverse backward).phase=1 := by decide +kernel
example : (charges asymmetric forward).map pay=[1,1,1,2,1,1,1,2] ∧
    (charges asymmetric.reverse backward).map pay=[3,1,1,1,2,1,1,1] := by decide +kernel
example : chainPay asymmetric forward=10 ∧ chainPay asymmetric.reverse backward=11 ∧
    delta asymmetric forward=8 ∧ delta asymmetric.reverse backward=4 := by decide +kernel
example : aChain.direct.mask=bits [1,4,11,18] ∧ aChain.direct.f=0 ∧ aChain.direct.r=4 := by decide +kernel
example : aChain.direct.mask ≠ full ∧ (aChain.direct.f : Int)<delta asymmetric forward := by decide +kernel
example : aChain.labels=[4,1,18,11,4,1,18,11] := by decide +kernel
example : (marksIn asymmetric.reverse backward)=((marksIn asymmetric forward).reverse.map reflectMark) := by decide +kernel

private def shifted : List Letter := [0,1,2,3,0,4,1,2,3,0,1]
private def one : ChainId := ⟨0,3,4,4⟩
private def two : ChainId := ⟨0,3,10,10⟩
example : Free 3 shifted := free_of_checkFree (by decide +kernel)
example : chainList shifted abcd=[one,two] ∧ (physical shifted one).phase=0 ∧ (physical shifted two).phase=1 := by decide +kernel
example : (physical shifted.reverse (opposite shifted one)).phase=0 ∧ (physical shifted.reverse (opposite shifted two)).phase=3 := by decide +kernel
example : (physical shifted one).rest.length=1 ∧ chainPay shifted one=1 ∧ chainPay shifted two=2 := by decide +kernel
example : chainList shifted [0,1,2,4]=[] ∧ (family shifted [0,1,2,4]).isEmpty := by decide +kernel
example : (pieces []).isEmpty ∧ (scan ([] : List Letter)).isEmpty ∧ orderLoss [] abcd=112 := by decide +kernel

private def seventeen : List Letter := [0,1,2,3,0,1,2,3,0,1,2,3,3,0,1,2,2,3,0,1,1,2,3,0]
private def long : ChainId := ⟨0,3,4,20⟩
example : Free 3 seventeen := free_of_checkFree (by decide +kernel)
example : opposite seventeen long=long ∧ opposite seventeen.reverse long=long ∧
    (physical seventeen long).rest.length=17 ∧ (physical seventeen.reverse long).rest.length=17 := by decide +kernel
example : marksIn seventeen.reverse long=(marksIn seventeen long).reverse.map reflectMark := by decide +kernel
example : ¬ (physical seventeen long).Legal := by intro h; have := h.2.1; exact (by decide +kernel : ¬ (physical seventeen long).rest.length≤16) this

end Tests.F35L5
