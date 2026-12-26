; ModuleID = 'cabi.go'
source_filename = "cabi.go"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "riscv64-unknown-none"

%runtime.structField = type { ptr, ptr }
%runtime._interface = type { ptr, ptr }

@"reflect/types.type:pointer:named:main.receiver" = linkonce_odr constant { ptr, i8, i8, i16, ptr, { i64, [1 x ptr], [1 x ptr], [1 x ptr], [1 x i64] } } { ptr @"pointer:named:main.receiver$methodset", i8 -43, i8 0, i16 -32768, ptr @"reflect/types.type:named:main.receiver", { i64, [1 x ptr], [1 x ptr], [1 x ptr], [1 x i64] } { i64 1, [1 x ptr] [ptr @"reflect/types.signature:main.method:func:{basic:int32}{}"], [1 x ptr] [ptr @"reflect/types.methodname:main.method:func:{basic:int32}{}"], [1 x ptr] [ptr getelementptr ({ [2 x i64], i8, i8, i16, ptr, [2 x ptr] }, ptr @"reflect/types.type:func:{pointer:named:main.receiver,basic:int32}{}", i32 0, i32 1)], [1 x i64] [i64 ptrtoint (ptr @"reflect/method:exportedMethod:func:{pointer:named:main.receiver,basic:int32}{}" to i64)] } }, align 8
@"reflect/types.signature:main.method:func:{basic:int32}{}" = linkonce_odr constant i8 0, align 1
@"reflect/dynamicmethod.link:internal/reflectlite.dynamicMethodContext" = weak_odr constant ptr @"internal/reflectlite.dynamicMethodContext"
@"reflect/dynamicmethod.link:internal/reflectlite.dynamicTypeHasMethod" = weak_odr constant ptr @"internal/reflectlite.dynamicTypeHasMethod"
@"reflect/types.type:func:{pointer:named:main.receiver,basic:int32}{}" = linkonce_odr constant { [2 x i64], i8, i8, i16, ptr, [2 x ptr] } { [2 x i64] [i64 ptrtoint (ptr @"reflect/call:func:{pointer:named:main.receiver,basic:int32}{}" to i64), i64 ptrtoint (ptr @"reflect/makefunc:func:{pointer:named:main.receiver,basic:int32}{}" to i64)], i8 24, i8 2, i16 0, ptr @"reflect/types.type:pointer:func:{pointer:named:main.receiver,basic:int32}{}", [2 x ptr] [ptr getelementptr ({ ptr, i8, i8, i16, ptr, { i64, [1 x ptr], [1 x ptr], [1 x ptr], [1 x i64] } }, ptr @"reflect/types.type:pointer:named:main.receiver", i32 0, i32 1), ptr @"reflect/types.type:basic:int32"] }, align 8
@"reflect/types.type:basic:int32" = linkonce_odr constant { i8, ptr } { i8 -59, ptr @"reflect/types.type:pointer:basic:int32" }, align 8
@"reflect/types.type:pointer:basic:int32" = linkonce_odr constant { i8, i8, i16, ptr } { i8 -43, i8 0, i16 0, ptr @"reflect/types.type:basic:int32" }, align 8
@"reflect/types.type:pointer:func:{pointer:named:main.receiver,basic:int32}{}" = linkonce_odr constant { i8, i8, i16, ptr } { i8 -43, i8 0, i16 0, ptr getelementptr ({ [2 x i64], i8, i8, i16, ptr, [2 x ptr] }, ptr @"reflect/types.type:func:{pointer:named:main.receiver,basic:int32}{}", i32 0, i32 1) }, align 8
@"reflect/types.methodname:main.method:func:{basic:int32}{}" = linkonce_odr unnamed_addr constant [17 x i8] c"main\00main\00method\00", align 1
@"reflect/types.type:named:main.receiver" = linkonce_odr constant { i8, i8, i16, ptr, ptr, ptr, [14 x i8] } { i8 -6, i8 0, i16 0, ptr getelementptr ({ ptr, i8, i8, i16, ptr, { i64, [1 x ptr], [1 x ptr], [1 x ptr], [1 x i64] } }, ptr @"reflect/types.type:pointer:named:main.receiver", i32 0, i32 1), ptr @"reflect/types.type:struct:{}", ptr @"reflect/types.type.pkgpath:main", [14 x i8] c"main.receiver\00" }, align 8
@"reflect/types.type.pkgpath:main" = linkonce_odr unnamed_addr constant [5 x i8] c"main\00", align 1
@"reflect/types.type:struct:{}" = linkonce_odr constant { i8, i8, i16, ptr, ptr, i32, i16, ptr, [0 x %runtime.structField] } { i8 -38, i8 0, i16 0, ptr @"reflect/types.type:pointer:struct:{}", ptr @"reflect/types.type.pkgpath.empty", i32 0, i16 0, ptr inttoptr (i64 3 to ptr), [0 x %runtime.structField] zeroinitializer }, align 8
@"reflect/types.type.pkgpath.empty" = linkonce_odr unnamed_addr constant [1 x i8] zeroinitializer, align 1
@"reflect/types.type:pointer:struct:{}" = linkonce_odr constant { i8, i8, i16, ptr } { i8 -43, i8 0, i16 0, ptr @"reflect/types.type:struct:{}" }, align 8
@"main.$methods.method:func:{basic:int32}{}" = linkonce_odr constant i8 0, align 1
@"pointer:named:main.receiver$methodset" = linkonce_odr unnamed_addr constant { i64, [1 x ptr], { ptr } } { i64 1, [1 x ptr] [ptr @"main.$methods.method:func:{basic:int32}{}"], { ptr } { ptr @"exportedMethod$invoke" } }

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

declare signext i32 @extern(i8 signext, i8 zeroext, i16 signext, i16 zeroext, i32 signext, i32 signext, i64, i1 zeroext, ptr readonly captures(none), i64, i8 zeroext) #1

; Function Attrs: nounwind
define zeroext i1 @exported(i32 signext %a) #0 {
entry:
  %0 = icmp eq i32 %a, 0
  ret i1 %0
}

; Function Attrs: nounwind
define hidden i32 @main.internal(i32 %a, ptr %context) unnamed_addr #0 {
entry:
  %0 = call zeroext i1 @exported(i32 signext %a)
  %1 = call signext i32 @extern(i8 signext 1, i8 zeroext 2, i16 signext 3, i16 zeroext 4, i32 signext %a, i32 signext 6, i64 7, i1 zeroext %0, ptr null, i64 0, i8 zeroext 8) #2
  ret i32 %1
}

; Function Attrs: nounwind
define void @exportedMethod(ptr captures(none) %r, i32 signext %a) #0 {
entry:
  ret void
}

; Function Attrs: nounwind
define hidden %runtime._interface @main.makeInterface(ptr %r, ptr %context) unnamed_addr #0 {
entry:
  %0 = insertvalue %runtime._interface { ptr getelementptr ({ ptr, i8, i8, i16, ptr, { i64, [1 x ptr], [1 x ptr], [1 x ptr], [1 x i64] } }, ptr @"reflect/types.type:pointer:named:main.receiver", i32 0, i32 1), ptr undef }, ptr %r, 1
  ret %runtime._interface %0
}

; Function Attrs: nounwind
define weak_odr void @"reflect/makefunc:func:{basic:int32}{}"(i32 %0, ptr %1) #0 {
entry:
  %arg = alloca i32, align 4
  store i32 %0, ptr %arg, align 4
  %args = alloca [1 x ptr], align 8
  store ptr %arg, ptr %args, align 8
  call void @"internal/reflectlite.makeFuncCall"(ptr %1, ptr nonnull %args, ptr null, ptr undef) #2
  ret void
}

declare void @"internal/reflectlite.makeFuncCall"(ptr, ptr, ptr, ptr) #1

declare ptr @"internal/reflectlite.dynamicMethodContext"(ptr, ptr, ptr, ptr) #1

declare i1 @"internal/reflectlite.dynamicTypeHasMethod"(ptr, ptr, ptr) #1

; Function Attrs: nounwind
define weak_odr void @"reflect/call:func:{pointer:named:main.receiver,basic:int32}{}"(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4) #0 {
entry:
  %5 = inttoptr i64 %0 to ptr
  %6 = load ptr, ptr %2, align 8
  %7 = load ptr, ptr %6, align 8
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %9 = load ptr, ptr %8, align 8
  %10 = load i32, ptr %9, align 4
  call void %5(ptr %7, i32 %10, ptr %1) #2
  ret void
}

; Function Attrs: nounwind
define weak_odr void @"reflect/makefunc:func:{pointer:named:main.receiver,basic:int32}{}"(ptr %0, i32 %1, ptr %2) #0 {
entry:
  %arg = alloca ptr, align 8
  store ptr %0, ptr %arg, align 8
  %arg1 = alloca i32, align 4
  store i32 %1, ptr %arg1, align 4
  %args = alloca [2 x ptr], align 8
  store ptr %arg, ptr %args, align 8
  %3 = getelementptr inbounds nuw i8, ptr %args, i64 8
  store ptr %arg1, ptr %3, align 8
  call void @"internal/reflectlite.makeFuncCall"(ptr %2, ptr nonnull %args, ptr null, ptr undef) #2
  ret void
}

; Function Attrs: nounwind
define linkonce_odr void @"reflect/method:exportedMethod:func:{pointer:named:main.receiver,basic:int32}{}"(ptr %0, i32 %1, ptr %2) #0 {
entry:
  call void @exportedMethod(ptr %0, i32 signext %1)
  ret void
}

; Function Attrs: nounwind
define linkonce_odr void @"exportedMethod$invoke"(ptr %0, i32 %1) unnamed_addr #0 {
entry:
  call void @exportedMethod(ptr %0, i32 signext %1)
  ret void
}

attributes #0 = { nounwind "target-features"="+64bit,+a,+c,+d,+f,+m,+zaamo,+zalrsc,+zcd,+zicsr,+zifencei,+zmmul,-relax" }
attributes #1 = { "target-features"="+64bit,+a,+c,+d,+f,+m,+zaamo,+zalrsc,+zcd,+zicsr,+zifencei,+zmmul,-relax" }
attributes #2 = { nounwind }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"target-abi", !"lp64"}
