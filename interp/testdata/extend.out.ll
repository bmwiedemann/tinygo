target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "riscv64-unknown-linux"

@main.v = local_unnamed_addr global i32 0

declare signext i32 @external(i32 signext, i8 zeroext) local_unnamed_addr

define void @runtime.initAll() unnamed_addr {
  %a = call signext i32 @external(i32 signext 1, i8 zeroext 2)
  %b = call signext i32 @external(i32 signext %a, i8 zeroext 3)
  store i32 %b, ptr @main.v, align 4
  ret void
}
