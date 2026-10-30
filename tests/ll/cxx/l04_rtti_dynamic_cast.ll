; ModuleID = 'l04_rtti_dynamic_cast.cpp'
source_filename = "l04_rtti_dynamic_cast.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Parrot = type { %struct.Bird, %struct.Pet.base, i32 }
%struct.Bird = type { %struct.Animal }
%struct.Animal = type { ptr }
%struct.Pet.base = type <{ ptr, i32 }>
%"class.std::type_info" = type { ptr, ptr }

$_ZTS6Animal = comdat any

$_ZTI6Animal = comdat any

$_ZTS3Dog = comdat any

$_ZTS3Pet = comdat any

$_ZTI3Pet = comdat any

$_ZTI3Dog = comdat any

$_ZTS6Parrot = comdat any

$_ZTS4Bird = comdat any

$_ZTI4Bird = comdat any

$_ZTI6Parrot = comdat any

@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS6Animal = linkonce_odr dso_local constant [8 x i8] c"6Animal\00", comdat, align 1
@_ZTI6Animal = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS6Animal }, comdat, align 8
@_ZTVN10__cxxabiv121__vmi_class_type_infoE = external global [0 x ptr]
@_ZTS3Dog = linkonce_odr dso_local constant [5 x i8] c"3Dog\00", comdat, align 1
@_ZTS3Pet = linkonce_odr dso_local constant [5 x i8] c"3Pet\00", comdat, align 1
@_ZTI3Pet = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS3Pet }, comdat, align 8
@_ZTI3Dog = linkonce_odr dso_local constant { ptr, ptr, i32, i32, ptr, i64, ptr, i64 } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv121__vmi_class_type_infoE, i64 2), ptr @_ZTS3Dog, i32 0, i32 2, ptr @_ZTI6Animal, i64 2, ptr @_ZTI3Pet, i64 2050 }, comdat, align 8
@_ZTISt8bad_cast = external constant ptr
@_ZTS6Parrot = linkonce_odr dso_local constant [8 x i8] c"6Parrot\00", comdat, align 1
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTS4Bird = linkonce_odr dso_local constant [6 x i8] c"4Bird\00", comdat, align 1
@_ZTI4Bird = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS4Bird, ptr @_ZTI6Animal }, comdat, align 8
@_ZTI6Parrot = linkonce_odr dso_local constant { ptr, ptr, i32, i32, ptr, i64, ptr, i64 } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv121__vmi_class_type_infoE, i64 2), ptr @_ZTS6Parrot, i32 0, i32 2, ptr @_ZTI4Bird, i64 2, ptr @_ZTI3Pet, i64 2050 }, comdat, align 8

; Function Attrs: mustprogress nofree nounwind willreturn memory(read) uwtable
define dso_local noundef i32 @_Z10count_dogsPKP6Animali(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = icmp sgt i32 %1, 0, !dbg !11
  br i1 %3, label %4, label %6, !dbg !12

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64, !dbg !11
  br label %8, !dbg !12

6:                                                ; preds = %16, %2
  %7 = phi i32 [ 0, %2 ], [ %20, %16 ], !dbg !13
  ret i32 %7, !dbg !14

8:                                                ; preds = %4, %16
  %9 = phi i64 [ 0, %4 ], [ %21, %16 ]
  %10 = phi i32 [ 0, %4 ], [ %20, %16 ]
  %11 = getelementptr inbounds ptr, ptr %0, i64 %9, !dbg !15
  %12 = load ptr, ptr %11, align 8, !dbg !15, !tbaa !16
  %13 = icmp eq ptr %12, null, !dbg !20
  br i1 %13, label %16, label %14, !dbg !20

14:                                               ; preds = %8
  %15 = tail call ptr @__dynamic_cast(ptr nonnull %12, ptr nonnull @_ZTI6Animal, ptr nonnull @_ZTI3Dog, i64 0) #6, !dbg !20
  br label %16, !dbg !20

16:                                               ; preds = %8, %14
  %17 = phi ptr [ %15, %14 ], [ null, %8 ], !dbg !20
  %18 = icmp ne ptr %17, null, !dbg !20
  %19 = zext i1 %18 to i32, !dbg !20
  %20 = add nuw nsw i32 %10, %19, !dbg !20
  %21 = add nuw nsw i64 %9, 1, !dbg !21
  %22 = icmp eq i64 %21, %5, !dbg !11
  br i1 %22, label %6, label %8, !dbg !12, !llvm.loop !22
}

; Function Attrs: nofree nounwind memory(read)
declare ptr @__dynamic_cast(ptr, ptr, ptr, i64) local_unnamed_addr #1

; Function Attrs: mustprogress nofree nounwind willreturn memory(read) uwtable
define dso_local noundef ptr @_Z13animal_to_petP6Animal(ptr noundef readonly %0) local_unnamed_addr #0 !dbg !25 {
  %2 = icmp eq ptr %0, null, !dbg !26
  br i1 %2, label %5, label %3, !dbg !26

3:                                                ; preds = %1
  %4 = tail call ptr @__dynamic_cast(ptr nonnull %0, ptr nonnull @_ZTI6Animal, ptr nonnull @_ZTI3Pet, i64 -2) #6, !dbg !26
  br label %5, !dbg !26

5:                                                ; preds = %1, %3
  %6 = phi ptr [ %4, %3 ], [ null, %1 ], !dbg !26
  ret ptr %6, !dbg !27
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @_Z12most_derivedP6Animal(ptr noundef readonly %0) local_unnamed_addr #2 !dbg !28 {
  %2 = icmp eq ptr %0, null, !dbg !29
  br i1 %2, label %8, label %3, !dbg !29

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !dbg !29, !tbaa !30
  %5 = getelementptr inbounds i64, ptr %4, i64 -2, !dbg !29
  %6 = load i64, ptr %5, align 8, !dbg !29
  %7 = getelementptr inbounds i8, ptr %0, i64 %6, !dbg !29
  br label %8, !dbg !29

8:                                                ; preds = %1, %3
  %9 = phi ptr [ %7, %3 ], [ null, %1 ], !dbg !29
  ret ptr %9, !dbg !32
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z12parrot_wordsR6Animal(ptr noundef nonnull readonly align 8 dereferenceable(8) %0) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !33 {
  %2 = tail call ptr @__dynamic_cast(ptr nonnull %0, ptr nonnull @_ZTI6Animal, ptr nonnull @_ZTI6Parrot, i64 0) #6, !dbg !34
  %3 = icmp eq ptr %2, null, !dbg !34
  br i1 %3, label %4, label %6, !dbg !34

4:                                                ; preds = %1
  invoke void @__cxa_bad_cast() #7
          to label %5 unwind label %9, !dbg !34

5:                                                ; preds = %4
  unreachable, !dbg !34

6:                                                ; preds = %1
  %7 = getelementptr inbounds %struct.Parrot, ptr %2, i64 0, i32 2, !dbg !35
  %8 = load i32, ptr %7, align 4, !dbg !35, !tbaa !36
  br label %17, !dbg !42

9:                                                ; preds = %4
  %10 = landingpad { ptr, i32 }
          catch ptr @_ZTISt8bad_cast, !dbg !43
  %11 = extractvalue { ptr, i32 } %10, 1, !dbg !43
  %12 = tail call i32 @llvm.eh.typeid.for(ptr nonnull @_ZTISt8bad_cast) #6, !dbg !44
  %13 = icmp eq i32 %11, %12, !dbg !44
  br i1 %13, label %14, label %19, !dbg !44

14:                                               ; preds = %9
  %15 = extractvalue { ptr, i32 } %10, 0, !dbg !43
  %16 = tail call ptr @__cxa_begin_catch(ptr %15) #6, !dbg !44
  tail call void @__cxa_end_catch(), !dbg !45
  br label %17

17:                                               ; preds = %14, %6
  %18 = phi i32 [ -1, %14 ], [ %8, %6 ], !dbg !46
  ret i32 %18, !dbg !43

19:                                               ; preds = %9
  resume { ptr, i32 } %10, !dbg !44
}

declare void @__cxa_bad_cast() local_unnamed_addr

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.eh.typeid.for(ptr) #4

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef zeroext i1 @_Z9same_typeRK6AnimalS1_(ptr nocapture noundef nonnull readonly align 8 dereferenceable(8) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(8) %1) local_unnamed_addr #2 !dbg !47 {
  %3 = load ptr, ptr %0, align 8, !dbg !48, !tbaa !30
  %4 = getelementptr inbounds ptr, ptr %3, i64 -1, !dbg !48
  %5 = load ptr, ptr %4, align 8, !dbg !48
  %6 = load ptr, ptr %1, align 8, !dbg !49, !tbaa !30
  %7 = getelementptr inbounds ptr, ptr %6, i64 -1, !dbg !49
  %8 = load ptr, ptr %7, align 8, !dbg !49
  %9 = getelementptr inbounds %"class.std::type_info", ptr %5, i64 0, i32 1, !dbg !50
  %10 = load ptr, ptr %9, align 8, !dbg !50, !tbaa !54
  %11 = getelementptr inbounds %"class.std::type_info", ptr %8, i64 0, i32 1, !dbg !56
  %12 = load ptr, ptr %11, align 8, !dbg !56, !tbaa !54
  %13 = icmp eq ptr %10, %12, !dbg !57
  ret i1 %13, !dbg !60
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @_Z9type_nameRK6Animal(ptr nocapture noundef nonnull readonly align 8 dereferenceable(8) %0) local_unnamed_addr #2 !dbg !61 {
  %2 = load ptr, ptr %0, align 8, !dbg !62, !tbaa !30
  %3 = getelementptr inbounds ptr, ptr %2, i64 -1, !dbg !62
  %4 = load ptr, ptr %3, align 8, !dbg !62
  %5 = getelementptr inbounds %"class.std::type_info", ptr %4, i64 0, i32 1, !dbg !63
  %6 = load ptr, ptr %5, align 8, !dbg !63, !tbaa !54
  ret ptr %6, !dbg !66
}

; Function Attrs: mustprogress uwtable
define dso_local noundef zeroext i1 @_Z13is_bird_exactPK6Animal(ptr noundef readonly %0) local_unnamed_addr #3 !dbg !67 {
  %2 = icmp eq ptr %0, null, !dbg !68
  br i1 %2, label %3, label %4, !dbg !68

3:                                                ; preds = %1
  tail call void @__cxa_bad_typeid() #7, !dbg !68
  unreachable, !dbg !68

4:                                                ; preds = %1
  %5 = load ptr, ptr %0, align 8, !dbg !68, !tbaa !30
  %6 = getelementptr inbounds ptr, ptr %5, i64 -1, !dbg !68
  %7 = load ptr, ptr %6, align 8, !dbg !68
  %8 = getelementptr inbounds %"class.std::type_info", ptr %7, i64 0, i32 1, !dbg !69
  %9 = load ptr, ptr %8, align 8, !dbg !69, !tbaa !54
  %10 = icmp eq ptr %9, @_ZTS4Bird, !dbg !71
  ret i1 %10, !dbg !73
}

declare void @__cxa_bad_typeid() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull align 8 dereferenceable(16) ptr @_Z11static_infov() local_unnamed_addr #5 !dbg !74 {
  ret ptr @_ZTI6Parrot, !dbg !75
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i64 @_Z9type_hashRK6Animal(ptr nocapture noundef nonnull readonly align 8 dereferenceable(8) %0) local_unnamed_addr #2 !dbg !76 {
  %2 = load ptr, ptr %0, align 8, !dbg !77, !tbaa !30
  %3 = getelementptr inbounds ptr, ptr %2, i64 -1, !dbg !77
  %4 = load ptr, ptr %3, align 8, !dbg !77
  %5 = getelementptr inbounds %"class.std::type_info", ptr %4, i64 0, i32 1, !dbg !78
  %6 = load ptr, ptr %5, align 8, !dbg !78, !tbaa !54
  %7 = ptrtoint ptr %6 to i64, !dbg !81
  ret i64 %7, !dbg !84
}

attributes #0 = { mustprogress nofree nounwind willreturn memory(read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { nofree nounwind memory(read) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { nofree nosync nounwind memory(none) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nounwind }
attributes #7 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l04_rtti_dynamic_cast.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "count_dogs", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 12, column: 21, scope: !8)
!12 = !DILocation(line: 12, column: 3, scope: !8)
!13 = !DILocation(line: 0, scope: !8)
!14 = !DILocation(line: 14, column: 3, scope: !8)
!15 = !DILocation(line: 13, column: 29, scope: !8)
!16 = !{!17, !17, i64 0}
!17 = !{!"any pointer", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !DILocation(line: 13, column: 9, scope: !8)
!21 = !DILocation(line: 12, column: 26, scope: !8)
!22 = distinct !{!22, !12, !23, !24}
!23 = !DILocation(line: 13, column: 38, scope: !8)
!24 = !{!"llvm.loop.mustprogress"}
!25 = distinct !DISubprogram(name: "animal_to_pet", scope: !1, file: !1, line: 17, type: !9, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 17, column: 40, scope: !25)
!27 = !DILocation(line: 17, column: 33, scope: !25)
!28 = distinct !DISubprogram(name: "most_derived", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = !DILocation(line: 19, column: 40, scope: !28)
!30 = !{!31, !31, i64 0}
!31 = !{!"vtable pointer", !19, i64 0}
!32 = !DILocation(line: 19, column: 33, scope: !28)
!33 = distinct !DISubprogram(name: "parrot_words", scope: !1, file: !1, line: 21, type: !9, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = !DILocation(line: 23, column: 12, scope: !33)
!35 = !DILocation(line: 23, column: 38, scope: !33)
!36 = !{!37, !41, i64 20}
!37 = !{!"_ZTS6Parrot", !38, i64 0, !40, i64 8, !41, i64 20}
!38 = !{!"_ZTS4Bird", !39, i64 0}
!39 = !{!"_ZTS6Animal"}
!40 = !{!"_ZTS3Pet", !41, i64 8}
!41 = !{!"int", !18, i64 0}
!42 = !DILocation(line: 23, column: 5, scope: !33)
!43 = !DILocation(line: 27, column: 1, scope: !33)
!44 = !DILocation(line: 24, column: 3, scope: !33)
!45 = !DILocation(line: 26, column: 3, scope: !33)
!46 = !DILocation(line: 0, scope: !33)
!47 = distinct !DISubprogram(name: "same_type", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = !DILocation(line: 29, column: 59, scope: !47)
!49 = !DILocation(line: 29, column: 72, scope: !47)
!50 = !DILocation(line: 308, column: 25, scope: !51, inlinedAt: !53)
!51 = distinct !DISubprogram(name: "operator==", scope: !52, file: !52, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!52 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/typeinfo", directory: "")
!53 = distinct !DILocation(line: 29, column: 69, scope: !47)
!54 = !{!55, !17, i64 8}
!55 = !{!"_ZTSSt9type_info", !17, i64 8}
!56 = !DILocation(line: 308, column: 44, scope: !51, inlinedAt: !53)
!57 = !DILocation(line: 204, column: 20, scope: !58, inlinedAt: !59)
!58 = distinct !DISubprogram(name: "__eq", scope: !52, file: !52, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = distinct !DILocation(line: 308, column: 12, scope: !51, inlinedAt: !53)
!60 = !DILocation(line: 29, column: 52, scope: !47)
!61 = distinct !DISubprogram(name: "type_name", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = !DILocation(line: 31, column: 49, scope: !61)
!63 = !DILocation(line: 294, column: 99, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "name", scope: !52, file: !52, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = distinct !DILocation(line: 31, column: 59, scope: !61)
!66 = !DILocation(line: 31, column: 42, scope: !61)
!67 = distinct !DISubprogram(name: "is_bird_exact", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 33, column: 46, scope: !67)
!69 = !DILocation(line: 308, column: 25, scope: !51, inlinedAt: !70)
!70 = distinct !DILocation(line: 33, column: 57, scope: !67)
!71 = !DILocation(line: 204, column: 20, scope: !58, inlinedAt: !72)
!72 = distinct !DILocation(line: 308, column: 12, scope: !51, inlinedAt: !70)
!73 = !DILocation(line: 33, column: 39, scope: !67)
!74 = distinct !DISubprogram(name: "static_info", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = !DILocation(line: 35, column: 39, scope: !74)
!76 = distinct !DISubprogram(name: "type_hash", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!77 = !DILocation(line: 37, column: 51, scope: !76)
!78 = !DILocation(line: 300, column: 84, scope: !79, inlinedAt: !80)
!79 = distinct !DISubprogram(name: "hash_code", scope: !52, file: !52, line: 300, type: !9, scopeLine: 300, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!80 = distinct !DILocation(line: 37, column: 61, scope: !76)
!81 = !DILocation(line: 201, column: 14, scope: !82, inlinedAt: !83)
!82 = distinct !DISubprogram(name: "__hash", scope: !52, file: !52, line: 200, type: !9, scopeLine: 200, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!83 = distinct !DILocation(line: 300, column: 69, scope: !79, inlinedAt: !80)
!84 = !DILocation(line: 37, column: 44, scope: !76)
