; ModuleID = 'cabi.go'
source_filename = "cabi.go"
target datalayout = "e-m:e-Fn32-i64:64-i128:128-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-musleabihf"

; Function Attrs: nounwind
define internal void @"main.init$vars"(ptr %context) unnamed_addr #0 {
entry:
  ret void
}

; Function Attrs: nounwind
define hidden void @main.init(ptr %0) unnamed_addr #0 {
entry:
  call void @"main.init$vars"(ptr undef)
  ret void
}

declare i32 @extern(i8 signext, i8 zeroext, i16 signext, i16 zeroext, i32 signext, i32 zeroext, i64, i1 zeroext, ptr readonly captures(none), i64, i8 zeroext) #1

; Function Attrs: nounwind
define zeroext i1 @exported(i32 %a, i8 %b) #0 {
entry:
  %0 = sext i8 %b to i32
  %1 = icmp eq i32 %a, %0
  ret i1 %1
}

; Function Attrs: nounwind
define hidden i32 @main.internal(i32 %a, ptr %context) unnamed_addr #0 {
entry:
  %0 = call zeroext i1 @exported(i32 %a, i8 7)
  %1 = call i32 @extern(i8 signext 1, i8 zeroext 2, i16 signext 3, i16 zeroext 4, i32 signext %a, i32 zeroext 6, i64 7, i1 zeroext %0, ptr null, i64 0, i8 zeroext 8) #2
  ret i32 %1
}

declare void @externFloats([4 x float], i32 signext) #1

; Function Attrs: nounwind
define hidden void @main.internalFloats([4 x float] %a.x, ptr %context) unnamed_addr #0 {
entry:
  call void @externFloats([4 x float] %a.x, i32 signext 1) #2
  ret void
}

attributes #0 = { nounwind "target-features"="+64bit-support,+allow-unaligned-fp-access,+altivec,+bpermd,+cmpb,+crbits,+crypto,+direct-move,+extdiv,+fcpsgn,+fpcvt,+fprnd,+fpu,+fre,+fres,+frsqrte,+frsqrtes,+fsqrt,+fuse-addi-load,+fuse-addis-load,+fusion,+hard-float,+htm,+icbt,+isa-v206-instructions,+isa-v207-instructions,+isel,+ldbrx,+lfiwax,+mfocrf,+partword-atomics,+popcntd,+power8-altivec,+power8-vector,+predictable-select-expensive,+quadword-atomics,+recipprec,+stfiwx,+two-const-nr,+vsx" }
attributes #1 = { "target-features"="+64bit-support,+allow-unaligned-fp-access,+altivec,+bpermd,+cmpb,+crbits,+crypto,+direct-move,+extdiv,+fcpsgn,+fpcvt,+fprnd,+fpu,+fre,+fres,+frsqrte,+frsqrtes,+fsqrt,+fuse-addi-load,+fuse-addis-load,+fusion,+hard-float,+htm,+icbt,+isa-v206-instructions,+isa-v207-instructions,+isel,+ldbrx,+lfiwax,+mfocrf,+partword-atomics,+popcntd,+power8-altivec,+power8-vector,+predictable-select-expensive,+quadword-atomics,+recipprec,+stfiwx,+two-const-nr,+vsx" }
attributes #2 = { nounwind }
