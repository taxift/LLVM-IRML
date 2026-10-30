; ModuleID = 'p14_fft.cpp'
source_filename = "p14_fft.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::complex" = type { double, double }
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::vector.1" = type { ptr, ptr, %"class.std::__1::__compressed_pair.2" }
%"class.std::__1::__compressed_pair.2" = type { %"struct.std::__1::__compressed_pair_elem.3" }
%"struct.std::__1::__compressed_pair_elem.3" = type { ptr }
%"class.std::__1::vector.8" = type { ptr, ptr, %"class.std::__1::__compressed_pair.9" }
%"class.std::__1::__compressed_pair.9" = type { %"struct.std::__1::__compressed_pair_elem.10" }
%"struct.std::__1::__compressed_pair_elem.10" = type { ptr }
%"class.std::__1::vector.17" = type { ptr, ptr, %"class.std::__1::__compressed_pair.18" }
%"class.std::__1::__compressed_pair.18" = type { %"struct.std::__1::__compressed_pair_elem.19" }
%"struct.std::__1::__compressed_pair_elem.19" = type { ptr }

$_ZNSt3__1mlB8ne180100IdEENS_7complexIT_EERKS3_S5_ = comdat any

$_ZNKSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

$_ZNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE8__appendEm = comdat any

$_ZNKSt3__16vectorIxNS_9allocatorIxEEE20__throw_length_errorB8ne180100Ev = comdat any

@constinit = private unnamed_addr constant [5 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5], align 4
@.str = private unnamed_addr constant [6 x i8] c"%lld \00", align 1
@.str.2 = private unnamed_addr constant [25 x i8] c"peak bin=%zu power=%.1f\0A\00", align 1
@.str.3 = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z11bit_reverseRNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEE(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0) local_unnamed_addr #0 !dbg !8 {
  %2 = alloca %"class.std::__1::complex", align 8
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !11
  %4 = load ptr, ptr %3, align 8, !dbg !11, !tbaa !15
  %5 = load ptr, ptr %0, align 8, !dbg !22, !tbaa !23
  %6 = ptrtoint ptr %4 to i64, !dbg !24
  %7 = ptrtoint ptr %5 to i64, !dbg !24
  %8 = sub i64 %6, %7, !dbg !24
  %9 = ashr exact i64 %8, 4, !dbg !24
  %10 = icmp ugt i64 %9, 1, !dbg !25
  br i1 %10, label %11, label %14, !dbg !26

11:                                               ; preds = %1, %28
  %12 = phi i64 [ %21, %28 ], [ 0, %1 ]
  %13 = phi i64 [ %29, %28 ], [ 1, %1 ]
  br label %15, !dbg !27

14:                                               ; preds = %28, %1
  ret void, !dbg !28

15:                                               ; preds = %15, %11
  %16 = phi i64 [ %21, %15 ], [ %12, %11 ], !dbg !29
  %17 = phi i64 [ %18, %15 ], [ %9, %11 ]
  %18 = lshr i64 %17, 1, !dbg !29
  %19 = and i64 %18, %16, !dbg !30
  %20 = icmp eq i64 %19, 0, !dbg !31
  %21 = xor i64 %18, %16, !dbg !32
  br i1 %20, label %22, label %15, !dbg !27, !llvm.loop !33

22:                                               ; preds = %15
  %23 = icmp ult i64 %13, %21, !dbg !36
  br i1 %23, label %24, label %28, !dbg !37

24:                                               ; preds = %22
  %25 = load ptr, ptr %0, align 8, !dbg !38, !tbaa !23
  %26 = getelementptr inbounds %"class.std::__1::complex", ptr %25, i64 %13, !dbg !41
  %27 = getelementptr inbounds %"class.std::__1::complex", ptr %25, i64 %21, !dbg !42
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2), !dbg !44
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) %26, i64 16, i1 false), !dbg !48, !tbaa.struct !49
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %26, ptr noundef nonnull align 8 dereferenceable(16) %27, i64 16, i1 false), !dbg !52, !tbaa.struct !49
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !53, !tbaa.struct !49
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2), !dbg !54
  br label %28, !dbg !55

28:                                               ; preds = %24, %22
  %29 = add nuw i64 %13, 1, !dbg !56
  %30 = icmp eq i64 %29, %9, !dbg !25
  br i1 %30, label %14, label %11, !dbg !26, !llvm.loop !57
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local void @_Z3fftRNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEEb(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i1 noundef zeroext %1) local_unnamed_addr #0 !dbg !59 {
  %3 = alloca %"class.std::__1::complex", align 8
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !60
  %5 = load ptr, ptr %4, align 8, !dbg !60, !tbaa !15
  %6 = load ptr, ptr %0, align 8, !dbg !62, !tbaa !23
  %7 = ptrtoint ptr %5 to i64, !dbg !63
  %8 = ptrtoint ptr %6 to i64, !dbg !63
  %9 = sub i64 %7, %8, !dbg !63
  %10 = ashr exact i64 %9, 4, !dbg !63
  %11 = icmp ugt i64 %10, 1, !dbg !64
  br i1 %11, label %12, label %226, !dbg !66

12:                                               ; preds = %2, %28
  %13 = phi i64 [ %21, %28 ], [ 0, %2 ]
  %14 = phi i64 [ %29, %28 ], [ 1, %2 ]
  br label %15, !dbg !67

15:                                               ; preds = %15, %12
  %16 = phi i64 [ %21, %15 ], [ %13, %12 ], !dbg !68
  %17 = phi i64 [ %18, %15 ], [ %10, %12 ]
  %18 = lshr i64 %17, 1, !dbg !68
  %19 = and i64 %18, %16, !dbg !69
  %20 = icmp eq i64 %19, 0, !dbg !70
  %21 = xor i64 %18, %16, !dbg !71
  br i1 %20, label %22, label %15, !dbg !67, !llvm.loop !72

22:                                               ; preds = %15
  %23 = icmp ult i64 %14, %21, !dbg !74
  br i1 %23, label %24, label %28, !dbg !75

24:                                               ; preds = %22
  %25 = load ptr, ptr %0, align 8, !dbg !76, !tbaa !23
  %26 = getelementptr inbounds %"class.std::__1::complex", ptr %25, i64 %14, !dbg !78
  %27 = getelementptr inbounds %"class.std::__1::complex", ptr %25, i64 %21, !dbg !79
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3), !dbg !81
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) %26, i64 16, i1 false), !dbg !83, !tbaa.struct !49
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %26, ptr noundef nonnull align 8 dereferenceable(16) %27, i64 16, i1 false), !dbg !84, !tbaa.struct !49
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %27, ptr noundef nonnull align 8 dereferenceable(16) %3, i64 16, i1 false), !dbg !85, !tbaa.struct !49
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3), !dbg !86
  br label %28, !dbg !87

28:                                               ; preds = %24, %22
  %29 = add nuw i64 %14, 1, !dbg !88
  %30 = icmp eq i64 %29, %10, !dbg !64
  br i1 %30, label %31, label %12, !dbg !66, !llvm.loop !89

31:                                               ; preds = %28, %48
  %32 = phi i64 [ %49, %48 ], [ 2, %28 ]
  %33 = uitofp i64 %32 to double, !dbg !91
  %34 = fdiv double 0x401921FB54442D18, %33, !dbg !92
  %35 = fneg double %34, !dbg !93
  %36 = select i1 %1, double %35, double %34, !dbg !93
  %37 = tail call double @llvm.cos.f64(double %36), !dbg !94
  %38 = tail call double @llvm.sin.f64(double %36), !dbg !95
  %39 = lshr exact i64 %32, 1
  %40 = icmp eq i64 %32, 0
  %41 = fcmp uno double %37, 0.000000e+00
  %42 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %37)
  %43 = select i1 %41, double %42, double %37
  %44 = fcmp uno double %38, 0.000000e+00
  %45 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %38)
  br i1 %40, label %48, label %46, !dbg !96

46:                                               ; preds = %31
  %47 = tail call i64 @llvm.umax.i64(i64 %39, i64 1), !dbg !97
  br label %51, !dbg !97

48:                                               ; preds = %223, %31
  %49 = shl i64 %32, 1, !dbg !98
  %50 = icmp ugt i64 %49, %10, !dbg !99
  br i1 %50, label %226, label %31, !dbg !100, !llvm.loop !101

51:                                               ; preds = %46, %223
  %52 = phi i64 [ %224, %223 ], [ 0, %46 ]
  br label %53, !dbg !96

53:                                               ; preds = %218, %51
  %54 = phi i64 [ 0, %51 ], [ %221, %218 ]
  %55 = phi double [ 0.000000e+00, %51 ], [ %220, %218 ]
  %56 = phi double [ 1.000000e+00, %51 ], [ %219, %218 ]
  %57 = add i64 %54, %52, !dbg !103
  %58 = load ptr, ptr %0, align 8, !dbg !104, !tbaa !23
  %59 = getelementptr inbounds %"class.std::__1::complex", ptr %58, i64 %57, !dbg !106
  %60 = load double, ptr %59, align 8, !dbg !107, !tbaa.struct !49
  %61 = getelementptr inbounds i8, ptr %59, i64 8, !dbg !107
  %62 = load double, ptr %61, align 8, !dbg !107, !tbaa.struct !108
  %63 = add i64 %57, %39, !dbg !109
  %64 = getelementptr inbounds %"class.std::__1::complex", ptr %58, i64 %63, !dbg !110
  %65 = load <2 x double>, ptr %64, align 8, !dbg !112, !tbaa !50
  %66 = extractelement <2 x double> %65, i64 0, !dbg !118
  %67 = fmul double %56, %66, !dbg !119
  %68 = extractelement <2 x double> %65, i64 1, !dbg !120
  %69 = fmul double %55, %68, !dbg !121
  %70 = fmul double %55, %66, !dbg !118
  %71 = fmul double %56, %68, !dbg !120
  %72 = fsub double %67, %69, !dbg !122
  %73 = fadd double %70, %71, !dbg !123
  %74 = fcmp uno double %72, 0.000000e+00, !dbg !124
  %75 = fcmp uno double %73, 0.000000e+00
  %76 = and i1 %74, %75, !dbg !128
  br i1 %76, label %77, label %155, !dbg !128

77:                                               ; preds = %53
  %78 = tail call <2 x double> @llvm.fabs.v2f64(<2 x double> %65), !dbg !129
  %79 = fcmp une <2 x double> %78, <double 0x7FF0000000000000, double 0x7FF0000000000000>, !dbg !129
  %80 = extractelement <2 x i1> %79, i64 0, !dbg !132
  %81 = extractelement <2 x i1> %79, i64 1, !dbg !132
  %82 = and i1 %80, %81, !dbg !132
  br i1 %82, label %95, label %83, !dbg !132

83:                                               ; preds = %77
  %84 = extractelement <2 x double> %78, i64 1, !dbg !133
  %85 = fcmp oeq double %84, 0x7FF0000000000000, !dbg !133
  %86 = insertelement <2 x i1> %79, i1 %85, i64 1, !dbg !135
  %87 = select <2 x i1> %86, <2 x double> <double 0.000000e+00, double 1.000000e+00>, <2 x double> <double 1.000000e+00, double 0.000000e+00>, !dbg !135
  %88 = tail call <2 x double> @llvm.copysign.v2f64(<2 x double> %87, <2 x double> %65), !dbg !136
  %89 = fcmp uno double %56, 0.000000e+00, !dbg !139
  %90 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %56), !dbg !141
  %91 = select i1 %89, double %90, double %56, !dbg !141
  %92 = fcmp uno double %55, 0.000000e+00, !dbg !142
  br i1 %92, label %93, label %95, !dbg !144

93:                                               ; preds = %83
  %94 = tail call noundef double @llvm.copysign.f64(double 0.000000e+00, double %55), !dbg !145
  br label %95, !dbg !147

95:                                               ; preds = %93, %83, %77
  %96 = phi double [ %94, %93 ], [ %55, %83 ], [ %55, %77 ], !dbg !148
  %97 = phi double [ %91, %93 ], [ %91, %83 ], [ %56, %77 ], !dbg !148
  %98 = phi <2 x double> [ %88, %93 ], [ %88, %83 ], [ %65, %77 ], !dbg !148
  %99 = tail call double @llvm.fabs.f64(double %97), !dbg !149
  %100 = fcmp oeq double %99, 0x7FF0000000000000, !dbg !149
  %101 = tail call double @llvm.fabs.f64(double %96)
  %102 = fcmp oeq double %101, 0x7FF0000000000000
  %103 = or i1 %102, %100, !dbg !151
  br i1 %103, label %127, label %104, !dbg !151

104:                                              ; preds = %95
  br i1 %82, label %105, label %142, !dbg !152

105:                                              ; preds = %104
  %106 = tail call double @llvm.fabs.f64(double %67), !dbg !153
  %107 = fcmp oeq double %106, 0x7FF0000000000000, !dbg !153
  %108 = tail call double @llvm.fabs.f64(double %69)
  %109 = fcmp oeq double %108, 0x7FF0000000000000
  %110 = or i1 %107, %109, !dbg !155
  %111 = tail call double @llvm.fabs.f64(double %70)
  %112 = fcmp oeq double %111, 0x7FF0000000000000
  %113 = or i1 %112, %110, !dbg !155
  %114 = tail call double @llvm.fabs.f64(double %71)
  %115 = fcmp oeq double %114, 0x7FF0000000000000
  %116 = or i1 %115, %113, !dbg !155
  br i1 %116, label %117, label %155, !dbg !155

117:                                              ; preds = %105
  %118 = fcmp uno <2 x double> %98, zeroinitializer, !dbg !156
  %119 = tail call <2 x double> @llvm.copysign.v2f64(<2 x double> zeroinitializer, <2 x double> %98), !dbg !158
  %120 = select <2 x i1> %118, <2 x double> %119, <2 x double> %98, !dbg !158
  %121 = fcmp uno double %97, 0.000000e+00, !dbg !159
  %122 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %97), !dbg !161
  %123 = select i1 %121, double %122, double %97, !dbg !161
  %124 = fcmp uno double %96, 0.000000e+00, !dbg !162
  br i1 %124, label %125, label %142, !dbg !164

125:                                              ; preds = %117
  %126 = tail call noundef double @llvm.copysign.f64(double 0.000000e+00, double %96), !dbg !165
  br label %142, !dbg !167

127:                                              ; preds = %95
  %128 = select i1 %100, double 1.000000e+00, double 0.000000e+00, !dbg !168
  %129 = tail call noundef double @llvm.copysign.f64(double %128, double %97), !dbg !169
  %130 = select i1 %102, double 1.000000e+00, double 0.000000e+00, !dbg !171
  %131 = tail call noundef double @llvm.copysign.f64(double %130, double %96), !dbg !172
  %132 = extractelement <2 x double> %98, i64 0, !dbg !174
  %133 = fcmp uno double %132, 0.000000e+00, !dbg !175
  %134 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %132), !dbg !174
  %135 = select i1 %133, double %134, double %132, !dbg !174
  %136 = extractelement <2 x double> %98, i64 1, !dbg !177
  %137 = fcmp uno double %136, 0.000000e+00, !dbg !177
  %138 = insertelement <2 x double> %98, double %135, i64 0
  br i1 %137, label %139, label %142, !dbg !179

139:                                              ; preds = %127
  %140 = tail call noundef double @llvm.copysign.f64(double 0.000000e+00, double %136), !dbg !180
  %141 = insertelement <2 x double> %138, double %140, i64 1
  br label %142, !dbg !182

142:                                              ; preds = %139, %127, %125, %117, %104
  %143 = phi double [ %123, %117 ], [ %123, %125 ], [ %97, %104 ], [ %129, %139 ], [ %129, %127 ]
  %144 = phi double [ %96, %117 ], [ %126, %125 ], [ %96, %104 ], [ %131, %139 ], [ %131, %127 ]
  %145 = phi <2 x double> [ %120, %117 ], [ %120, %125 ], [ %98, %104 ], [ %141, %139 ], [ %138, %127 ]
  %146 = extractelement <2 x double> %145, i64 1, !dbg !183
  %147 = fneg double %146, !dbg !184
  %148 = fmul double %144, %147, !dbg !184
  %149 = extractelement <2 x double> %145, i64 0, !dbg !185
  %150 = tail call double @llvm.fmuladd.f64(double %149, double %143, double %148), !dbg !184
  %151 = fmul double %150, 0x7FF0000000000000, !dbg !186
  %152 = fmul double %146, %143, !dbg !183
  %153 = tail call double @llvm.fmuladd.f64(double %149, double %144, double %152), !dbg !185
  %154 = fmul double %153, 0x7FF0000000000000, !dbg !187
  br label %155, !dbg !188

155:                                              ; preds = %142, %105, %53
  %156 = phi double [ %72, %53 ], [ %151, %142 ], [ %72, %105 ], !dbg !148
  %157 = phi double [ %73, %53 ], [ %154, %142 ], [ %73, %105 ], !dbg !148
  %158 = fadd double %60, %156, !dbg !189
  %159 = fadd double %62, %157, !dbg !194
  store double %158, ptr %59, align 8, !dbg !195, !tbaa.struct !49
  store double %159, ptr %61, align 8, !dbg !195, !tbaa.struct !108
  %160 = fsub double %60, %156, !dbg !196
  %161 = fsub double %62, %157, !dbg !201
  %162 = load ptr, ptr %0, align 8, !dbg !202, !tbaa !23
  %163 = getelementptr inbounds %"class.std::__1::complex", ptr %162, i64 %63, !dbg !204
  store double %160, ptr %163, align 8, !dbg !205, !tbaa.struct !49
  %164 = getelementptr inbounds i8, ptr %163, i64 8, !dbg !205
  store double %161, ptr %164, align 8, !dbg !205, !tbaa.struct !108
  %165 = fmul double %37, %56, !dbg !206
  %166 = fmul double %38, %55, !dbg !210
  %167 = fmul double %38, %56, !dbg !211
  %168 = fmul double %37, %55, !dbg !212
  %169 = fsub double %165, %166, !dbg !213
  %170 = fadd double %167, %168, !dbg !214
  %171 = fcmp uno double %169, 0.000000e+00, !dbg !215
  %172 = fcmp uno double %170, 0.000000e+00
  %173 = and i1 %171, %172, !dbg !217
  br i1 %173, label %174, label %218, !dbg !217

174:                                              ; preds = %155
  %175 = tail call double @llvm.fabs.f64(double %56), !dbg !218
  %176 = fcmp une double %175, 0x7FF0000000000000, !dbg !218
  %177 = tail call double @llvm.fabs.f64(double %55)
  %178 = fcmp une double %177, 0x7FF0000000000000
  %179 = and i1 %176, %178, !dbg !220
  br i1 %179, label %187, label %180, !dbg !220

180:                                              ; preds = %174
  %181 = select i1 %176, double 0.000000e+00, double 1.000000e+00, !dbg !221
  %182 = tail call noundef double @llvm.copysign.f64(double %181, double %56), !dbg !222
  %183 = fcmp oeq double %177, 0x7FF0000000000000, !dbg !224
  %184 = select i1 %183, double 1.000000e+00, double 0.000000e+00, !dbg !226
  %185 = tail call noundef double @llvm.copysign.f64(double %184, double %55), !dbg !227
  br i1 %44, label %186, label %207, !dbg !229

186:                                              ; preds = %180
  br label %207, !dbg !230

187:                                              ; preds = %174
  %188 = tail call double @llvm.fabs.f64(double %165), !dbg !231
  %189 = fcmp oeq double %188, 0x7FF0000000000000, !dbg !231
  %190 = tail call double @llvm.fabs.f64(double %166)
  %191 = fcmp oeq double %190, 0x7FF0000000000000
  %192 = or i1 %189, %191, !dbg !233
  %193 = tail call double @llvm.fabs.f64(double %167)
  %194 = fcmp oeq double %193, 0x7FF0000000000000
  %195 = or i1 %194, %192, !dbg !233
  %196 = tail call double @llvm.fabs.f64(double %168)
  %197 = fcmp oeq double %196, 0x7FF0000000000000
  %198 = or i1 %197, %195, !dbg !233
  br i1 %198, label %199, label %218, !dbg !233

199:                                              ; preds = %187
  %200 = fcmp uno double %56, 0.000000e+00, !dbg !234
  %201 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %56), !dbg !236
  %202 = select i1 %200, double %201, double %56, !dbg !236
  %203 = fcmp uno double %55, 0.000000e+00, !dbg !237
  %204 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %55), !dbg !239
  %205 = select i1 %203, double %204, double %55, !dbg !239
  br i1 %44, label %206, label %207, !dbg !240

206:                                              ; preds = %199
  br label %207, !dbg !241

207:                                              ; preds = %206, %199, %186, %180
  %208 = phi double [ %202, %199 ], [ %202, %206 ], [ %182, %180 ], [ %182, %186 ]
  %209 = phi double [ %205, %199 ], [ %205, %206 ], [ %185, %180 ], [ %185, %186 ]
  %210 = phi double [ %38, %199 ], [ %45, %206 ], [ %38, %180 ], [ %45, %186 ]
  %211 = fneg double %209, !dbg !242
  %212 = fmul double %210, %211, !dbg !242
  %213 = tail call double @llvm.fmuladd.f64(double %208, double %43, double %212), !dbg !242
  %214 = fmul double %213, 0x7FF0000000000000, !dbg !243
  %215 = fmul double %209, %43, !dbg !244
  %216 = tail call double @llvm.fmuladd.f64(double %208, double %210, double %215), !dbg !245
  %217 = fmul double %216, 0x7FF0000000000000, !dbg !246
  br label %218, !dbg !247

218:                                              ; preds = %207, %187, %155
  %219 = phi double [ %169, %155 ], [ %214, %207 ], [ %169, %187 ], !dbg !248
  %220 = phi double [ %170, %155 ], [ %217, %207 ], [ %170, %187 ], !dbg !248
  %221 = add nuw nsw i64 %54, 1, !dbg !249
  %222 = icmp eq i64 %221, %47, !dbg !250
  br i1 %222, label %223, label %53, !dbg !96, !llvm.loop !251

223:                                              ; preds = %218
  %224 = add i64 %52, %32, !dbg !253
  %225 = icmp ult i64 %224, %10, !dbg !254
  br i1 %225, label %51, label %48, !dbg !97, !llvm.loop !255

226:                                              ; preds = %48, %2
  br i1 %1, label %227, label %270, !dbg !257

227:                                              ; preds = %226
  %228 = load ptr, ptr %0, align 8, !dbg !258, !tbaa !23
  %229 = load ptr, ptr %4, align 8, !dbg !261, !tbaa !15
  %230 = icmp eq ptr %228, %229, !dbg !264
  br i1 %230, label %270, label %231, !dbg !270

231:                                              ; preds = %227
  %232 = ptrtoint ptr %229 to i64, !dbg !264
  %233 = ptrtoint ptr %228 to i64, !dbg !261
  %234 = uitofp i64 %10 to double
  %235 = add i64 %232, -16, !dbg !270
  %236 = sub i64 %235, %233, !dbg !270
  %237 = lshr i64 %236, 4, !dbg !270
  %238 = add nuw nsw i64 %237, 1, !dbg !270
  %239 = icmp ult i64 %236, 48, !dbg !270
  br i1 %239, label %260, label %240, !dbg !270

240:                                              ; preds = %231
  %241 = and i64 %238, 2305843009213693948, !dbg !270
  %242 = shl i64 %241, 4, !dbg !270
  %243 = getelementptr i8, ptr %228, i64 %242, !dbg !270
  %244 = insertelement <4 x double> poison, double %234, i64 0, !dbg !270
  %245 = shufflevector <4 x double> %244, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !270
  br label %246, !dbg !270

246:                                              ; preds = %246, %240
  %247 = phi i64 [ 0, %240 ], [ %256, %246 ]
  %248 = shl i64 %247, 4, !dbg !270
  %249 = getelementptr i8, ptr %228, i64 %248, !dbg !270
  %250 = load <8 x double>, ptr %249, align 8, !dbg !271, !tbaa !50
  %251 = shufflevector <8 x double> %250, <8 x double> poison, <4 x i32> <i32 0, i32 2, i32 4, i32 6>, !dbg !271
  %252 = shufflevector <8 x double> %250, <8 x double> poison, <4 x i32> <i32 1, i32 3, i32 5, i32 7>, !dbg !271
  %253 = fdiv <4 x double> %251, %245, !dbg !271
  %254 = fdiv <4 x double> %252, %245, !dbg !274
  %255 = shufflevector <4 x double> %253, <4 x double> %254, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>, !dbg !274
  store <8 x double> %255, ptr %249, align 8, !dbg !274, !tbaa !50
  %256 = add nuw i64 %247, 4
  %257 = icmp eq i64 %256, %241
  br i1 %257, label %258, label %246, !llvm.loop !275

258:                                              ; preds = %246
  %259 = icmp eq i64 %238, %241, !dbg !270
  br i1 %259, label %270, label %260, !dbg !270

260:                                              ; preds = %231, %258
  %261 = phi ptr [ %228, %231 ], [ %243, %258 ]
  %262 = insertelement <2 x double> poison, double %234, i64 0
  %263 = shufflevector <2 x double> %262, <2 x double> poison, <2 x i32> zeroinitializer
  br label %264, !dbg !276

264:                                              ; preds = %260, %264
  %265 = phi ptr [ %268, %264 ], [ %261, %260 ]
  %266 = load <2 x double>, ptr %265, align 8, !dbg !271, !tbaa !50
  %267 = fdiv <2 x double> %266, %263, !dbg !271
  store <2 x double> %267, ptr %265, align 8, !dbg !271, !tbaa !50
  %268 = getelementptr inbounds %"class.std::__1::complex", ptr %265, i64 1, !dbg !280
  %269 = icmp eq ptr %268, %229, !dbg !264
  br i1 %269, label %270, label %264, !dbg !270, !llvm.loop !283

270:                                              ; preds = %264, %258, %227, %226
  ret void, !dbg !284
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.cos.f64(double) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sin.f64(double) #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden { double, double } @_ZNSt3__1mlB8ne180100IdEENS_7complexIT_EERKS3_S5_(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(16) %1) local_unnamed_addr #4 comdat !dbg !116 {
  %3 = load <2 x double>, ptr %0, align 8, !dbg !285, !tbaa !50
  %4 = shufflevector <2 x double> %3, <2 x double> poison, <4 x i32> <i32 0, i32 1, i32 0, i32 1>, !dbg !285
  %5 = load <2 x double>, ptr %1, align 8, !dbg !287, !tbaa !50
  %6 = shufflevector <2 x double> %5, <2 x double> poison, <4 x i32> <i32 0, i32 1, i32 1, i32 0>, !dbg !287
  %7 = fmul <4 x double> %4, %6, !dbg !289
  %8 = shufflevector <4 x double> %7, <4 x double> poison, <2 x i32> <i32 0, i32 3>, !dbg !290
  %9 = shufflevector <4 x double> %7, <4 x double> poison, <2 x i32> <i32 1, i32 2>, !dbg !290
  %10 = fsub <2 x double> %8, %9, !dbg !290
  %11 = fadd <2 x double> %8, %9, !dbg !290
  %12 = shufflevector <2 x double> %10, <2 x double> %11, <2 x i32> <i32 0, i32 3>, !dbg !290
  %13 = fcmp uno <2 x double> %12, zeroinitializer, !dbg !291
  %14 = extractelement <2 x i1> %13, i64 0, !dbg !293
  %15 = extractelement <2 x i1> %13, i64 1, !dbg !293
  %16 = and i1 %14, %15, !dbg !293
  %17 = extractelement <2 x double> %10, i64 0, !dbg !293
  %18 = extractelement <2 x double> %11, i64 1, !dbg !293
  br i1 %16, label %19, label %94, !dbg !293

19:                                               ; preds = %2
  %20 = tail call <2 x double> @llvm.fabs.v2f64(<2 x double> %3), !dbg !294
  %21 = fcmp une <2 x double> %20, <double 0x7FF0000000000000, double 0x7FF0000000000000>, !dbg !294
  %22 = extractelement <2 x i1> %21, i64 0, !dbg !296
  %23 = extractelement <2 x i1> %21, i64 1, !dbg !296
  %24 = and i1 %22, %23, !dbg !296
  %25 = extractelement <2 x double> %5, i64 0, !dbg !296
  %26 = extractelement <2 x double> %5, i64 1, !dbg !296
  br i1 %24, label %39, label %27, !dbg !296

27:                                               ; preds = %19
  %28 = extractelement <2 x double> %20, i64 1, !dbg !297
  %29 = fcmp oeq double %28, 0x7FF0000000000000, !dbg !297
  %30 = insertelement <2 x i1> %21, i1 %29, i64 1, !dbg !299
  %31 = select <2 x i1> %30, <2 x double> <double 0.000000e+00, double 1.000000e+00>, <2 x double> <double 1.000000e+00, double 0.000000e+00>, !dbg !299
  %32 = tail call <2 x double> @llvm.copysign.v2f64(<2 x double> %31, <2 x double> %3), !dbg !300
  %33 = fcmp uno double %25, 0.000000e+00, !dbg !302
  %34 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %25), !dbg !304
  %35 = select i1 %33, double %34, double %25, !dbg !304
  %36 = fcmp uno double %26, 0.000000e+00, !dbg !305
  br i1 %36, label %37, label %39, !dbg !307

37:                                               ; preds = %27
  %38 = tail call noundef double @llvm.copysign.f64(double 0.000000e+00, double %26), !dbg !308
  br label %39, !dbg !310

39:                                               ; preds = %19, %27, %37
  %40 = phi double [ %38, %37 ], [ %26, %27 ], [ %26, %19 ], !dbg !311
  %41 = phi double [ %35, %37 ], [ %35, %27 ], [ %25, %19 ], !dbg !311
  %42 = phi <2 x double> [ %32, %37 ], [ %32, %27 ], [ %3, %19 ], !dbg !311
  %43 = tail call double @llvm.fabs.f64(double %41), !dbg !312
  %44 = fcmp oeq double %43, 0x7FF0000000000000, !dbg !312
  %45 = tail call double @llvm.fabs.f64(double %40)
  %46 = fcmp oeq double %45, 0x7FF0000000000000
  %47 = or i1 %46, %44, !dbg !314
  br i1 %47, label %48, label %61, !dbg !314

48:                                               ; preds = %39
  %49 = select i1 %44, double 1.000000e+00, double 0.000000e+00, !dbg !315
  %50 = tail call noundef double @llvm.copysign.f64(double %49, double %41), !dbg !316
  %51 = select i1 %46, double 1.000000e+00, double 0.000000e+00, !dbg !318
  %52 = tail call noundef double @llvm.copysign.f64(double %51, double %40), !dbg !319
  %53 = extractelement <2 x double> %42, i64 0, !dbg !321
  %54 = fcmp uno double %53, 0.000000e+00, !dbg !322
  %55 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %53), !dbg !321
  %56 = select i1 %54, double %55, double %53, !dbg !321
  %57 = extractelement <2 x double> %42, i64 1, !dbg !324
  %58 = fcmp uno double %57, 0.000000e+00, !dbg !325
  br i1 %58, label %59, label %82, !dbg !324

59:                                               ; preds = %48
  %60 = tail call noundef double @llvm.copysign.f64(double 0.000000e+00, double %57), !dbg !327
  br label %82, !dbg !329

61:                                               ; preds = %39
  %62 = extractelement <2 x double> %42, i64 0, !dbg !330
  %63 = extractelement <2 x double> %42, i64 1, !dbg !330
  br i1 %24, label %64, label %82, !dbg !330

64:                                               ; preds = %61
  %65 = tail call <4 x double> @llvm.fabs.v4f64(<4 x double> %7)
  %66 = fcmp oeq <4 x double> %65, <double 0x7FF0000000000000, double 0x7FF0000000000000, double 0x7FF0000000000000, double 0x7FF0000000000000>
  %67 = bitcast <4 x i1> %66 to i4, !dbg !331
  %68 = icmp eq i4 %67, 0, !dbg !331
  br i1 %68, label %94, label %69, !dbg !331

69:                                               ; preds = %64
  %70 = fcmp uno double %62, 0.000000e+00, !dbg !332
  %71 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %62), !dbg !334
  %72 = select i1 %70, double %71, double %62, !dbg !334
  %73 = fcmp uno double %63, 0.000000e+00, !dbg !335
  %74 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %63), !dbg !337
  %75 = select i1 %73, double %74, double %63, !dbg !337
  %76 = fcmp uno double %41, 0.000000e+00, !dbg !338
  %77 = tail call double @llvm.copysign.f64(double 0.000000e+00, double %41), !dbg !340
  %78 = select i1 %76, double %77, double %41, !dbg !340
  %79 = fcmp uno double %40, 0.000000e+00, !dbg !341
  br i1 %79, label %80, label %82, !dbg !343

80:                                               ; preds = %69
  %81 = tail call noundef double @llvm.copysign.f64(double 0.000000e+00, double %40), !dbg !344
  br label %82, !dbg !346

82:                                               ; preds = %48, %59, %69, %80, %61
  %83 = phi double [ %72, %69 ], [ %72, %80 ], [ %62, %61 ], [ %56, %59 ], [ %56, %48 ]
  %84 = phi double [ %75, %69 ], [ %75, %80 ], [ %63, %61 ], [ %60, %59 ], [ %57, %48 ]
  %85 = phi double [ %78, %69 ], [ %78, %80 ], [ %41, %61 ], [ %50, %59 ], [ %50, %48 ]
  %86 = phi double [ %40, %69 ], [ %81, %80 ], [ %40, %61 ], [ %52, %59 ], [ %52, %48 ]
  %87 = fneg double %84, !dbg !347
  %88 = fmul double %86, %87, !dbg !347
  %89 = tail call double @llvm.fmuladd.f64(double %83, double %85, double %88), !dbg !347
  %90 = fmul double %89, 0x7FF0000000000000, !dbg !348
  %91 = fmul double %84, %85, !dbg !349
  %92 = tail call double @llvm.fmuladd.f64(double %83, double %86, double %91), !dbg !350
  %93 = fmul double %92, 0x7FF0000000000000, !dbg !351
  br label %94, !dbg !352

94:                                               ; preds = %64, %82, %2
  %95 = phi double [ %17, %2 ], [ %90, %82 ], [ %17, %64 ], !dbg !311
  %96 = phi double [ %18, %2 ], [ %93, %82 ], [ %18, %64 ], !dbg !311
  %97 = insertvalue { double, double } poison, double %95, 0, !dbg !353
  %98 = insertvalue { double, double } %97, double %96, 1, !dbg !353
  ret { double, double } %98, !dbg !353
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z8convolveRKNSt3__16vectorIiNS_9allocatorIiEEEES5_(ptr dead_on_unwind noalias writable sret(%"class.std::__1::vector.1") align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %2) local_unnamed_addr #4 personality ptr @__gxx_personality_v0 !dbg !354 {
  %4 = alloca %"class.std::__1::complex", align 16
  %5 = alloca %"class.std::__1::vector", align 8
  %6 = alloca %"class.std::__1::vector", align 8
  %7 = getelementptr inbounds %"class.std::__1::vector.8", ptr %1, i64 0, i32 1
  %8 = load ptr, ptr %7, align 8, !tbaa !355
  %9 = load ptr, ptr %1, align 8, !tbaa !359
  %10 = ptrtoint ptr %8 to i64
  %11 = ptrtoint ptr %9 to i64
  %12 = sub i64 %10, %11
  %13 = ashr exact i64 %12, 2
  %14 = getelementptr inbounds %"class.std::__1::vector.8", ptr %2, i64 0, i32 1
  %15 = load ptr, ptr %14, align 8, !tbaa !355
  %16 = load ptr, ptr %2, align 8, !tbaa !359
  %17 = ptrtoint ptr %15 to i64
  %18 = ptrtoint ptr %16 to i64
  %19 = sub i64 %17, %18
  %20 = ashr exact i64 %19, 2
  %21 = add nsw i64 %20, %13
  br label %22, !dbg !360

22:                                               ; preds = %22, %3
  %23 = phi i64 [ 1, %3 ], [ %25, %22 ], !dbg !361
  %24 = icmp ult i64 %23, %21, !dbg !362
  %25 = shl i64 %23, 1, !dbg !363
  br i1 %24, label %22, label %26, !dbg !360, !llvm.loop !364

26:                                               ; preds = %22
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #16, !dbg !366
  %27 = getelementptr inbounds %"class.std::__1::vector", ptr %5, i64 0, i32 1, !dbg !367
  %28 = getelementptr inbounds %"class.std::__1::vector", ptr %5, i64 0, i32 2, !dbg !370
  %29 = icmp eq ptr %8, %9, !dbg !371
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false), !dbg !367
  br i1 %29, label %88, label %30, !dbg !374

30:                                               ; preds = %26
  %31 = icmp ugt i64 %13, 1152921504606846975, !dbg !375
  br i1 %31, label %32, label %34, !dbg !378

32:                                               ; preds = %30
  invoke void @_ZNKSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %5) #17
          to label %33 unwind label %81, !dbg !379

33:                                               ; preds = %32
  unreachable, !dbg !379

34:                                               ; preds = %30
  %35 = shl nuw i64 %12, 2, !dbg !380
  %36 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %35) #18
          to label %37 unwind label %81, !dbg !387

37:                                               ; preds = %34
  store ptr %36, ptr %5, align 8, !dbg !393, !tbaa !23
  %38 = getelementptr inbounds %"class.std::__1::complex", ptr %36, i64 %13, !dbg !394
  store ptr %38, ptr %28, align 8, !dbg !395, !tbaa !396
  %39 = add i64 %10, -4, !dbg !397
  %40 = sub i64 %39, %11, !dbg !397
  %41 = lshr i64 %40, 2, !dbg !397
  %42 = add nuw nsw i64 %41, 1, !dbg !397
  %43 = icmp ult i64 %40, 12, !dbg !397
  br i1 %43, label %63, label %44, !dbg !397

44:                                               ; preds = %37
  %45 = and i64 %42, 9223372036854775804, !dbg !397
  %46 = shl i64 %45, 2, !dbg !397
  %47 = getelementptr i8, ptr %9, i64 %46, !dbg !397
  %48 = shl i64 %45, 4, !dbg !397
  %49 = getelementptr i8, ptr %36, i64 %48, !dbg !397
  br label %50, !dbg !397

50:                                               ; preds = %50, %44
  %51 = phi i64 [ 0, %44 ], [ %59, %50 ]
  %52 = shl i64 %51, 2, !dbg !397
  %53 = getelementptr i8, ptr %9, i64 %52, !dbg !397
  %54 = shl i64 %51, 4, !dbg !397
  %55 = getelementptr i8, ptr %36, i64 %54, !dbg !397
  %56 = load <4 x i32>, ptr %53, align 4, !dbg !405, !tbaa !411
  %57 = sitofp <4 x i32> %56 to <4 x double>, !dbg !405
  %58 = shufflevector <4 x double> %57, <4 x double> zeroinitializer, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>, !dbg !413
  store <8 x double> %58, ptr %55, align 8, !dbg !413, !tbaa !50
  %59 = add nuw i64 %51, 4
  %60 = icmp eq i64 %59, %45
  br i1 %60, label %61, label %50, !llvm.loop !416

61:                                               ; preds = %50
  %62 = icmp eq i64 %42, %45, !dbg !397
  br i1 %62, label %75, label %63, !dbg !397

63:                                               ; preds = %37, %61
  %64 = phi ptr [ %9, %37 ], [ %47, %61 ]
  %65 = phi ptr [ %36, %37 ], [ %49, %61 ]
  br label %66, !dbg !397

66:                                               ; preds = %63, %66
  %67 = phi ptr [ %72, %66 ], [ %64, %63 ]
  %68 = phi ptr [ %73, %66 ], [ %65, %63 ]
  %69 = load i32, ptr %67, align 4, !dbg !405, !tbaa !411
  %70 = sitofp i32 %69 to double, !dbg !405
  store double %70, ptr %68, align 8, !dbg !418, !tbaa !419
  %71 = getelementptr inbounds %"class.std::__1::complex", ptr %68, i64 0, i32 1, !dbg !413
  store double 0.000000e+00, ptr %71, align 8, !dbg !413, !tbaa !421
  %72 = getelementptr inbounds i32, ptr %67, i64 1, !dbg !422
  %73 = getelementptr inbounds %"class.std::__1::complex", ptr %68, i64 1, !dbg !423
  %74 = icmp eq ptr %72, %8, !dbg !424
  br i1 %74, label %75, label %66, !dbg !397, !llvm.loop !425

75:                                               ; preds = %66, %61
  %76 = phi ptr [ %49, %61 ], [ %73, %66 ], !dbg !423
  %77 = ptrtoint ptr %76 to i64, !dbg !426
  %78 = ptrtoint ptr %36 to i64, !dbg !426
  %79 = sub i64 %77, %78, !dbg !426
  %80 = getelementptr inbounds i8, ptr %36, i64 %79, !dbg !432
  store ptr %80, ptr %27, align 8, !dbg !433, !tbaa !15
  br label %88, !dbg !436

81:                                               ; preds = %34, %32
  %82 = landingpad { ptr, i32 }
          cleanup, !dbg !437
  %83 = load ptr, ptr %5, align 8, !dbg !438, !tbaa !23
  %84 = icmp eq ptr %83, null, !dbg !444
  br i1 %84, label %86, label %85, !dbg !445

85:                                               ; preds = %81
  store ptr %83, ptr %27, align 8, !dbg !446, !tbaa !15
  call void @_ZdlPv(ptr noundef nonnull %83) #19, !dbg !451
  br label %86, !dbg !462

86:                                               ; preds = %81, %85, %319
  %87 = phi { ptr, i32 } [ %315, %319 ], [ %82, %85 ], [ %82, %81 ]
  resume { ptr, i32 } %87, !dbg !361

88:                                               ; preds = %26, %75
  %89 = phi ptr [ null, %26 ], [ %36, %75 ]
  %90 = phi ptr [ null, %26 ], [ %80, %75 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %6) #16, !dbg !366
  %91 = getelementptr inbounds %"class.std::__1::vector", ptr %6, i64 0, i32 1, !dbg !463
  %92 = getelementptr inbounds %"class.std::__1::vector", ptr %6, i64 0, i32 2, !dbg !465
  %93 = icmp eq ptr %15, %16, !dbg !466
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false), !dbg !463
  br i1 %93, label %149, label %94, !dbg !468

94:                                               ; preds = %88
  %95 = icmp ugt i64 %20, 1152921504606846975, !dbg !469
  br i1 %95, label %96, label %98, !dbg !471

96:                                               ; preds = %94
  invoke void @_ZNKSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %6) #17
          to label %97 unwind label %145, !dbg !472

97:                                               ; preds = %96
  unreachable, !dbg !472

98:                                               ; preds = %94
  %99 = shl nuw i64 %19, 2, !dbg !473
  %100 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %99) #18
          to label %101 unwind label %145, !dbg !476

101:                                              ; preds = %98
  store ptr %100, ptr %6, align 8, !dbg !479, !tbaa !23
  %102 = getelementptr inbounds %"class.std::__1::complex", ptr %100, i64 %20, !dbg !480
  store ptr %102, ptr %92, align 8, !dbg !481, !tbaa !396
  %103 = add i64 %17, -4, !dbg !482
  %104 = sub i64 %103, %18, !dbg !482
  %105 = lshr i64 %104, 2, !dbg !482
  %106 = add nuw nsw i64 %105, 1, !dbg !482
  %107 = icmp ult i64 %104, 12, !dbg !482
  br i1 %107, label %127, label %108, !dbg !482

108:                                              ; preds = %101
  %109 = and i64 %106, 9223372036854775804, !dbg !482
  %110 = shl i64 %109, 2, !dbg !482
  %111 = getelementptr i8, ptr %16, i64 %110, !dbg !482
  %112 = shl i64 %109, 4, !dbg !482
  %113 = getelementptr i8, ptr %100, i64 %112, !dbg !482
  br label %114, !dbg !482

114:                                              ; preds = %114, %108
  %115 = phi i64 [ 0, %108 ], [ %123, %114 ]
  %116 = shl i64 %115, 2, !dbg !482
  %117 = getelementptr i8, ptr %16, i64 %116, !dbg !482
  %118 = shl i64 %115, 4, !dbg !482
  %119 = getelementptr i8, ptr %100, i64 %118, !dbg !482
  %120 = load <4 x i32>, ptr %117, align 4, !dbg !486, !tbaa !411
  %121 = sitofp <4 x i32> %120 to <4 x double>, !dbg !486
  %122 = shufflevector <4 x double> %121, <4 x double> zeroinitializer, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>, !dbg !489
  store <8 x double> %122, ptr %119, align 8, !dbg !489, !tbaa !50
  %123 = add nuw i64 %115, 4
  %124 = icmp eq i64 %123, %109
  br i1 %124, label %125, label %114, !llvm.loop !491

125:                                              ; preds = %114
  %126 = icmp eq i64 %106, %109, !dbg !482
  br i1 %126, label %139, label %127, !dbg !482

127:                                              ; preds = %101, %125
  %128 = phi ptr [ %16, %101 ], [ %111, %125 ]
  %129 = phi ptr [ %100, %101 ], [ %113, %125 ]
  br label %130, !dbg !482

130:                                              ; preds = %127, %130
  %131 = phi ptr [ %136, %130 ], [ %128, %127 ]
  %132 = phi ptr [ %137, %130 ], [ %129, %127 ]
  %133 = load i32, ptr %131, align 4, !dbg !486, !tbaa !411
  %134 = sitofp i32 %133 to double, !dbg !486
  store double %134, ptr %132, align 8, !dbg !493, !tbaa !419
  %135 = getelementptr inbounds %"class.std::__1::complex", ptr %132, i64 0, i32 1, !dbg !489
  store double 0.000000e+00, ptr %135, align 8, !dbg !489, !tbaa !421
  %136 = getelementptr inbounds i32, ptr %131, i64 1, !dbg !494
  %137 = getelementptr inbounds %"class.std::__1::complex", ptr %132, i64 1, !dbg !495
  %138 = icmp eq ptr %136, %15, !dbg !496
  br i1 %138, label %139, label %130, !dbg !482, !llvm.loop !497

139:                                              ; preds = %130, %125
  %140 = phi ptr [ %113, %125 ], [ %137, %130 ], !dbg !495
  %141 = ptrtoint ptr %140 to i64, !dbg !498
  %142 = ptrtoint ptr %100 to i64, !dbg !498
  %143 = sub i64 %141, %142, !dbg !498
  %144 = getelementptr inbounds i8, ptr %100, i64 %143, !dbg !501
  store ptr %144, ptr %91, align 8, !dbg !502, !tbaa !15
  br label %149, !dbg !504

145:                                              ; preds = %98, %96
  %146 = landingpad { ptr, i32 }
          cleanup, !dbg !505
  %147 = load ptr, ptr %6, align 8, !dbg !506, !tbaa !23
  %148 = icmp eq ptr %147, null, !dbg !509
  br i1 %148, label %314, label %311, !dbg !510

149:                                              ; preds = %139, %88
  %150 = phi ptr [ %100, %139 ], [ null, %88 ]
  %151 = phi ptr [ %144, %139 ], [ null, %88 ]
  %152 = ptrtoint ptr %90 to i64, !dbg !511
  %153 = ptrtoint ptr %89 to i64, !dbg !511
  %154 = sub i64 %152, %153, !dbg !511
  %155 = ashr exact i64 %154, 4, !dbg !511
  %156 = icmp ult i64 %155, %23, !dbg !515
  br i1 %156, label %157, label %162, !dbg !516

157:                                              ; preds = %149
  %158 = sub i64 %23, %155, !dbg !517
  invoke void @_ZNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %5, i64 noundef %158)
          to label %159 unwind label %200, !dbg !518

159:                                              ; preds = %157
  %160 = load ptr, ptr %91, align 8, !dbg !519, !tbaa !15
  %161 = load ptr, ptr %6, align 8, !dbg !522, !tbaa !23
  br label %166, !dbg !518

162:                                              ; preds = %149
  %163 = icmp ugt i64 %155, %23, !dbg !523
  br i1 %163, label %164, label %166, !dbg !524

164:                                              ; preds = %162
  %165 = getelementptr inbounds %"class.std::__1::complex", ptr %89, i64 %23, !dbg !525
  store ptr %165, ptr %27, align 8, !dbg !526, !tbaa !15
  br label %166, !dbg !530

166:                                              ; preds = %159, %164, %162
  %167 = phi ptr [ %161, %159 ], [ %150, %164 ], [ %150, %162 ], !dbg !522
  %168 = phi ptr [ %160, %159 ], [ %151, %164 ], [ %151, %162 ], !dbg !519
  %169 = ptrtoint ptr %168 to i64, !dbg !531
  %170 = ptrtoint ptr %167 to i64, !dbg !531
  %171 = sub i64 %169, %170, !dbg !531
  %172 = ashr exact i64 %171, 4, !dbg !531
  %173 = icmp ult i64 %172, %23, !dbg !532
  br i1 %173, label %174, label %176, !dbg !533

174:                                              ; preds = %166
  %175 = sub i64 %23, %172, !dbg !534
  invoke void @_ZNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %6, i64 noundef %175)
          to label %180 unwind label %200, !dbg !535

176:                                              ; preds = %166
  %177 = icmp ugt i64 %172, %23, !dbg !536
  br i1 %177, label %178, label %180, !dbg !537

178:                                              ; preds = %176
  %179 = getelementptr inbounds %"class.std::__1::complex", ptr %167, i64 %23, !dbg !538
  store ptr %179, ptr %91, align 8, !dbg !539, !tbaa !15
  br label %180, !dbg !542

180:                                              ; preds = %178, %176, %174
  call void @_Z3fftRNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEEb(ptr noundef nonnull align 8 dereferenceable(24) %5, i1 noundef zeroext false), !dbg !543
  call void @_Z3fftRNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEEb(ptr noundef nonnull align 8 dereferenceable(24) %6, i1 noundef zeroext false), !dbg !544
  %181 = icmp eq i64 %23, 0, !dbg !545
  br i1 %181, label %182, label %202, !dbg !546

182:                                              ; preds = %210, %180
  call void @_Z3fftRNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEEb(ptr noundef nonnull align 8 dereferenceable(24) %5, i1 noundef zeroext true), !dbg !547
  %183 = load ptr, ptr %7, align 8, !dbg !548, !tbaa !355
  %184 = load ptr, ptr %1, align 8, !dbg !551, !tbaa !359
  %185 = ptrtoint ptr %183 to i64, !dbg !552
  %186 = ptrtoint ptr %184 to i64, !dbg !552
  %187 = sub i64 %185, %186, !dbg !552
  %188 = ashr exact i64 %187, 2, !dbg !552
  %189 = load ptr, ptr %14, align 8, !dbg !553, !tbaa !355
  %190 = load ptr, ptr %2, align 8, !dbg !555, !tbaa !359
  %191 = ptrtoint ptr %189 to i64, !dbg !556
  %192 = ptrtoint ptr %190 to i64, !dbg !556
  %193 = sub i64 %191, %192, !dbg !556
  %194 = ashr exact i64 %193, 2, !dbg !556
  %195 = add nsw i64 %188, -1, !dbg !557
  %196 = add nsw i64 %195, %194, !dbg !558
  %197 = getelementptr inbounds %"class.std::__1::vector.1", ptr %0, i64 0, i32 1, !dbg !559
  %198 = getelementptr inbounds %"class.std::__1::vector.1", ptr %0, i64 0, i32 2, !dbg !562
  %199 = icmp eq i64 %196, 0, !dbg !563
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false), !dbg !559
  br i1 %199, label %298, label %218, !dbg !564

200:                                              ; preds = %174, %157
  %201 = landingpad { ptr, i32 }
          cleanup, !dbg !565
  br label %307, !dbg !565

202:                                              ; preds = %180, %210
  %203 = phi i64 [ %214, %210 ], [ 0, %180 ]
  %204 = load ptr, ptr %6, align 8, !dbg !566, !tbaa !23
  %205 = getelementptr inbounds %"class.std::__1::complex", ptr %204, i64 %203, !dbg !568
  %206 = load ptr, ptr %5, align 8, !dbg !569, !tbaa !23
  %207 = getelementptr inbounds %"class.std::__1::complex", ptr %206, i64 %203, !dbg !571
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4) #16, !dbg !572
  %208 = load <2 x double>, ptr %205, align 8, !dbg !574, !tbaa !50
  store <2 x double> %208, ptr %4, align 16, !dbg !576, !tbaa !50
  %209 = invoke { double, double } @_ZNSt3__1mlB8ne180100IdEENS_7complexIT_EERKS3_S5_(ptr noundef nonnull align 8 dereferenceable(16) %207, ptr noundef nonnull align 8 dereferenceable(16) %4)
          to label %210 unwind label %216, !dbg !578

210:                                              ; preds = %202
  %211 = extractvalue { double, double } %209, 0, !dbg !578
  %212 = extractvalue { double, double } %209, 1, !dbg !578
  store double %211, ptr %207, align 8, !dbg !579, !tbaa.struct !49
  %213 = getelementptr inbounds i8, ptr %207, i64 8, !dbg !579
  store double %212, ptr %213, align 8, !dbg !579, !tbaa.struct !108
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4) #16, !dbg !580
  %214 = add nuw i64 %203, 1, !dbg !581
  %215 = icmp eq i64 %214, %23, !dbg !545
  br i1 %215, label %182, label %202, !dbg !546, !llvm.loop !582

216:                                              ; preds = %202
  %217 = landingpad { ptr, i32 }
          cleanup, !dbg !565
  br label %307, !dbg !546

218:                                              ; preds = %182
  %219 = icmp ugt i64 %196, 2305843009213693951, !dbg !584
  br i1 %219, label %220, label %222, !dbg !587

220:                                              ; preds = %218
  invoke void @_ZNKSt3__16vectorIxNS_9allocatorIxEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #17
          to label %221 unwind label %225, !dbg !588

221:                                              ; preds = %220
  unreachable, !dbg !588

222:                                              ; preds = %218
  %223 = shl nuw i64 %196, 3, !dbg !589
  %224 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %223) #18
          to label %230 unwind label %225, !dbg !594

225:                                              ; preds = %222, %220
  %226 = landingpad { ptr, i32 }
          cleanup, !dbg !597
  %227 = load ptr, ptr %0, align 8, !dbg !598, !tbaa !603
  %228 = icmp eq ptr %227, null, !dbg !607
  br i1 %228, label %307, label %229, !dbg !608

229:                                              ; preds = %225
  store ptr %227, ptr %197, align 8, !dbg !609, !tbaa !614
  call void @_ZdlPv(ptr noundef nonnull %227) #19, !dbg !615
  br label %307, !dbg !623

230:                                              ; preds = %222
  store ptr %224, ptr %0, align 8, !dbg !624, !tbaa !603
  %231 = getelementptr inbounds i64, ptr %224, i64 %196, !dbg !625
  store ptr %231, ptr %198, align 8, !dbg !626, !tbaa !396
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %224, i8 0, i64 %223, i1 false), !dbg !627, !tbaa !634
  %232 = getelementptr i8, ptr %224, i64 %223, !dbg !636
  store ptr %232, ptr %197, align 8, !dbg !637, !tbaa !614
  %233 = ashr exact i64 %223, 3
  %234 = load ptr, ptr %5, align 8, !tbaa !23
  %235 = call i64 @llvm.umax.i64(i64 %233, i64 1), !dbg !640
  %236 = and i64 %235, 7, !dbg !640
  %237 = icmp ult i64 %233, 8, !dbg !640
  br i1 %237, label %285, label %238, !dbg !640

238:                                              ; preds = %230
  %239 = and i64 %235, -8, !dbg !640
  br label %240, !dbg !640

240:                                              ; preds = %240, %238
  %241 = phi i64 [ 0, %238 ], [ %282, %240 ]
  %242 = phi i64 [ 0, %238 ], [ %283, %240 ]
  %243 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %241, !dbg !641
  %244 = load double, ptr %243, align 8, !dbg !643, !tbaa !419
  %245 = call i64 @llvm.llround.i64.f64(double %244), !dbg !645
  %246 = getelementptr inbounds i64, ptr %224, i64 %241, !dbg !646
  store i64 %245, ptr %246, align 8, !dbg !649, !tbaa !634
  %247 = or disjoint i64 %241, 1, !dbg !650
  %248 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %247, !dbg !641
  %249 = load double, ptr %248, align 8, !dbg !643, !tbaa !419
  %250 = call i64 @llvm.llround.i64.f64(double %249), !dbg !645
  %251 = getelementptr inbounds i64, ptr %224, i64 %247, !dbg !646
  store i64 %250, ptr %251, align 8, !dbg !649, !tbaa !634
  %252 = or disjoint i64 %241, 2, !dbg !650
  %253 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %252, !dbg !641
  %254 = load double, ptr %253, align 8, !dbg !643, !tbaa !419
  %255 = call i64 @llvm.llround.i64.f64(double %254), !dbg !645
  %256 = getelementptr inbounds i64, ptr %224, i64 %252, !dbg !646
  store i64 %255, ptr %256, align 8, !dbg !649, !tbaa !634
  %257 = or disjoint i64 %241, 3, !dbg !650
  %258 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %257, !dbg !641
  %259 = load double, ptr %258, align 8, !dbg !643, !tbaa !419
  %260 = call i64 @llvm.llround.i64.f64(double %259), !dbg !645
  %261 = getelementptr inbounds i64, ptr %224, i64 %257, !dbg !646
  store i64 %260, ptr %261, align 8, !dbg !649, !tbaa !634
  %262 = or disjoint i64 %241, 4, !dbg !650
  %263 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %262, !dbg !641
  %264 = load double, ptr %263, align 8, !dbg !643, !tbaa !419
  %265 = call i64 @llvm.llround.i64.f64(double %264), !dbg !645
  %266 = getelementptr inbounds i64, ptr %224, i64 %262, !dbg !646
  store i64 %265, ptr %266, align 8, !dbg !649, !tbaa !634
  %267 = or disjoint i64 %241, 5, !dbg !650
  %268 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %267, !dbg !641
  %269 = load double, ptr %268, align 8, !dbg !643, !tbaa !419
  %270 = call i64 @llvm.llround.i64.f64(double %269), !dbg !645
  %271 = getelementptr inbounds i64, ptr %224, i64 %267, !dbg !646
  store i64 %270, ptr %271, align 8, !dbg !649, !tbaa !634
  %272 = or disjoint i64 %241, 6, !dbg !650
  %273 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %272, !dbg !641
  %274 = load double, ptr %273, align 8, !dbg !643, !tbaa !419
  %275 = call i64 @llvm.llround.i64.f64(double %274), !dbg !645
  %276 = getelementptr inbounds i64, ptr %224, i64 %272, !dbg !646
  store i64 %275, ptr %276, align 8, !dbg !649, !tbaa !634
  %277 = or disjoint i64 %241, 7, !dbg !650
  %278 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %277, !dbg !641
  %279 = load double, ptr %278, align 8, !dbg !643, !tbaa !419
  %280 = call i64 @llvm.llround.i64.f64(double %279), !dbg !645
  %281 = getelementptr inbounds i64, ptr %224, i64 %277, !dbg !646
  store i64 %280, ptr %281, align 8, !dbg !649, !tbaa !634
  %282 = add nuw i64 %241, 8, !dbg !650
  %283 = add i64 %242, 8, !dbg !640
  %284 = icmp eq i64 %283, %239, !dbg !640
  br i1 %284, label %285, label %240, !dbg !640, !llvm.loop !651

285:                                              ; preds = %240, %230
  %286 = phi i64 [ 0, %230 ], [ %282, %240 ]
  %287 = icmp eq i64 %236, 0, !dbg !640
  br i1 %287, label %298, label %288, !dbg !640

288:                                              ; preds = %285, %288
  %289 = phi i64 [ %295, %288 ], [ %286, %285 ]
  %290 = phi i64 [ %296, %288 ], [ 0, %285 ]
  %291 = getelementptr inbounds %"class.std::__1::complex", ptr %234, i64 %289, !dbg !641
  %292 = load double, ptr %291, align 8, !dbg !643, !tbaa !419
  %293 = call i64 @llvm.llround.i64.f64(double %292), !dbg !645
  %294 = getelementptr inbounds i64, ptr %224, i64 %289, !dbg !646
  store i64 %293, ptr %294, align 8, !dbg !649, !tbaa !634
  %295 = add nuw i64 %289, 1, !dbg !650
  %296 = add i64 %290, 1, !dbg !640
  %297 = icmp eq i64 %296, %236, !dbg !640
  br i1 %297, label %298, label %288, !dbg !640, !llvm.loop !653

298:                                              ; preds = %285, %288, %182
  %299 = load ptr, ptr %6, align 8, !dbg !655, !tbaa !23
  %300 = icmp eq ptr %299, null, !dbg !659
  br i1 %300, label %302, label %301, !dbg !660

301:                                              ; preds = %298
  store ptr %299, ptr %91, align 8, !dbg !661, !tbaa !15
  call void @_ZdlPv(ptr noundef nonnull %299) #19, !dbg !664
  br label %302, !dbg !670

302:                                              ; preds = %298, %301
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %6) #16, !dbg !565
  %303 = load ptr, ptr %5, align 8, !dbg !671, !tbaa !23
  %304 = icmp eq ptr %303, null, !dbg !674
  br i1 %304, label %306, label %305, !dbg !675

305:                                              ; preds = %302
  store ptr %303, ptr %27, align 8, !dbg !676, !tbaa !15
  call void @_ZdlPv(ptr noundef nonnull %303) #19, !dbg !679
  br label %306, !dbg !685

306:                                              ; preds = %302, %305
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #16, !dbg !565
  ret void, !dbg !565

307:                                              ; preds = %225, %229, %200, %216
  %308 = phi { ptr, i32 } [ %217, %216 ], [ %201, %200 ], [ %226, %229 ], [ %226, %225 ]
  %309 = load ptr, ptr %6, align 8, !dbg !686, !tbaa !23
  %310 = icmp eq ptr %309, null, !dbg !689
  br i1 %310, label %314, label %311, !dbg !690

311:                                              ; preds = %307, %145
  %312 = phi ptr [ %147, %145 ], [ %309, %307 ]
  %313 = phi { ptr, i32 } [ %146, %145 ], [ %308, %307 ]
  store ptr %312, ptr %91, align 8, !dbg !361, !tbaa !15
  call void @_ZdlPv(ptr noundef nonnull %312) #19, !dbg !361
  br label %314, !dbg !565

314:                                              ; preds = %311, %307, %145
  %315 = phi { ptr, i32 } [ %146, %145 ], [ %308, %307 ], [ %313, %311 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %6) #16, !dbg !565
  %316 = load ptr, ptr %5, align 8, !dbg !691, !tbaa !23
  %317 = icmp eq ptr %316, null, !dbg !694
  br i1 %317, label %319, label %318, !dbg !695

318:                                              ; preds = %314
  store ptr %316, ptr %27, align 8, !dbg !696, !tbaa !15
  call void @_ZdlPv(ptr noundef nonnull %316) #19, !dbg !699
  br label %319, !dbg !705

319:                                              ; preds = %314, %318
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #16, !dbg !565
  br label %86
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.llround.i64.f64(double) #2

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z19power_spectrum_peakRKNSt3__16vectorIdNS_9allocatorIdEEEERm(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, ptr nocapture noundef nonnull writeonly align 8 dereferenceable(8) %1) local_unnamed_addr #4 personality ptr @__gxx_personality_v0 !dbg !706 {
  %3 = alloca %"class.std::__1::vector", align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #16, !dbg !707
  %4 = load ptr, ptr %0, align 8, !dbg !708, !tbaa !711
  %5 = getelementptr inbounds %"class.std::__1::vector.17", ptr %0, i64 0, i32 1, !dbg !715
  %6 = load ptr, ptr %5, align 8, !dbg !715, !tbaa !718
  %7 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 1, !dbg !719
  %8 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 2, !dbg !722
  %9 = ptrtoint ptr %6 to i64, !dbg !723
  %10 = ptrtoint ptr %4 to i64, !dbg !723
  %11 = sub i64 %9, %10, !dbg !723
  %12 = ashr exact i64 %11, 3, !dbg !723
  %13 = icmp eq ptr %6, %4, !dbg !731
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, i8 0, i64 24, i1 false), !dbg !719
  br i1 %13, label %83, label %14, !dbg !734

14:                                               ; preds = %2
  %15 = icmp ugt i64 %12, 1152921504606846975, !dbg !735
  br i1 %15, label %16, label %18, !dbg !737

16:                                               ; preds = %14
  invoke void @_ZNKSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #17
          to label %17 unwind label %77, !dbg !738

17:                                               ; preds = %16
  unreachable, !dbg !738

18:                                               ; preds = %14
  %19 = shl nuw i64 %11, 1, !dbg !739
  %20 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %19) #18
          to label %21 unwind label %77, !dbg !742

21:                                               ; preds = %18
  store ptr %20, ptr %3, align 8, !dbg !745, !tbaa !23
  %22 = getelementptr inbounds %"class.std::__1::complex", ptr %20, i64 %12, !dbg !746
  store ptr %22, ptr %8, align 8, !dbg !747, !tbaa !396
  %23 = add i64 %9, -8, !dbg !748
  %24 = sub i64 %23, %10, !dbg !748
  %25 = lshr i64 %24, 3, !dbg !748
  %26 = add nuw nsw i64 %25, 1, !dbg !748
  %27 = icmp ult i64 %24, 152, !dbg !748
  br i1 %27, label %59, label %28, !dbg !748

28:                                               ; preds = %21
  %29 = add i64 %9, -8, !dbg !748
  %30 = sub i64 %29, %10, !dbg !748
  %31 = shl i64 %30, 1, !dbg !748
  %32 = and i64 %31, -16, !dbg !748
  %33 = getelementptr i8, ptr %20, i64 %32, !dbg !748
  %34 = getelementptr i8, ptr %33, i64 16, !dbg !748
  %35 = and i64 %30, -8, !dbg !748
  %36 = getelementptr i8, ptr %4, i64 %35, !dbg !748
  %37 = getelementptr i8, ptr %36, i64 8, !dbg !748
  %38 = icmp ult ptr %20, %37, !dbg !748
  %39 = icmp ult ptr %4, %34, !dbg !748
  %40 = and i1 %38, %39, !dbg !748
  br i1 %40, label %59, label %41, !dbg !748

41:                                               ; preds = %28
  %42 = and i64 %26, 4611686018427387900, !dbg !748
  %43 = shl i64 %42, 3, !dbg !748
  %44 = getelementptr i8, ptr %4, i64 %43, !dbg !748
  %45 = shl i64 %42, 4, !dbg !748
  %46 = getelementptr i8, ptr %20, i64 %45, !dbg !748
  br label %47, !dbg !748

47:                                               ; preds = %47, %41
  %48 = phi i64 [ 0, %41 ], [ %55, %47 ]
  %49 = shl i64 %48, 3, !dbg !748
  %50 = getelementptr i8, ptr %4, i64 %49, !dbg !748
  %51 = shl i64 %48, 4, !dbg !748
  %52 = getelementptr i8, ptr %20, i64 %51, !dbg !748
  %53 = load <4 x double>, ptr %50, align 8, !dbg !755, !tbaa !50, !alias.scope !760
  %54 = shufflevector <4 x double> %53, <4 x double> zeroinitializer, <8 x i32> <i32 0, i32 4, i32 1, i32 5, i32 2, i32 6, i32 3, i32 7>, !dbg !763
  store <8 x double> %54, ptr %52, align 8, !dbg !763, !tbaa !50
  %55 = add nuw i64 %48, 4
  %56 = icmp eq i64 %55, %42
  br i1 %56, label %57, label %47, !llvm.loop !765

57:                                               ; preds = %47
  %58 = icmp eq i64 %26, %42, !dbg !748
  br i1 %58, label %70, label %59, !dbg !748

59:                                               ; preds = %28, %21, %57
  %60 = phi ptr [ %4, %28 ], [ %4, %21 ], [ %44, %57 ]
  %61 = phi ptr [ %20, %28 ], [ %20, %21 ], [ %46, %57 ]
  br label %62, !dbg !748

62:                                               ; preds = %59, %62
  %63 = phi ptr [ %67, %62 ], [ %60, %59 ]
  %64 = phi ptr [ %68, %62 ], [ %61, %59 ]
  %65 = load double, ptr %63, align 8, !dbg !755, !tbaa !50
  store double %65, ptr %64, align 8, !dbg !767, !tbaa !419
  %66 = getelementptr inbounds %"class.std::__1::complex", ptr %64, i64 0, i32 1, !dbg !763
  store double 0.000000e+00, ptr %66, align 8, !dbg !763, !tbaa !421
  %67 = getelementptr inbounds double, ptr %63, i64 1, !dbg !768
  %68 = getelementptr inbounds %"class.std::__1::complex", ptr %64, i64 1, !dbg !769
  %69 = icmp eq ptr %67, %6, !dbg !770
  br i1 %69, label %70, label %62, !dbg !748, !llvm.loop !771

70:                                               ; preds = %62, %57
  %71 = phi ptr [ %46, %57 ], [ %68, %62 ], !dbg !769
  %72 = ptrtoint ptr %71 to i64, !dbg !772
  %73 = ptrtoint ptr %20 to i64, !dbg !772
  %74 = sub i64 %72, %73, !dbg !772
  %75 = getelementptr inbounds i8, ptr %20, i64 %74, !dbg !775
  store ptr %75, ptr %7, align 8, !dbg !776, !tbaa !15
  %76 = ptrtoint ptr %71 to i64
  br label %83, !dbg !778

77:                                               ; preds = %18, %16
  %78 = landingpad { ptr, i32 }
          cleanup, !dbg !779
  %79 = load ptr, ptr %3, align 8, !dbg !780, !tbaa !23
  %80 = icmp eq ptr %79, null, !dbg !783
  br i1 %80, label %82, label %81, !dbg !784

81:                                               ; preds = %77
  store ptr %79, ptr %7, align 8, !dbg !785, !tbaa !15
  call void @_ZdlPv(ptr noundef nonnull %79) #19, !dbg !788
  br label %82, !dbg !794

82:                                               ; preds = %81, %77
  resume { ptr, i32 } %78, !dbg !779

83:                                               ; preds = %2, %70
  %84 = phi ptr [ %20, %70 ], [ null, %2 ]
  %85 = phi i64 [ %76, %70 ], [ 0, %2 ]
  call void @_Z3fftRNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEEb(ptr noundef nonnull align 8 dereferenceable(24) %3, i1 noundef zeroext false), !dbg !795
  store i64 0, ptr %1, align 8, !dbg !796, !tbaa !797
  %86 = ptrtoint ptr %84 to i64
  %87 = sub i64 %85, %86
  %88 = ashr exact i64 %87, 4
  %89 = icmp ugt i64 %88, 3, !dbg !799
  br i1 %89, label %90, label %97, !dbg !800

90:                                               ; preds = %83
  %91 = lshr i64 %88, 1
  %92 = add nsw i64 %91, -1, !dbg !800
  %93 = and i64 %92, 1, !dbg !800
  %94 = icmp eq i64 %91, 2, !dbg !800
  br i1 %94, label %99, label %95, !dbg !800

95:                                               ; preds = %90
  %96 = and i64 %92, -2, !dbg !800
  br label %125, !dbg !800

97:                                               ; preds = %83
  %98 = icmp eq ptr %84, null, !dbg !801
  br i1 %98, label %123, label %121, !dbg !804

99:                                               ; preds = %164, %90
  %100 = phi double [ undef, %90 ], [ %165, %164 ]
  %101 = phi double [ 0.000000e+00, %90 ], [ %165, %164 ]
  %102 = phi i64 [ 1, %90 ], [ %166, %164 ]
  %103 = icmp eq i64 %93, 0, !dbg !805
  br i1 %103, label %121, label %104, !dbg !805

104:                                              ; preds = %99
  %105 = getelementptr inbounds %"class.std::__1::complex", ptr %84, i64 %102, !dbg !808
  %106 = load double, ptr %105, align 8, !dbg !810, !tbaa !419
  %107 = tail call double @llvm.fabs.f64(double %106), !dbg !812
  %108 = fcmp oeq double %107, 0x7FF0000000000000, !dbg !812
  br i1 %108, label %117, label %109, !dbg !805

109:                                              ; preds = %104
  %110 = getelementptr inbounds %"class.std::__1::complex", ptr %84, i64 %102, i32 1, !dbg !814
  %111 = load double, ptr %110, align 8, !dbg !814, !tbaa !421
  %112 = tail call double @llvm.fabs.f64(double %111), !dbg !817
  %113 = fcmp oeq double %112, 0x7FF0000000000000, !dbg !817
  br i1 %113, label %117, label %114, !dbg !819

114:                                              ; preds = %109
  %115 = fmul double %111, %111, !dbg !820
  %116 = tail call double @llvm.fmuladd.f64(double %106, double %106, double %115), !dbg !821
  br label %117, !dbg !822

117:                                              ; preds = %114, %109, %104
  %118 = phi double [ %116, %114 ], [ 0x7FF0000000000000, %104 ], [ 0x7FF0000000000000, %109 ], !dbg !823
  %119 = fcmp ogt double %118, %101, !dbg !824
  br i1 %119, label %120, label %121, !dbg !825

120:                                              ; preds = %117
  store i64 %102, ptr %1, align 8, !dbg !826, !tbaa !797
  br label %121, !dbg !827

121:                                              ; preds = %99, %120, %117, %97
  %122 = phi double [ 0.000000e+00, %97 ], [ %100, %99 ], [ %118, %120 ], [ %101, %117 ]
  tail call void @_ZdlPv(ptr noundef nonnull %84) #19, !dbg !828
  br label %123, !dbg !834

123:                                              ; preds = %97, %121
  %124 = phi double [ 0.000000e+00, %97 ], [ %122, %121 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #16, !dbg !835
  ret double %124, !dbg !835

125:                                              ; preds = %164, %95
  %126 = phi double [ 0.000000e+00, %95 ], [ %165, %164 ]
  %127 = phi i64 [ 1, %95 ], [ %166, %164 ]
  %128 = phi i64 [ 0, %95 ], [ %167, %164 ]
  %129 = getelementptr inbounds %"class.std::__1::complex", ptr %84, i64 %127, !dbg !808
  %130 = load double, ptr %129, align 8, !dbg !810, !tbaa !419
  %131 = tail call double @llvm.fabs.f64(double %130), !dbg !812
  %132 = fcmp oeq double %131, 0x7FF0000000000000, !dbg !812
  br i1 %132, label %141, label %133, !dbg !805

133:                                              ; preds = %125
  %134 = getelementptr inbounds %"class.std::__1::complex", ptr %84, i64 %127, i32 1, !dbg !814
  %135 = load double, ptr %134, align 8, !dbg !814, !tbaa !421
  %136 = tail call double @llvm.fabs.f64(double %135), !dbg !817
  %137 = fcmp oeq double %136, 0x7FF0000000000000, !dbg !817
  br i1 %137, label %141, label %138, !dbg !819

138:                                              ; preds = %133
  %139 = fmul double %135, %135, !dbg !820
  %140 = tail call double @llvm.fmuladd.f64(double %130, double %130, double %139), !dbg !821
  br label %141, !dbg !822

141:                                              ; preds = %125, %133, %138
  %142 = phi double [ %140, %138 ], [ 0x7FF0000000000000, %125 ], [ 0x7FF0000000000000, %133 ], !dbg !823
  %143 = fcmp ogt double %142, %126, !dbg !824
  br i1 %143, label %144, label %145, !dbg !825

144:                                              ; preds = %141
  store i64 %127, ptr %1, align 8, !dbg !826, !tbaa !797
  br label %145, !dbg !827

145:                                              ; preds = %144, %141
  %146 = phi double [ %142, %144 ], [ %126, %141 ], !dbg !836
  %147 = add nuw nsw i64 %127, 1, !dbg !837
  %148 = getelementptr inbounds %"class.std::__1::complex", ptr %84, i64 %147, !dbg !808
  %149 = load double, ptr %148, align 8, !dbg !810, !tbaa !419
  %150 = tail call double @llvm.fabs.f64(double %149), !dbg !812
  %151 = fcmp oeq double %150, 0x7FF0000000000000, !dbg !812
  br i1 %151, label %160, label %152, !dbg !805

152:                                              ; preds = %145
  %153 = getelementptr inbounds %"class.std::__1::complex", ptr %84, i64 %147, i32 1, !dbg !814
  %154 = load double, ptr %153, align 8, !dbg !814, !tbaa !421
  %155 = tail call double @llvm.fabs.f64(double %154), !dbg !817
  %156 = fcmp oeq double %155, 0x7FF0000000000000, !dbg !817
  br i1 %156, label %160, label %157, !dbg !819

157:                                              ; preds = %152
  %158 = fmul double %154, %154, !dbg !820
  %159 = tail call double @llvm.fmuladd.f64(double %149, double %149, double %158), !dbg !821
  br label %160, !dbg !822

160:                                              ; preds = %157, %152, %145
  %161 = phi double [ %159, %157 ], [ 0x7FF0000000000000, %145 ], [ 0x7FF0000000000000, %152 ], !dbg !823
  %162 = fcmp ogt double %161, %146, !dbg !824
  br i1 %162, label %163, label %164, !dbg !825

163:                                              ; preds = %160
  store i64 %147, ptr %1, align 8, !dbg !826, !tbaa !797
  br label %164, !dbg !827

164:                                              ; preds = %163, %160
  %165 = phi double [ %161, %163 ], [ %146, %160 ], !dbg !836
  %166 = add nuw nsw i64 %127, 2, !dbg !837
  %167 = add i64 %128, 2, !dbg !800
  %168 = icmp eq i64 %167, %96, !dbg !800
  br i1 %168, label %99, label %125, !dbg !800, !llvm.loop !838
}

; Function Attrs: mustprogress norecurse uwtable
define dso_local noundef i32 @main() local_unnamed_addr #5 personality ptr @__gxx_personality_v0 !dbg !840 {
  %1 = alloca %"class.std::__1::vector.8", align 8
  %2 = alloca %"class.std::__1::vector.8", align 8
  %3 = alloca %"class.std::__1::vector.1", align 8
  %4 = alloca %"class.std::__1::vector.17", align 8
  %5 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %1) #16, !dbg !841
  %6 = getelementptr inbounds %"class.std::__1::vector.8", ptr %1, i64 0, i32 1, !dbg !842
  %7 = tail call noalias noundef nonnull dereferenceable(20) ptr @_Znwm(i64 noundef 20) #18, !dbg !845
  %8 = getelementptr inbounds %"class.std::__1::vector.8", ptr %1, i64 0, i32 2, !dbg !854
  store ptr %7, ptr %1, align 8, !dbg !855, !tbaa !359
  %9 = getelementptr inbounds i32, ptr %7, i64 5, !dbg !856
  store ptr %9, ptr %8, align 8, !dbg !857, !tbaa !396
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %7, ptr noundef nonnull align 4 dereferenceable(20) @constinit, i64 20, i1 false), !dbg !858
  store ptr %9, ptr %6, align 8, !dbg !882, !tbaa !355
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #16, !dbg !841
  %10 = invoke noalias noundef nonnull dereferenceable(12) ptr @_Znwm(i64 noundef 12) #18
          to label %13 unwind label %11, !dbg !885

11:                                               ; preds = %0
  %12 = landingpad { ptr, i32 }
          cleanup, !dbg !892
  br label %74

13:                                               ; preds = %0
  %14 = getelementptr inbounds %"class.std::__1::vector.8", ptr %2, i64 0, i32 1, !dbg !893
  %15 = getelementptr inbounds %"class.std::__1::vector.8", ptr %2, i64 0, i32 2, !dbg !894
  store ptr %10, ptr %2, align 8, !dbg !895, !tbaa !359
  %16 = getelementptr inbounds i32, ptr %10, i64 3, !dbg !896
  store ptr %16, ptr %15, align 8, !dbg !897, !tbaa !396
  store i32 6, ptr %10, align 4, !dbg !898
  %17 = getelementptr inbounds i8, ptr %10, i64 4, !dbg !898
  store i32 7, ptr %17, align 4, !dbg !898
  %18 = getelementptr inbounds i8, ptr %10, i64 8, !dbg !898
  store i32 8, ptr %18, align 4, !dbg !898
  store ptr %16, ptr %14, align 8, !dbg !909, !tbaa !355
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #16, !dbg !911
  invoke void @_Z8convolveRKNSt3__16vectorIiNS_9allocatorIiEEEES5_(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::vector.1") align 8 %3, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) %2)
          to label %19 unwind label %48, !dbg !912

19:                                               ; preds = %13
  %20 = load ptr, ptr %3, align 8, !dbg !913, !tbaa !603
  %21 = getelementptr inbounds %"class.std::__1::vector.1", ptr %3, i64 0, i32 1, !dbg !916
  %22 = load ptr, ptr %21, align 8, !dbg !916, !tbaa !614
  %23 = icmp eq ptr %20, %22, !dbg !919
  br i1 %23, label %24, label %50, !dbg !924

24:                                               ; preds = %50, %19
  %25 = call i32 @putchar(i32 10), !dbg !925
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #16, !dbg !926
  %26 = invoke noalias noundef nonnull dereferenceable(8192) ptr @_Znwm(i64 noundef 8192) #18
          to label %29 unwind label %27, !dbg !927

27:                                               ; preds = %24
  %28 = landingpad { ptr, i32 }
          cleanup, !dbg !938
  br label %67

29:                                               ; preds = %24
  %30 = getelementptr inbounds %"class.std::__1::vector.17", ptr %4, i64 0, i32 1, !dbg !939
  %31 = getelementptr inbounds %"class.std::__1::vector.17", ptr %4, i64 0, i32 2, !dbg !940
  store ptr %26, ptr %4, align 8, !dbg !941, !tbaa !711
  %32 = getelementptr inbounds double, ptr %26, i64 1024, !dbg !942
  store ptr %32, ptr %31, align 8, !dbg !943, !tbaa !396
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(8192) %26, i8 0, i64 8192, i1 false), !dbg !944, !tbaa !50
  store ptr %32, ptr %30, align 8, !dbg !951, !tbaa !718
  br label %33, !dbg !954

33:                                               ; preds = %33, %29
  %34 = phi i64 [ 0, %29 ], [ %45, %33 ], !dbg !955
  %35 = phi <4 x i64> [ <i64 0, i64 1, i64 2, i64 3>, %29 ], [ %46, %33 ]
  %36 = uitofp <4 x i64> %35 to <4 x double>, !dbg !956
  %37 = fmul <4 x double> %36, <double 0x406D0F4A996ED41C, double 0x406D0F4A996ED41C, double 0x406D0F4A996ED41C, double 0x406D0F4A996ED41C>, !dbg !957
  %38 = fmul <4 x double> %37, <double 0x3F50000000000000, double 0x3F50000000000000, double 0x3F50000000000000, double 0x3F50000000000000>, !dbg !958
  %39 = call <4 x double> @llvm.sin.v4f64(<4 x double> %38), !dbg !959
  %40 = fmul <4 x double> %36, <double 0x4083D4D0507DCB8F, double 0x4083D4D0507DCB8F, double 0x4083D4D0507DCB8F, double 0x4083D4D0507DCB8F>, !dbg !960
  %41 = fmul <4 x double> %40, <double 0x3F50000000000000, double 0x3F50000000000000, double 0x3F50000000000000, double 0x3F50000000000000>, !dbg !961
  %42 = call <4 x double> @llvm.cos.v4f64(<4 x double> %41), !dbg !962
  %43 = call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %42, <4 x double> <double 3.000000e-01, double 3.000000e-01, double 3.000000e-01, double 3.000000e-01>, <4 x double> %39), !dbg !963
  %44 = getelementptr inbounds double, ptr %26, i64 %34, !dbg !964
  store <4 x double> %43, ptr %44, align 8, !dbg !967, !tbaa !50
  %45 = add nuw i64 %34, 4, !dbg !955
  %46 = add <4 x i64> %35, <i64 4, i64 4, i64 4, i64 4>
  %47 = icmp eq i64 %45, 1024, !dbg !955
  br i1 %47, label %56, label %33, !dbg !955, !llvm.loop !968

48:                                               ; preds = %13
  %49 = landingpad { ptr, i32 }
          cleanup, !dbg !970
  br label %72, !dbg !970

50:                                               ; preds = %19, %50
  %51 = phi ptr [ %54, %50 ], [ %20, %19 ]
  %52 = load i64, ptr %51, align 8, !dbg !924, !tbaa !634
  %53 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i64 noundef %52), !dbg !971
  %54 = getelementptr inbounds i64, ptr %51, i64 1, !dbg !972
  %55 = icmp eq ptr %54, %22, !dbg !919
  br i1 %55, label %24, label %50, !dbg !924, !llvm.loop !975

56:                                               ; preds = %33
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %5) #16, !dbg !978
  %57 = invoke noundef double @_Z19power_spectrum_peakRKNSt3__16vectorIdNS_9allocatorIdEEEERm(ptr noundef nonnull align 8 dereferenceable(24) %4, ptr noundef nonnull align 8 dereferenceable(8) %5)
          to label %58 unwind label %65, !dbg !979

58:                                               ; preds = %56
  %59 = load i64, ptr %5, align 8, !dbg !980, !tbaa !797
  %60 = call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i64 noundef %59, double noundef %57), !dbg !981
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #16, !dbg !970
  call void @_ZdlPv(ptr noundef nonnull %26) #19, !dbg !982
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #16, !dbg !970
  %61 = load ptr, ptr %3, align 8, !dbg !994, !tbaa !603
  %62 = icmp eq ptr %61, null, !dbg !998
  br i1 %62, label %64, label %63, !dbg !999

63:                                               ; preds = %58
  store ptr %61, ptr %21, align 8, !dbg !1000, !tbaa !614
  call void @_ZdlPv(ptr noundef nonnull %61) #19, !dbg !1003
  br label %64, !dbg !1009

64:                                               ; preds = %58, %63
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #16, !dbg !970
  call void @_ZdlPv(ptr noundef nonnull %10) #19, !dbg !1010
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #16, !dbg !970
  call void @_ZdlPv(ptr noundef nonnull %7) #19, !dbg !1022
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #16, !dbg !970
  ret i32 0, !dbg !970

65:                                               ; preds = %56
  %66 = landingpad { ptr, i32 }
          cleanup, !dbg !970
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #16, !dbg !970
  call void @_ZdlPv(ptr noundef nonnull %26) #19, !dbg !1030
  br label %67, !dbg !970

67:                                               ; preds = %27, %65
  %68 = phi { ptr, i32 } [ %66, %65 ], [ %28, %27 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #16, !dbg !970
  %69 = load ptr, ptr %3, align 8, !dbg !1038, !tbaa !603
  %70 = icmp eq ptr %69, null, !dbg !1041
  br i1 %70, label %72, label %71, !dbg !1042

71:                                               ; preds = %67
  store ptr %69, ptr %21, align 8, !dbg !1043, !tbaa !614
  call void @_ZdlPv(ptr noundef nonnull %69) #19, !dbg !1046
  br label %72, !dbg !1052

72:                                               ; preds = %71, %67, %48
  %73 = phi { ptr, i32 } [ %49, %48 ], [ %68, %67 ], [ %68, %71 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #16, !dbg !970
  call void @_ZdlPv(ptr noundef nonnull %10) #19, !dbg !1053
  br label %74, !dbg !970

74:                                               ; preds = %11, %72
  %75 = phi { ptr, i32 } [ %73, %72 ], [ %12, %11 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #16, !dbg !970
  call void @_ZdlPv(ptr noundef nonnull %7) #19, !dbg !1061
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #16, !dbg !970
  resume { ptr, i32 } %75, !dbg !1069
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #2

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #7 comdat align 2 !dbg !1070 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.3) #17, !dbg !1071
  unreachable, !dbg !1071
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #8 comdat personality ptr @__gxx_personality_v0 !dbg !1072 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #16, !dbg !1074
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !1075

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #17, !dbg !1074
  unreachable, !dbg !1074

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !1076
  tail call void @__cxa_free_exception(ptr %2) #16, !dbg !1074
  resume { ptr, i32 } %5, !dbg !1074
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #4 comdat align 2 !dbg !1077 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !1078
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !1079, !tbaa !1080
  ret void, !dbg !1082
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #9

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #10

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #8 comdat !dbg !1083 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #16, !dbg !1084
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #16, !dbg !1085
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #17, !dbg !1084
  unreachable, !dbg !1084
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #9

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #9

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #11

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #12

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE8__appendEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) local_unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !1086 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !1087
  %4 = load ptr, ptr %3, align 8, !dbg !1090, !tbaa !396
  %5 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !1091
  %6 = load ptr, ptr %5, align 8, !dbg !1091, !tbaa !15
  %7 = ptrtoint ptr %4 to i64, !dbg !1092
  %8 = ptrtoint ptr %6 to i64, !dbg !1092
  %9 = sub i64 %7, %8, !dbg !1092
  %10 = ashr exact i64 %9, 4, !dbg !1092
  %11 = icmp ult i64 %10, %1, !dbg !1093
  br i1 %11, label %19, label %12, !dbg !1094

12:                                               ; preds = %2
  %13 = icmp eq i64 %1, 0, !dbg !1095
  br i1 %13, label %17, label %14, !dbg !1098

14:                                               ; preds = %12
  %15 = shl i64 %1, 4, !dbg !1098
  tail call void @llvm.memset.p0.i64(ptr align 8 %6, i8 0, i64 %15, i1 false), !dbg !1099
  %16 = getelementptr i8, ptr %6, i64 %15, !dbg !1098
  br label %17, !dbg !1105

17:                                               ; preds = %12, %14
  %18 = phi ptr [ %6, %12 ], [ %16, %14 ], !dbg !1107
  store ptr %18, ptr %5, align 8, !dbg !1105, !tbaa !15
  br label %60, !dbg !1108

19:                                               ; preds = %2
  %20 = load ptr, ptr %0, align 8, !dbg !1109, !tbaa !396
  %21 = ptrtoint ptr %20 to i64, !dbg !1111
  %22 = sub i64 %8, %21, !dbg !1111
  %23 = ashr exact i64 %22, 4, !dbg !1111
  %24 = add i64 %23, %1, !dbg !1112
  %25 = icmp ugt i64 %24, 1152921504606846975, !dbg !1113
  br i1 %25, label %26, label %27, !dbg !1116

26:                                               ; preds = %19
  tail call void @_ZNKSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #17, !dbg !1117
  unreachable, !dbg !1117

27:                                               ; preds = %19
  %28 = sub i64 %7, %21, !dbg !1118
  %29 = icmp ult i64 %28, 9223372036854775792, !dbg !1121
  %30 = ashr exact i64 %28, 3, !dbg !1122
  %31 = tail call i64 @llvm.umax.i64(i64 %30, i64 %24), !dbg !1122
  %32 = select i1 %29, i64 %31, i64 1152921504606846975, !dbg !1122
  %33 = icmp eq i64 %32, 0, !dbg !1123
  br i1 %33, label %40, label %34, !dbg !1127

34:                                               ; preds = %27
  %35 = icmp ugt i64 %32, 1152921504606846975, !dbg !1128
  br i1 %35, label %36, label %37, !dbg !1131

36:                                               ; preds = %34
  tail call void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #17, !dbg !1132
  unreachable, !dbg !1132

37:                                               ; preds = %34
  %38 = shl nuw i64 %32, 4, !dbg !1133
  %39 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %38) #18, !dbg !1134
  br label %40

40:                                               ; preds = %37, %27
  %41 = phi ptr [ %39, %37 ], [ null, %27 ], !dbg !1137
  %42 = getelementptr inbounds %"class.std::__1::complex", ptr %41, i64 %23, !dbg !1138
  %43 = getelementptr inbounds %"class.std::__1::complex", ptr %41, i64 %32, !dbg !1139
  %44 = shl i64 %1, 4, !dbg !1140
  tail call void @llvm.memset.p0.i64(ptr align 8 %42, i8 0, i64 %44, i1 false), !dbg !1143
  %45 = getelementptr i8, ptr %42, i64 %44, !dbg !1140
  %46 = icmp eq ptr %6, %20, !dbg !1147
  br i1 %46, label %55, label %47, !dbg !1166

47:                                               ; preds = %40, %47
  %48 = phi ptr [ %51, %47 ], [ %42, %40 ], !dbg !1167
  %49 = phi ptr [ %50, %47 ], [ %6, %40 ]
  %50 = getelementptr inbounds %"class.std::__1::complex", ptr %49, i64 -1, !dbg !1167
  %51 = getelementptr inbounds %"class.std::__1::complex", ptr %48, i64 -1, !dbg !1173
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %51, ptr noundef nonnull align 8 dereferenceable(16) %50, i64 16, i1 false), !dbg !1175, !tbaa.struct !49, !noalias !1176
  %52 = icmp eq ptr %50, %20, !dbg !1147
  br i1 %52, label %53, label %47, !dbg !1166, !llvm.loop !1185

53:                                               ; preds = %47
  %54 = load ptr, ptr %0, align 8, !dbg !1187, !tbaa !396
  br label %55, !dbg !1187

55:                                               ; preds = %53, %40
  %56 = phi ptr [ %6, %40 ], [ %54, %53 ], !dbg !1187
  %57 = phi ptr [ %42, %40 ], [ %51, %53 ], !dbg !1190
  store ptr %57, ptr %0, align 8, !dbg !1191, !tbaa !396
  store ptr %45, ptr %5, align 8, !dbg !1192, !tbaa !396
  store ptr %43, ptr %3, align 8, !dbg !1194, !tbaa !396
  %58 = icmp eq ptr %56, null, !dbg !1196
  br i1 %58, label %60, label %59, !dbg !1196

59:                                               ; preds = %55
  tail call void @_ZdlPv(ptr noundef nonnull %56) #19, !dbg !1199
  br label %60, !dbg !1205

60:                                               ; preds = %59, %55, %17
  ret void, !dbg !1206
}

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIxNS_9allocatorIxEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #7 comdat align 2 !dbg !1207 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str.3) #17, !dbg !1208
  unreachable, !dbg !1208
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #2

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #14

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #15

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.copysign.v2f64(<2 x double>, <2 x double>) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x double> @llvm.fabs.v2f64(<2 x double>) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fabs.v4f64(<4 x double>) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.sin.v4f64(<4 x double>) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.cos.v4f64(<4 x double>) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #14

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress norecurse uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { nofree nounwind }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #16 = { nounwind }
attributes #17 = { noreturn }
attributes #18 = { builtin allocsize(0) }
attributes #19 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "p14_fft.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "bit_reverse", scope: !1, file: !1, line: 10, type: !9, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 595, column: 41, scope: !12, inlinedAt: !14)
!12 = distinct !DISubprogram(name: "size", scope: !13, file: !13, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!14 = distinct !DILocation(line: 11, column: 18, scope: !8)
!15 = !{!16, !17, i64 8}
!16 = !{!"_ZTSNSt3__16vectorINS_7complexIdEENS_9allocatorIS2_EEEE", !17, i64 0, !17, i64 8, !20, i64 16}
!17 = !{!"any pointer", !18, i64 0}
!18 = !{!"omnipotent char", !19, i64 0}
!19 = !{!"Simple C++ TBAA"}
!20 = !{!"_ZTSNSt3__117__compressed_pairIPNS_7complexIdEENS_9allocatorIS2_EEEE", !21, i64 0}
!21 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_7complexIdEELi0ELb0EEE", !17, i64 0}
!22 = !DILocation(line: 595, column: 56, scope: !12, inlinedAt: !14)
!23 = !{!16, !17, i64 0}
!24 = !DILocation(line: 595, column: 48, scope: !12, inlinedAt: !14)
!25 = !DILocation(line: 12, column: 33, scope: !8)
!26 = !DILocation(line: 12, column: 5, scope: !8)
!27 = !DILocation(line: 14, column: 9, scope: !8)
!28 = !DILocation(line: 18, column: 1, scope: !8)
!29 = !DILocation(line: 0, scope: !8)
!30 = !DILocation(line: 14, column: 18, scope: !8)
!31 = !DILocation(line: 14, column: 16, scope: !8)
!32 = !DILocation(line: 14, column: 38, scope: !8)
!33 = distinct !{!33, !27, !34, !35}
!34 = !DILocation(line: 14, column: 41, scope: !8)
!35 = !{!"llvm.loop.mustprogress"}
!36 = !DILocation(line: 16, column: 15, scope: !8)
!37 = !DILocation(line: 16, column: 13, scope: !8)
!38 = !DILocation(line: 1394, column: 16, scope: !39, inlinedAt: !40)
!39 = distinct !DISubprogram(name: "operator[]", scope: !13, file: !13, line: 1392, type: !9, scopeLine: 1392, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = distinct !DILocation(line: 16, column: 30, scope: !8)
!41 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !40)
!42 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !43)
!43 = distinct !DILocation(line: 16, column: 36, scope: !8)
!44 = !DILocation(line: 42, column: 3, scope: !45, inlinedAt: !47)
!45 = distinct !DISubprogram(name: "swap<std::__1::complex<double> >", scope: !46, file: !46, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!47 = distinct !DILocation(line: 16, column: 20, scope: !8)
!48 = !DILocation(line: 42, column: 7, scope: !45, inlinedAt: !47)
!49 = !{i64 0, i64 8, !50, i64 8, i64 8, !50}
!50 = !{!51, !51, i64 0}
!51 = !{!"double", !18, i64 0}
!52 = !DILocation(line: 43, column: 7, scope: !45, inlinedAt: !47)
!53 = !DILocation(line: 44, column: 7, scope: !45, inlinedAt: !47)
!54 = !DILocation(line: 45, column: 1, scope: !45, inlinedAt: !47)
!55 = !DILocation(line: 16, column: 20, scope: !8)
!56 = !DILocation(line: 12, column: 38, scope: !8)
!57 = distinct !{!57, !26, !58, !35}
!58 = !DILocation(line: 17, column: 5, scope: !8)
!59 = distinct !DISubprogram(name: "fft", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!60 = !DILocation(line: 595, column: 41, scope: !12, inlinedAt: !61)
!61 = distinct !DILocation(line: 21, column: 18, scope: !59)
!62 = !DILocation(line: 595, column: 56, scope: !12, inlinedAt: !61)
!63 = !DILocation(line: 595, column: 48, scope: !12, inlinedAt: !61)
!64 = !DILocation(line: 12, column: 33, scope: !8, inlinedAt: !65)
!65 = distinct !DILocation(line: 22, column: 5, scope: !59)
!66 = !DILocation(line: 12, column: 5, scope: !8, inlinedAt: !65)
!67 = !DILocation(line: 14, column: 9, scope: !8, inlinedAt: !65)
!68 = !DILocation(line: 0, scope: !8, inlinedAt: !65)
!69 = !DILocation(line: 14, column: 18, scope: !8, inlinedAt: !65)
!70 = !DILocation(line: 14, column: 16, scope: !8, inlinedAt: !65)
!71 = !DILocation(line: 14, column: 38, scope: !8, inlinedAt: !65)
!72 = distinct !{!72, !67, !73, !35}
!73 = !DILocation(line: 14, column: 41, scope: !8, inlinedAt: !65)
!74 = !DILocation(line: 16, column: 15, scope: !8, inlinedAt: !65)
!75 = !DILocation(line: 16, column: 13, scope: !8, inlinedAt: !65)
!76 = !DILocation(line: 1394, column: 16, scope: !39, inlinedAt: !77)
!77 = distinct !DILocation(line: 16, column: 30, scope: !8, inlinedAt: !65)
!78 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !77)
!79 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !80)
!80 = distinct !DILocation(line: 16, column: 36, scope: !8, inlinedAt: !65)
!81 = !DILocation(line: 42, column: 3, scope: !45, inlinedAt: !82)
!82 = distinct !DILocation(line: 16, column: 20, scope: !8, inlinedAt: !65)
!83 = !DILocation(line: 42, column: 7, scope: !45, inlinedAt: !82)
!84 = !DILocation(line: 43, column: 7, scope: !45, inlinedAt: !82)
!85 = !DILocation(line: 44, column: 7, scope: !45, inlinedAt: !82)
!86 = !DILocation(line: 45, column: 1, scope: !45, inlinedAt: !82)
!87 = !DILocation(line: 16, column: 20, scope: !8, inlinedAt: !65)
!88 = !DILocation(line: 12, column: 38, scope: !8, inlinedAt: !65)
!89 = distinct !{!89, !66, !90, !35}
!90 = !DILocation(line: 17, column: 5, scope: !8, inlinedAt: !65)
!91 = !DILocation(line: 25, column: 39, scope: !59)
!92 = !DILocation(line: 25, column: 29, scope: !59)
!93 = !DILocation(line: 25, column: 43, scope: !59)
!94 = !DILocation(line: 26, column: 17, scope: !59)
!95 = !DILocation(line: 26, column: 32, scope: !59)
!96 = !DILocation(line: 29, column: 13, scope: !59)
!97 = !DILocation(line: 27, column: 9, scope: !59)
!98 = !DILocation(line: 24, column: 40, scope: !59)
!99 = !DILocation(line: 24, column: 30, scope: !59)
!100 = !DILocation(line: 24, column: 5, scope: !59)
!101 = distinct !{!101, !100, !102, !35}
!102 = !DILocation(line: 36, column: 5, scope: !59)
!103 = !DILocation(line: 30, column: 28, scope: !59)
!104 = !DILocation(line: 1394, column: 16, scope: !39, inlinedAt: !105)
!105 = distinct !DILocation(line: 30, column: 24, scope: !59)
!106 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !105)
!107 = !DILocation(line: 30, column: 24, scope: !59)
!108 = !{i64 0, i64 8, !50}
!109 = !DILocation(line: 30, column: 46, scope: !59)
!110 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !111)
!111 = distinct !DILocation(line: 30, column: 38, scope: !59)
!112 = !DILocation(line: 425, column: 72, scope: !113, inlinedAt: !115)
!113 = distinct !DISubprogram(name: "real", scope: !114, file: !114, line: 425, type: !9, scopeLine: 425, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!114 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/complex", directory: "")
!115 = distinct !DILocation(line: 627, column: 17, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "operator*<double>", scope: !114, file: !114, line: 626, type: !9, scopeLine: 626, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 30, column: 57, scope: !59)
!118 = !DILocation(line: 662, column: 18, scope: !116, inlinedAt: !117)
!119 = !DILocation(line: 660, column: 18, scope: !116, inlinedAt: !117)
!120 = !DILocation(line: 663, column: 18, scope: !116, inlinedAt: !117)
!121 = !DILocation(line: 661, column: 18, scope: !116, inlinedAt: !117)
!122 = !DILocation(line: 664, column: 19, scope: !116, inlinedAt: !117)
!123 = !DILocation(line: 665, column: 19, scope: !116, inlinedAt: !117)
!124 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !127)
!125 = distinct !DISubprogram(name: "__constexpr_isnan<double, 0>", scope: !126, file: !126, line: 573, type: !9, scopeLine: 573, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!126 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/cmath", directory: "")
!127 = distinct !DILocation(line: 666, column: 7, scope: !116, inlinedAt: !117)
!128 = !DILocation(line: 666, column: 35, scope: !116, inlinedAt: !117)
!129 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !131)
!130 = distinct !DISubprogram(name: "__constexpr_isinf<double, 0>", scope: !126, file: !126, line: 587, type: !9, scopeLine: 587, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = distinct !DILocation(line: 668, column: 9, scope: !116, inlinedAt: !117)
!132 = !DILocation(line: 668, column: 37, scope: !116, inlinedAt: !117)
!133 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !134)
!134 = distinct !DILocation(line: 670, column: 39, scope: !116, inlinedAt: !117)
!135 = !DILocation(line: 670, column: 39, scope: !116, inlinedAt: !117)
!136 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !138)
!137 = distinct !DISubprogram(name: "__constexpr_copysign", scope: !126, file: !126, line: 618, type: !9, scopeLine: 618, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!138 = distinct !DILocation(line: 670, column: 13, scope: !116, inlinedAt: !117)
!139 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !140)
!140 = distinct !DILocation(line: 671, column: 11, scope: !116, inlinedAt: !117)
!141 = !DILocation(line: 671, column: 11, scope: !116, inlinedAt: !117)
!142 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !143)
!143 = distinct !DILocation(line: 673, column: 11, scope: !116, inlinedAt: !117)
!144 = !DILocation(line: 673, column: 11, scope: !116, inlinedAt: !117)
!145 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !146)
!146 = distinct !DILocation(line: 674, column: 15, scope: !116, inlinedAt: !117)
!147 = !DILocation(line: 674, column: 9, scope: !116, inlinedAt: !117)
!148 = !DILocation(line: 0, scope: !116, inlinedAt: !117)
!149 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !150)
!150 = distinct !DILocation(line: 677, column: 9, scope: !116, inlinedAt: !117)
!151 = !DILocation(line: 677, column: 37, scope: !116, inlinedAt: !117)
!152 = !DILocation(line: 686, column: 19, scope: !116, inlinedAt: !117)
!153 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !154)
!154 = distinct !DILocation(line: 686, column: 23, scope: !116, inlinedAt: !117)
!155 = !DILocation(line: 686, column: 52, scope: !116, inlinedAt: !117)
!156 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !157)
!157 = distinct !DILocation(line: 690, column: 11, scope: !116, inlinedAt: !117)
!158 = !DILocation(line: 690, column: 11, scope: !116, inlinedAt: !117)
!159 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !160)
!160 = distinct !DILocation(line: 692, column: 11, scope: !116, inlinedAt: !117)
!161 = !DILocation(line: 692, column: 11, scope: !116, inlinedAt: !117)
!162 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !163)
!163 = distinct !DILocation(line: 694, column: 11, scope: !116, inlinedAt: !117)
!164 = !DILocation(line: 694, column: 11, scope: !116, inlinedAt: !117)
!165 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !166)
!166 = distinct !DILocation(line: 695, column: 15, scope: !116, inlinedAt: !117)
!167 = !DILocation(line: 695, column: 9, scope: !116, inlinedAt: !117)
!168 = !DILocation(line: 678, column: 39, scope: !116, inlinedAt: !117)
!169 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !170)
!170 = distinct !DILocation(line: 678, column: 13, scope: !116, inlinedAt: !117)
!171 = !DILocation(line: 679, column: 39, scope: !116, inlinedAt: !117)
!172 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !173)
!173 = distinct !DILocation(line: 679, column: 13, scope: !116, inlinedAt: !117)
!174 = !DILocation(line: 680, column: 11, scope: !116, inlinedAt: !117)
!175 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !176)
!176 = distinct !DILocation(line: 680, column: 11, scope: !116, inlinedAt: !117)
!177 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !178)
!178 = distinct !DILocation(line: 682, column: 11, scope: !116, inlinedAt: !117)
!179 = !DILocation(line: 682, column: 11, scope: !116, inlinedAt: !117)
!180 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !181)
!181 = distinct !DILocation(line: 683, column: 15, scope: !116, inlinedAt: !117)
!182 = !DILocation(line: 683, column: 9, scope: !116, inlinedAt: !117)
!183 = !DILocation(line: 700, column: 46, scope: !116, inlinedAt: !117)
!184 = !DILocation(line: 699, column: 40, scope: !116, inlinedAt: !117)
!185 = !DILocation(line: 700, column: 40, scope: !116, inlinedAt: !117)
!186 = !DILocation(line: 699, column: 27, scope: !116, inlinedAt: !117)
!187 = !DILocation(line: 700, column: 27, scope: !116, inlinedAt: !117)
!188 = !DILocation(line: 701, column: 5, scope: !116, inlinedAt: !117)
!189 = !DILocation(line: 463, column: 11, scope: !190, inlinedAt: !191)
!190 = distinct !DISubprogram(name: "operator+=<double>", scope: !114, file: !114, line: 462, type: !9, scopeLine: 462, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!191 = distinct !DILocation(line: 580, column: 7, scope: !192, inlinedAt: !193)
!192 = distinct !DISubprogram(name: "operator+<double>", scope: !114, file: !114, line: 578, type: !9, scopeLine: 578, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!193 = distinct !DILocation(line: 31, column: 30, scope: !59)
!194 = !DILocation(line: 464, column: 11, scope: !190, inlinedAt: !191)
!195 = !DILocation(line: 31, column: 26, scope: !59)
!196 = !DILocation(line: 469, column: 11, scope: !197, inlinedAt: !198)
!197 = distinct !DISubprogram(name: "operator-=<double>", scope: !114, file: !114, line: 468, type: !9, scopeLine: 468, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!198 = distinct !DILocation(line: 604, column: 7, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "operator-<double>", scope: !114, file: !114, line: 602, type: !9, scopeLine: 602, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!200 = distinct !DILocation(line: 32, column: 40, scope: !59)
!201 = !DILocation(line: 470, column: 11, scope: !197, inlinedAt: !198)
!202 = !DILocation(line: 1394, column: 16, scope: !39, inlinedAt: !203)
!203 = distinct !DILocation(line: 32, column: 17, scope: !59)
!204 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !203)
!205 = !DILocation(line: 32, column: 36, scope: !59)
!206 = !DILocation(line: 660, column: 18, scope: !116, inlinedAt: !207)
!207 = distinct !DILocation(line: 475, column: 19, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "operator*=<double>", scope: !114, file: !114, line: 474, type: !9, scopeLine: 474, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!209 = distinct !DILocation(line: 33, column: 19, scope: !59)
!210 = !DILocation(line: 661, column: 18, scope: !116, inlinedAt: !207)
!211 = !DILocation(line: 662, column: 18, scope: !116, inlinedAt: !207)
!212 = !DILocation(line: 663, column: 18, scope: !116, inlinedAt: !207)
!213 = !DILocation(line: 664, column: 19, scope: !116, inlinedAt: !207)
!214 = !DILocation(line: 665, column: 19, scope: !116, inlinedAt: !207)
!215 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !216)
!216 = distinct !DILocation(line: 666, column: 7, scope: !116, inlinedAt: !207)
!217 = !DILocation(line: 666, column: 35, scope: !116, inlinedAt: !207)
!218 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !219)
!219 = distinct !DILocation(line: 668, column: 9, scope: !116, inlinedAt: !207)
!220 = !DILocation(line: 668, column: 37, scope: !116, inlinedAt: !207)
!221 = !DILocation(line: 669, column: 39, scope: !116, inlinedAt: !207)
!222 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !223)
!223 = distinct !DILocation(line: 669, column: 13, scope: !116, inlinedAt: !207)
!224 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !225)
!225 = distinct !DILocation(line: 670, column: 39, scope: !116, inlinedAt: !207)
!226 = !DILocation(line: 670, column: 39, scope: !116, inlinedAt: !207)
!227 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !228)
!228 = distinct !DILocation(line: 670, column: 13, scope: !116, inlinedAt: !207)
!229 = !DILocation(line: 673, column: 11, scope: !116, inlinedAt: !207)
!230 = !DILocation(line: 674, column: 9, scope: !116, inlinedAt: !207)
!231 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !232)
!232 = distinct !DILocation(line: 686, column: 23, scope: !116, inlinedAt: !207)
!233 = !DILocation(line: 686, column: 52, scope: !116, inlinedAt: !207)
!234 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !235)
!235 = distinct !DILocation(line: 688, column: 11, scope: !116, inlinedAt: !207)
!236 = !DILocation(line: 688, column: 11, scope: !116, inlinedAt: !207)
!237 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !238)
!238 = distinct !DILocation(line: 690, column: 11, scope: !116, inlinedAt: !207)
!239 = !DILocation(line: 690, column: 11, scope: !116, inlinedAt: !207)
!240 = !DILocation(line: 694, column: 11, scope: !116, inlinedAt: !207)
!241 = !DILocation(line: 695, column: 9, scope: !116, inlinedAt: !207)
!242 = !DILocation(line: 699, column: 40, scope: !116, inlinedAt: !207)
!243 = !DILocation(line: 699, column: 27, scope: !116, inlinedAt: !207)
!244 = !DILocation(line: 700, column: 46, scope: !116, inlinedAt: !207)
!245 = !DILocation(line: 700, column: 40, scope: !116, inlinedAt: !207)
!246 = !DILocation(line: 700, column: 27, scope: !116, inlinedAt: !207)
!247 = !DILocation(line: 701, column: 5, scope: !116, inlinedAt: !207)
!248 = !DILocation(line: 0, scope: !116, inlinedAt: !207)
!249 = !DILocation(line: 29, column: 45, scope: !59)
!250 = !DILocation(line: 29, column: 34, scope: !59)
!251 = distinct !{!251, !96, !252, !35}
!252 = !DILocation(line: 34, column: 13, scope: !59)
!253 = !DILocation(line: 27, column: 37, scope: !59)
!254 = !DILocation(line: 27, column: 30, scope: !59)
!255 = distinct !{!255, !97, !256, !35}
!256 = !DILocation(line: 35, column: 9, scope: !59)
!257 = !DILocation(line: 37, column: 9, scope: !59)
!258 = !DILocation(line: 1369, column: 28, scope: !259, inlinedAt: !260)
!259 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!260 = distinct !DILocation(line: 38, column: 20, scope: !59)
!261 = !DILocation(line: 1381, column: 28, scope: !262, inlinedAt: !263)
!262 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!263 = distinct !DILocation(line: 38, column: 20, scope: !59)
!264 = !DILocation(line: 109, column: 21, scope: !265, inlinedAt: !267)
!265 = distinct !DISubprogram(name: "operator==<std::__1::complex<double> *>", scope: !266, file: !266, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!266 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!267 = distinct !DILocation(line: 133, column: 16, scope: !268, inlinedAt: !269)
!268 = distinct !DISubprogram(name: "operator!=<std::__1::complex<double> *>", scope: !266, file: !266, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!269 = distinct !DILocation(line: 38, column: 20, scope: !59)
!270 = !DILocation(line: 38, column: 20, scope: !59)
!271 = !DILocation(line: 450, column: 11, scope: !272, inlinedAt: !273)
!272 = distinct !DISubprogram(name: "operator/=", scope: !114, file: !114, line: 449, type: !9, scopeLine: 449, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!273 = distinct !DILocation(line: 38, column: 27, scope: !59)
!274 = !DILocation(line: 451, column: 11, scope: !272, inlinedAt: !273)
!275 = distinct !{!275, !276, !277, !278, !279}
!276 = !DILocation(line: 38, column: 9, scope: !59)
!277 = !DILocation(line: 38, column: 38, scope: !59)
!278 = !{!"llvm.loop.isvectorized", i32 1}
!279 = !{!"llvm.loop.unroll.runtime.disable"}
!280 = !DILocation(line: 53, column: 5, scope: !281, inlinedAt: !282)
!281 = distinct !DISubprogram(name: "operator++", scope: !266, file: !266, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!282 = distinct !DILocation(line: 38, column: 20, scope: !59)
!283 = distinct !{!283, !276, !277, !279, !278}
!284 = !DILocation(line: 39, column: 1, scope: !59)
!285 = !DILocation(line: 425, column: 72, scope: !113, inlinedAt: !286)
!286 = distinct !DILocation(line: 627, column: 17, scope: !116)
!287 = !DILocation(line: 425, column: 72, scope: !113, inlinedAt: !288)
!288 = distinct !DILocation(line: 629, column: 17, scope: !116)
!289 = !DILocation(line: 661, column: 18, scope: !116)
!290 = !DILocation(line: 664, column: 19, scope: !116)
!291 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !292)
!292 = distinct !DILocation(line: 666, column: 7, scope: !116)
!293 = !DILocation(line: 666, column: 35, scope: !116)
!294 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !295)
!295 = distinct !DILocation(line: 668, column: 9, scope: !116)
!296 = !DILocation(line: 668, column: 37, scope: !116)
!297 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !298)
!298 = distinct !DILocation(line: 670, column: 39, scope: !116)
!299 = !DILocation(line: 670, column: 39, scope: !116)
!300 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !301)
!301 = distinct !DILocation(line: 670, column: 13, scope: !116)
!302 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !303)
!303 = distinct !DILocation(line: 671, column: 11, scope: !116)
!304 = !DILocation(line: 671, column: 11, scope: !116)
!305 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !306)
!306 = distinct !DILocation(line: 673, column: 11, scope: !116)
!307 = !DILocation(line: 673, column: 11, scope: !116)
!308 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !309)
!309 = distinct !DILocation(line: 674, column: 15, scope: !116)
!310 = !DILocation(line: 674, column: 9, scope: !116)
!311 = !DILocation(line: 0, scope: !116)
!312 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !313)
!313 = distinct !DILocation(line: 677, column: 9, scope: !116)
!314 = !DILocation(line: 677, column: 37, scope: !116)
!315 = !DILocation(line: 678, column: 39, scope: !116)
!316 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !317)
!317 = distinct !DILocation(line: 678, column: 13, scope: !116)
!318 = !DILocation(line: 679, column: 39, scope: !116)
!319 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !320)
!320 = distinct !DILocation(line: 679, column: 13, scope: !116)
!321 = !DILocation(line: 680, column: 11, scope: !116)
!322 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !323)
!323 = distinct !DILocation(line: 680, column: 11, scope: !116)
!324 = !DILocation(line: 682, column: 11, scope: !116)
!325 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !326)
!326 = distinct !DILocation(line: 682, column: 11, scope: !116)
!327 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !328)
!328 = distinct !DILocation(line: 683, column: 15, scope: !116)
!329 = !DILocation(line: 683, column: 9, scope: !116)
!330 = !DILocation(line: 686, column: 19, scope: !116)
!331 = !DILocation(line: 686, column: 52, scope: !116)
!332 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !333)
!333 = distinct !DILocation(line: 688, column: 11, scope: !116)
!334 = !DILocation(line: 688, column: 11, scope: !116)
!335 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !336)
!336 = distinct !DILocation(line: 690, column: 11, scope: !116)
!337 = !DILocation(line: 690, column: 11, scope: !116)
!338 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !339)
!339 = distinct !DILocation(line: 692, column: 11, scope: !116)
!340 = !DILocation(line: 692, column: 11, scope: !116)
!341 = !DILocation(line: 575, column: 10, scope: !125, inlinedAt: !342)
!342 = distinct !DILocation(line: 694, column: 11, scope: !116)
!343 = !DILocation(line: 694, column: 11, scope: !116)
!344 = !DILocation(line: 619, column: 10, scope: !137, inlinedAt: !345)
!345 = distinct !DILocation(line: 695, column: 15, scope: !116)
!346 = !DILocation(line: 695, column: 9, scope: !116)
!347 = !DILocation(line: 699, column: 40, scope: !116)
!348 = !DILocation(line: 699, column: 27, scope: !116)
!349 = !DILocation(line: 700, column: 46, scope: !116)
!350 = !DILocation(line: 700, column: 40, scope: !116)
!351 = !DILocation(line: 700, column: 27, scope: !116)
!352 = !DILocation(line: 701, column: 5, scope: !116)
!353 = !DILocation(line: 704, column: 1, scope: !116)
!354 = distinct !DISubprogram(name: "convolve", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!355 = !{!356, !17, i64 8}
!356 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !17, i64 0, !17, i64 8, !357, i64 16}
!357 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !358, i64 0}
!358 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !17, i64 0}
!359 = !{!356, !17, i64 0}
!360 = !DILocation(line: 43, column: 5, scope: !354)
!361 = !DILocation(line: 0, scope: !354)
!362 = !DILocation(line: 43, column: 14, scope: !354)
!363 = !DILocation(line: 43, column: 39, scope: !354)
!364 = distinct !{!364, !360, !365, !35}
!365 = !DILocation(line: 43, column: 43, scope: !354)
!366 = !DILocation(line: 44, column: 5, scope: !354)
!367 = !DILocation(line: 727, column: 11, scope: !368, inlinedAt: !369)
!368 = distinct !DISubprogram(name: "vector<std::__1::__wrap_iter<const int *>, 0>", scope: !13, file: !13, line: 1175, type: !9, scopeLine: 1175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!369 = distinct !DILocation(line: 44, column: 21, scope: !354)
!370 = !DILocation(line: 728, column: 46, scope: !368, inlinedAt: !369)
!371 = !DILocation(line: 758, column: 13, scope: !372, inlinedAt: !373)
!372 = distinct !DISubprogram(name: "__init_with_size<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<const int *> >", scope: !13, file: !13, line: 755, type: !9, scopeLine: 755, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!373 = distinct !DILocation(line: 1177, column: 3, scope: !368, inlinedAt: !369)
!374 = !DILocation(line: 758, column: 9, scope: !372, inlinedAt: !373)
!375 = !DILocation(line: 739, column: 13, scope: !376, inlinedAt: !377)
!376 = distinct !DISubprogram(name: "__vallocate", scope: !13, file: !13, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!377 = distinct !DILocation(line: 759, column: 7, scope: !372, inlinedAt: !373)
!378 = !DILocation(line: 739, column: 9, scope: !376, inlinedAt: !377)
!379 = !DILocation(line: 740, column: 7, scope: !376, inlinedAt: !377)
!380 = !DILocation(line: 125, column: 59, scope: !381, inlinedAt: !383)
!381 = distinct !DISubprogram(name: "allocate", scope: !382, file: !382, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!382 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!383 = distinct !DILocation(line: 55, column: 19, scope: !384, inlinedAt: !386)
!384 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<std::__1::complex<double> > >", scope: !385, file: !385, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!385 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!386 = distinct !DILocation(line: 741, column: 25, scope: !376, inlinedAt: !377)
!387 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !390)
!388 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !389, file: !389, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!389 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!390 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !392)
!391 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !389, file: !389, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!392 = distinct !DILocation(line: 125, column: 32, scope: !381, inlinedAt: !383)
!393 = !DILocation(line: 742, column: 23, scope: !376, inlinedAt: !377)
!394 = !DILocation(line: 744, column: 34, scope: !376, inlinedAt: !377)
!395 = !DILocation(line: 744, column: 23, scope: !376, inlinedAt: !377)
!396 = !{!17, !17, i64 0}
!397 = !DILocation(line: 549, column: 3, scope: !398, inlinedAt: !400)
!398 = distinct !DISubprogram(name: "__uninitialized_allocator_copy_impl<std::__1::allocator<std::__1::complex<double> >, const int *, const int *, std::__1::complex<double> *>", scope: !399, file: !399, line: 545, type: !9, scopeLine: 545, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!399 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!400 = distinct !DILocation(line: 592, column: 28, scope: !401, inlinedAt: !402)
!401 = distinct !DISubprogram(name: "__uninitialized_allocator_copy<std::__1::allocator<std::__1::complex<double> >, std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<const int *>, std::__1::complex<double> *>", scope: !399, file: !399, line: 590, type: !9, scopeLine: 590, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!402 = distinct !DILocation(line: 1082, column: 17, scope: !403, inlinedAt: !404)
!403 = distinct !DISubprogram(name: "__construct_at_end<std::__1::__wrap_iter<const int *>, std::__1::__wrap_iter<const int *> >", scope: !13, file: !13, line: 1080, type: !9, scopeLine: 1080, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!404 = distinct !DILocation(line: 760, column: 7, scope: !372, inlinedAt: !373)
!405 = !DILocation(line: 173, column: 28, scope: !406, inlinedAt: !407)
!406 = distinct !DISubprogram(name: "construct<std::__1::complex<double>, const int &>", scope: !382, file: !382, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!407 = distinct !DILocation(line: 296, column: 9, scope: !408, inlinedAt: !410)
!408 = distinct !DISubprogram(name: "construct<std::__1::complex<double>, const int &, void>", scope: !409, file: !409, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!409 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!410 = distinct !DILocation(line: 550, column: 5, scope: !398, inlinedAt: !400)
!411 = !{!412, !412, i64 0}
!412 = !{!"int", !18, i64 0}
!413 = !DILocation(line: 421, column: 104, scope: !414, inlinedAt: !415)
!414 = distinct !DISubprogram(name: "complex", scope: !114, file: !114, line: 421, type: !9, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!415 = distinct !DILocation(line: 173, column: 24, scope: !406, inlinedAt: !407)
!416 = distinct !{!416, !397, !417, !35, !278, !279}
!417 = !DILocation(line: 553, column: 3, scope: !398, inlinedAt: !400)
!418 = !DILocation(line: 421, column: 91, scope: !414, inlinedAt: !415)
!419 = !{!420, !51, i64 0}
!420 = !{!"_ZTSNSt3__17complexIdEE", !51, i64 0, !51, i64 8}
!421 = !{!420, !51, i64 8}
!422 = !DILocation(line: 551, column: 5, scope: !398, inlinedAt: !400)
!423 = !DILocation(line: 552, column: 5, scope: !398, inlinedAt: !400)
!424 = !DILocation(line: 549, column: 19, scope: !398, inlinedAt: !400)
!425 = distinct !{!425, !397, !417, !35, !279, !278}
!426 = !DILocation(line: 52, column: 44, scope: !427, inlinedAt: !429)
!427 = distinct !DISubprogram(name: "__rewrap", scope: !428, file: !428, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!428 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/unwrap_iter.h", directory: "")
!429 = distinct !DILocation(line: 78, column: 10, scope: !430, inlinedAt: !431)
!430 = distinct !DISubprogram(name: "__rewrap_iter<std::__1::complex<double> *, std::__1::complex<double> *, std::__1::__unwrap_iter_impl<std::__1::complex<double> *, true> >", scope: !428, file: !428, line: 77, type: !9, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!431 = distinct !DILocation(line: 594, column: 10, scope: !401, inlinedAt: !402)
!432 = !DILocation(line: 52, column: 24, scope: !427, inlinedAt: !429)
!433 = !DILocation(line: 882, column: 19, scope: !434, inlinedAt: !435)
!434 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !13, file: !13, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!435 = distinct !DILocation(line: 1083, column: 1, scope: !403, inlinedAt: !404)
!436 = !DILocation(line: 1083, column: 1, scope: !403, inlinedAt: !404)
!437 = !DILocation(line: 764, column: 3, scope: !372, inlinedAt: !373)
!438 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !440)
!439 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!440 = distinct !DILocation(line: 86, column: 7, scope: !441, inlinedAt: !443)
!441 = distinct !DISubprogram(name: "~__exception_guard_exceptions", scope: !442, file: !442, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!442 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/exception_guard.h", directory: "")
!443 = distinct !DILocation(line: 764, column: 3, scope: !372, inlinedAt: !373)
!444 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !440)
!445 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !440)
!446 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !448)
!447 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !13, file: !13, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!448 = distinct !DILocation(line: 920, column: 5, scope: !449, inlinedAt: !450)
!449 = distinct !DISubprogram(name: "__clear", scope: !13, file: !13, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!450 = distinct !DILocation(line: 490, column: 16, scope: !439, inlinedAt: !440)
!451 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !453)
!452 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !389, file: !389, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!453 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !455)
!454 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !389, file: !389, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!455 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !457)
!456 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !389, file: !389, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!457 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !459)
!458 = distinct !DISubprogram(name: "deallocate", scope: !382, file: !382, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!459 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !461)
!460 = distinct !DISubprogram(name: "deallocate", scope: !409, file: !409, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!461 = distinct !DILocation(line: 492, column: 9, scope: !439, inlinedAt: !440)
!462 = !DILocation(line: 493, column: 7, scope: !439, inlinedAt: !440)
!463 = !DILocation(line: 727, column: 11, scope: !368, inlinedAt: !464)
!464 = distinct !DILocation(line: 44, column: 45, scope: !354)
!465 = !DILocation(line: 728, column: 46, scope: !368, inlinedAt: !464)
!466 = !DILocation(line: 758, column: 13, scope: !372, inlinedAt: !467)
!467 = distinct !DILocation(line: 1177, column: 3, scope: !368, inlinedAt: !464)
!468 = !DILocation(line: 758, column: 9, scope: !372, inlinedAt: !467)
!469 = !DILocation(line: 739, column: 13, scope: !376, inlinedAt: !470)
!470 = distinct !DILocation(line: 759, column: 7, scope: !372, inlinedAt: !467)
!471 = !DILocation(line: 739, column: 9, scope: !376, inlinedAt: !470)
!472 = !DILocation(line: 740, column: 7, scope: !376, inlinedAt: !470)
!473 = !DILocation(line: 125, column: 59, scope: !381, inlinedAt: !474)
!474 = distinct !DILocation(line: 55, column: 19, scope: !384, inlinedAt: !475)
!475 = distinct !DILocation(line: 741, column: 25, scope: !376, inlinedAt: !470)
!476 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !477)
!477 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !478)
!478 = distinct !DILocation(line: 125, column: 32, scope: !381, inlinedAt: !474)
!479 = !DILocation(line: 742, column: 23, scope: !376, inlinedAt: !470)
!480 = !DILocation(line: 744, column: 34, scope: !376, inlinedAt: !470)
!481 = !DILocation(line: 744, column: 23, scope: !376, inlinedAt: !470)
!482 = !DILocation(line: 549, column: 3, scope: !398, inlinedAt: !483)
!483 = distinct !DILocation(line: 592, column: 28, scope: !401, inlinedAt: !484)
!484 = distinct !DILocation(line: 1082, column: 17, scope: !403, inlinedAt: !485)
!485 = distinct !DILocation(line: 760, column: 7, scope: !372, inlinedAt: !467)
!486 = !DILocation(line: 173, column: 28, scope: !406, inlinedAt: !487)
!487 = distinct !DILocation(line: 296, column: 9, scope: !408, inlinedAt: !488)
!488 = distinct !DILocation(line: 550, column: 5, scope: !398, inlinedAt: !483)
!489 = !DILocation(line: 421, column: 104, scope: !414, inlinedAt: !490)
!490 = distinct !DILocation(line: 173, column: 24, scope: !406, inlinedAt: !487)
!491 = distinct !{!491, !482, !492, !35, !278, !279}
!492 = !DILocation(line: 553, column: 3, scope: !398, inlinedAt: !483)
!493 = !DILocation(line: 421, column: 91, scope: !414, inlinedAt: !490)
!494 = !DILocation(line: 551, column: 5, scope: !398, inlinedAt: !483)
!495 = !DILocation(line: 552, column: 5, scope: !398, inlinedAt: !483)
!496 = !DILocation(line: 549, column: 19, scope: !398, inlinedAt: !483)
!497 = distinct !{!497, !482, !492, !35, !279, !278}
!498 = !DILocation(line: 52, column: 44, scope: !427, inlinedAt: !499)
!499 = distinct !DILocation(line: 78, column: 10, scope: !430, inlinedAt: !500)
!500 = distinct !DILocation(line: 594, column: 10, scope: !401, inlinedAt: !484)
!501 = !DILocation(line: 52, column: 24, scope: !427, inlinedAt: !499)
!502 = !DILocation(line: 882, column: 19, scope: !434, inlinedAt: !503)
!503 = distinct !DILocation(line: 1083, column: 1, scope: !403, inlinedAt: !485)
!504 = !DILocation(line: 1083, column: 1, scope: !403, inlinedAt: !485)
!505 = !DILocation(line: 764, column: 3, scope: !372, inlinedAt: !467)
!506 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !507)
!507 = distinct !DILocation(line: 86, column: 7, scope: !441, inlinedAt: !508)
!508 = distinct !DILocation(line: 764, column: 3, scope: !372, inlinedAt: !467)
!509 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !507)
!510 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !507)
!511 = !DILocation(line: 595, column: 48, scope: !12, inlinedAt: !512)
!512 = distinct !DILocation(line: 1748, column: 20, scope: !513, inlinedAt: !514)
!513 = distinct !DISubprogram(name: "resize", scope: !13, file: !13, line: 1747, type: !9, scopeLine: 1747, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!514 = distinct !DILocation(line: 45, column: 8, scope: !354)
!515 = !DILocation(line: 1749, column: 12, scope: !513, inlinedAt: !514)
!516 = !DILocation(line: 1749, column: 7, scope: !513, inlinedAt: !514)
!517 = !DILocation(line: 1750, column: 25, scope: !513, inlinedAt: !514)
!518 = !DILocation(line: 1750, column: 11, scope: !513, inlinedAt: !514)
!519 = !DILocation(line: 595, column: 41, scope: !12, inlinedAt: !520)
!520 = distinct !DILocation(line: 1748, column: 20, scope: !513, inlinedAt: !521)
!521 = distinct !DILocation(line: 46, column: 8, scope: !354)
!522 = !DILocation(line: 595, column: 56, scope: !12, inlinedAt: !520)
!523 = !DILocation(line: 1751, column: 17, scope: !513, inlinedAt: !514)
!524 = !DILocation(line: 1751, column: 12, scope: !513, inlinedAt: !514)
!525 = !DILocation(line: 1752, column: 44, scope: !513, inlinedAt: !514)
!526 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !527)
!527 = distinct !DILocation(line: 816, column: 5, scope: !528, inlinedAt: !529)
!528 = distinct !DISubprogram(name: "__destruct_at_end", scope: !13, file: !13, line: 814, type: !9, scopeLine: 814, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!529 = distinct !DILocation(line: 1752, column: 11, scope: !513, inlinedAt: !514)
!530 = !DILocation(line: 1752, column: 5, scope: !513, inlinedAt: !514)
!531 = !DILocation(line: 595, column: 48, scope: !12, inlinedAt: !520)
!532 = !DILocation(line: 1749, column: 12, scope: !513, inlinedAt: !521)
!533 = !DILocation(line: 1749, column: 7, scope: !513, inlinedAt: !521)
!534 = !DILocation(line: 1750, column: 25, scope: !513, inlinedAt: !521)
!535 = !DILocation(line: 1750, column: 11, scope: !513, inlinedAt: !521)
!536 = !DILocation(line: 1751, column: 17, scope: !513, inlinedAt: !521)
!537 = !DILocation(line: 1751, column: 12, scope: !513, inlinedAt: !521)
!538 = !DILocation(line: 1752, column: 44, scope: !513, inlinedAt: !521)
!539 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !540)
!540 = distinct !DILocation(line: 816, column: 5, scope: !528, inlinedAt: !541)
!541 = distinct !DILocation(line: 1752, column: 11, scope: !513, inlinedAt: !521)
!542 = !DILocation(line: 1752, column: 5, scope: !513, inlinedAt: !521)
!543 = !DILocation(line: 47, column: 5, scope: !354)
!544 = !DILocation(line: 48, column: 5, scope: !354)
!545 = !DILocation(line: 49, column: 26, scope: !354)
!546 = !DILocation(line: 49, column: 5, scope: !354)
!547 = !DILocation(line: 50, column: 5, scope: !354)
!548 = !DILocation(line: 595, column: 41, scope: !549, inlinedAt: !550)
!549 = distinct !DISubprogram(name: "size", scope: !13, file: !13, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!550 = distinct !DILocation(line: 51, column: 32, scope: !354)
!551 = !DILocation(line: 595, column: 56, scope: !549, inlinedAt: !550)
!552 = !DILocation(line: 595, column: 48, scope: !549, inlinedAt: !550)
!553 = !DILocation(line: 595, column: 41, scope: !549, inlinedAt: !554)
!554 = distinct !DILocation(line: 51, column: 43, scope: !354)
!555 = !DILocation(line: 595, column: 56, scope: !549, inlinedAt: !554)
!556 = !DILocation(line: 595, column: 48, scope: !549, inlinedAt: !554)
!557 = !DILocation(line: 51, column: 39, scope: !354)
!558 = !DILocation(line: 51, column: 50, scope: !354)
!559 = !DILocation(line: 727, column: 11, scope: !560, inlinedAt: !561)
!560 = distinct !DISubprogram(name: "vector", scope: !13, file: !13, line: 1118, type: !9, scopeLine: 1118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!561 = distinct !DILocation(line: 51, column: 28, scope: !354)
!562 = !DILocation(line: 728, column: 46, scope: !560, inlinedAt: !561)
!563 = !DILocation(line: 1120, column: 11, scope: !560, inlinedAt: !561)
!564 = !DILocation(line: 1120, column: 7, scope: !560, inlinedAt: !561)
!565 = !DILocation(line: 54, column: 1, scope: !354)
!566 = !DILocation(line: 1394, column: 16, scope: !39, inlinedAt: !567)
!567 = distinct !DILocation(line: 49, column: 45, scope: !354)
!568 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !567)
!569 = !DILocation(line: 1394, column: 16, scope: !39, inlinedAt: !570)
!570 = distinct !DILocation(line: 49, column: 36, scope: !354)
!571 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !570)
!572 = !DILocation(line: 475, column: 21, scope: !208, inlinedAt: !573)
!573 = distinct !DILocation(line: 49, column: 42, scope: !354)
!574 = !DILocation(line: 425, column: 72, scope: !113, inlinedAt: !575)
!575 = distinct !DILocation(line: 475, column: 33, scope: !208, inlinedAt: !573)
!576 = !DILocation(line: 421, column: 91, scope: !414, inlinedAt: !577)
!577 = distinct !DILocation(line: 475, column: 21, scope: !208, inlinedAt: !573)
!578 = !DILocation(line: 475, column: 19, scope: !208, inlinedAt: !573)
!579 = !DILocation(line: 475, column: 11, scope: !208, inlinedAt: !573)
!580 = !DILocation(line: 475, column: 5, scope: !208, inlinedAt: !573)
!581 = !DILocation(line: 49, column: 31, scope: !354)
!582 = distinct !{!582, !546, !583, !35}
!583 = !DILocation(line: 49, column: 49, scope: !354)
!584 = !DILocation(line: 739, column: 13, scope: !585, inlinedAt: !586)
!585 = distinct !DISubprogram(name: "__vallocate", scope: !13, file: !13, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!586 = distinct !DILocation(line: 1121, column: 5, scope: !560, inlinedAt: !561)
!587 = !DILocation(line: 739, column: 9, scope: !585, inlinedAt: !586)
!588 = !DILocation(line: 740, column: 7, scope: !585, inlinedAt: !586)
!589 = !DILocation(line: 125, column: 59, scope: !590, inlinedAt: !591)
!590 = distinct !DISubprogram(name: "allocate", scope: !382, file: !382, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!591 = distinct !DILocation(line: 55, column: 19, scope: !592, inlinedAt: !593)
!592 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<long long> >", scope: !385, file: !385, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!593 = distinct !DILocation(line: 741, column: 25, scope: !585, inlinedAt: !586)
!594 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !595)
!595 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !596)
!596 = distinct !DILocation(line: 125, column: 32, scope: !590, inlinedAt: !591)
!597 = !DILocation(line: 1125, column: 1, scope: !560, inlinedAt: !561)
!598 = !DILocation(line: 489, column: 18, scope: !599, inlinedAt: !600)
!599 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!600 = distinct !DILocation(line: 86, column: 7, scope: !601, inlinedAt: !602)
!601 = distinct !DISubprogram(name: "~__exception_guard_exceptions", scope: !442, file: !442, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!602 = distinct !DILocation(line: 1125, column: 1, scope: !560, inlinedAt: !561)
!603 = !{!604, !17, i64 0}
!604 = !{!"_ZTSNSt3__16vectorIxNS_9allocatorIxEEEE", !17, i64 0, !17, i64 8, !605, i64 16}
!605 = !{!"_ZTSNSt3__117__compressed_pairIPxNS_9allocatorIxEEEE", !606, i64 0}
!606 = !{!"_ZTSNSt3__122__compressed_pair_elemIPxLi0ELb0EEE", !17, i64 0}
!607 = !DILocation(line: 489, column: 27, scope: !599, inlinedAt: !600)
!608 = !DILocation(line: 489, column: 11, scope: !599, inlinedAt: !600)
!609 = !DILocation(line: 927, column: 18, scope: !610, inlinedAt: !611)
!610 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !13, file: !13, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!611 = distinct !DILocation(line: 920, column: 5, scope: !612, inlinedAt: !613)
!612 = distinct !DISubprogram(name: "__clear", scope: !13, file: !13, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!613 = distinct !DILocation(line: 490, column: 16, scope: !599, inlinedAt: !600)
!614 = !{!604, !17, i64 8}
!615 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !616)
!616 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !617)
!617 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !618)
!618 = distinct !DILocation(line: 139, column: 7, scope: !619, inlinedAt: !620)
!619 = distinct !DISubprogram(name: "deallocate", scope: !382, file: !382, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!620 = distinct !DILocation(line: 289, column: 9, scope: !621, inlinedAt: !622)
!621 = distinct !DISubprogram(name: "deallocate", scope: !409, file: !409, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!622 = distinct !DILocation(line: 492, column: 9, scope: !599, inlinedAt: !600)
!623 = !DILocation(line: 493, column: 7, scope: !599, inlinedAt: !600)
!624 = !DILocation(line: 742, column: 23, scope: !585, inlinedAt: !586)
!625 = !DILocation(line: 744, column: 34, scope: !585, inlinedAt: !586)
!626 = !DILocation(line: 744, column: 23, scope: !585, inlinedAt: !586)
!627 = !DILocation(line: 173, column: 5, scope: !628, inlinedAt: !629)
!628 = distinct !DISubprogram(name: "construct<long long>", scope: !382, file: !382, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!629 = distinct !DILocation(line: 296, column: 9, scope: !630, inlinedAt: !631)
!630 = distinct !DISubprogram(name: "construct<long long, void>", scope: !409, file: !409, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!631 = distinct !DILocation(line: 1057, column: 5, scope: !632, inlinedAt: !633)
!632 = distinct !DISubprogram(name: "__construct_at_end", scope: !13, file: !13, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!633 = distinct !DILocation(line: 1122, column: 5, scope: !560, inlinedAt: !561)
!634 = !{!635, !635, i64 0}
!635 = !{!"long long", !18, i64 0}
!636 = !DILocation(line: 1056, column: 3, scope: !632, inlinedAt: !633)
!637 = !DILocation(line: 882, column: 19, scope: !638, inlinedAt: !639)
!638 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !13, file: !13, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!639 = distinct !DILocation(line: 1059, column: 1, scope: !632, inlinedAt: !633)
!640 = !DILocation(line: 52, column: 5, scope: !354)
!641 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !642)
!642 = distinct !DILocation(line: 52, column: 63, scope: !354)
!643 = !DILocation(line: 425, column: 72, scope: !113, inlinedAt: !644)
!644 = distinct !DILocation(line: 52, column: 69, scope: !354)
!645 = !DILocation(line: 52, column: 50, scope: !354)
!646 = !DILocation(line: 1394, column: 10, scope: !647, inlinedAt: !648)
!647 = distinct !DISubprogram(name: "operator[]", scope: !13, file: !13, line: 1392, type: !9, scopeLine: 1392, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!648 = distinct !DILocation(line: 52, column: 43, scope: !354)
!649 = !DILocation(line: 52, column: 48, scope: !354)
!650 = !DILocation(line: 52, column: 38, scope: !354)
!651 = distinct !{!651, !640, !652, !35}
!652 = !DILocation(line: 52, column: 75, scope: !354)
!653 = distinct !{!653, !654}
!654 = !{!"llvm.loop.unroll.disable"}
!655 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !656)
!656 = distinct !DILocation(line: 501, column: 67, scope: !657, inlinedAt: !658)
!657 = distinct !DISubprogram(name: "~vector", scope: !13, file: !13, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!658 = distinct !DILocation(line: 54, column: 1, scope: !354)
!659 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !656)
!660 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !656)
!661 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !662)
!662 = distinct !DILocation(line: 920, column: 5, scope: !449, inlinedAt: !663)
!663 = distinct !DILocation(line: 490, column: 16, scope: !439, inlinedAt: !656)
!664 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !665)
!665 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !666)
!666 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !667)
!667 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !668)
!668 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !669)
!669 = distinct !DILocation(line: 492, column: 9, scope: !439, inlinedAt: !656)
!670 = !DILocation(line: 493, column: 7, scope: !439, inlinedAt: !656)
!671 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !672)
!672 = distinct !DILocation(line: 501, column: 67, scope: !657, inlinedAt: !673)
!673 = distinct !DILocation(line: 54, column: 1, scope: !354)
!674 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !672)
!675 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !672)
!676 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !677)
!677 = distinct !DILocation(line: 920, column: 5, scope: !449, inlinedAt: !678)
!678 = distinct !DILocation(line: 490, column: 16, scope: !439, inlinedAt: !672)
!679 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !680)
!680 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !681)
!681 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !682)
!682 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !683)
!683 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !684)
!684 = distinct !DILocation(line: 492, column: 9, scope: !439, inlinedAt: !672)
!685 = !DILocation(line: 493, column: 7, scope: !439, inlinedAt: !672)
!686 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !687)
!687 = distinct !DILocation(line: 501, column: 67, scope: !657, inlinedAt: !688)
!688 = distinct !DILocation(line: 54, column: 1, scope: !354)
!689 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !687)
!690 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !687)
!691 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !692)
!692 = distinct !DILocation(line: 501, column: 67, scope: !657, inlinedAt: !693)
!693 = distinct !DILocation(line: 54, column: 1, scope: !354)
!694 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !692)
!695 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !692)
!696 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !697)
!697 = distinct !DILocation(line: 920, column: 5, scope: !449, inlinedAt: !698)
!698 = distinct !DILocation(line: 490, column: 16, scope: !439, inlinedAt: !692)
!699 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !700)
!700 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !701)
!701 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !702)
!702 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !703)
!703 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !704)
!704 = distinct !DILocation(line: 492, column: 9, scope: !439, inlinedAt: !692)
!705 = !DILocation(line: 493, column: 7, scope: !439, inlinedAt: !692)
!706 = distinct !DISubprogram(name: "power_spectrum_peak", scope: !1, file: !1, line: 56, type: !9, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!707 = !DILocation(line: 57, column: 5, scope: !706)
!708 = !DILocation(line: 1375, column: 28, scope: !709, inlinedAt: !710)
!709 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!710 = distinct !DILocation(line: 57, column: 30, scope: !706)
!711 = !{!712, !17, i64 0}
!712 = !{!"_ZTSNSt3__16vectorIdNS_9allocatorIdEEEE", !17, i64 0, !17, i64 8, !713, i64 16}
!713 = !{!"_ZTSNSt3__117__compressed_pairIPdNS_9allocatorIdEEEE", !714, i64 0}
!714 = !{!"_ZTSNSt3__122__compressed_pair_elemIPdLi0ELb0EEE", !17, i64 0}
!715 = !DILocation(line: 1387, column: 28, scope: !716, inlinedAt: !717)
!716 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!717 = distinct !DILocation(line: 57, column: 46, scope: !706)
!718 = !{!712, !17, i64 8}
!719 = !DILocation(line: 727, column: 11, scope: !720, inlinedAt: !721)
!720 = distinct !DISubprogram(name: "vector<std::__1::__wrap_iter<const double *>, 0>", scope: !13, file: !13, line: 1175, type: !9, scopeLine: 1175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!721 = distinct !DILocation(line: 57, column: 21, scope: !706)
!722 = !DILocation(line: 728, column: 46, scope: !720, inlinedAt: !721)
!723 = !DILocation(line: 189, column: 21, scope: !724, inlinedAt: !725)
!724 = distinct !DISubprogram(name: "operator-<const double *, const double *>", scope: !266, file: !266, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!725 = distinct !DILocation(line: 41, column: 17, scope: !726, inlinedAt: !728)
!726 = distinct !DISubprogram(name: "__distance<std::__1::__wrap_iter<const double *> >", scope: !727, file: !727, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!727 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/distance.h", directory: "")
!728 = distinct !DILocation(line: 47, column: 10, scope: !729, inlinedAt: !730)
!729 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<const double *> >", scope: !727, file: !727, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!730 = distinct !DILocation(line: 1176, column: 42, scope: !720, inlinedAt: !721)
!731 = !DILocation(line: 758, column: 13, scope: !732, inlinedAt: !733)
!732 = distinct !DISubprogram(name: "__init_with_size<std::__1::__wrap_iter<const double *>, std::__1::__wrap_iter<const double *> >", scope: !13, file: !13, line: 755, type: !9, scopeLine: 755, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!733 = distinct !DILocation(line: 1177, column: 3, scope: !720, inlinedAt: !721)
!734 = !DILocation(line: 758, column: 9, scope: !732, inlinedAt: !733)
!735 = !DILocation(line: 739, column: 13, scope: !376, inlinedAt: !736)
!736 = distinct !DILocation(line: 759, column: 7, scope: !732, inlinedAt: !733)
!737 = !DILocation(line: 739, column: 9, scope: !376, inlinedAt: !736)
!738 = !DILocation(line: 740, column: 7, scope: !376, inlinedAt: !736)
!739 = !DILocation(line: 125, column: 59, scope: !381, inlinedAt: !740)
!740 = distinct !DILocation(line: 55, column: 19, scope: !384, inlinedAt: !741)
!741 = distinct !DILocation(line: 741, column: 25, scope: !376, inlinedAt: !736)
!742 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !743)
!743 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !744)
!744 = distinct !DILocation(line: 125, column: 32, scope: !381, inlinedAt: !740)
!745 = !DILocation(line: 742, column: 23, scope: !376, inlinedAt: !736)
!746 = !DILocation(line: 744, column: 34, scope: !376, inlinedAt: !736)
!747 = !DILocation(line: 744, column: 23, scope: !376, inlinedAt: !736)
!748 = !DILocation(line: 549, column: 3, scope: !749, inlinedAt: !750)
!749 = distinct !DISubprogram(name: "__uninitialized_allocator_copy_impl<std::__1::allocator<std::__1::complex<double> >, const double *, const double *, std::__1::complex<double> *>", scope: !399, file: !399, line: 545, type: !9, scopeLine: 545, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!750 = distinct !DILocation(line: 592, column: 28, scope: !751, inlinedAt: !752)
!751 = distinct !DISubprogram(name: "__uninitialized_allocator_copy<std::__1::allocator<std::__1::complex<double> >, std::__1::__wrap_iter<const double *>, std::__1::__wrap_iter<const double *>, std::__1::complex<double> *>", scope: !399, file: !399, line: 590, type: !9, scopeLine: 590, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!752 = distinct !DILocation(line: 1082, column: 17, scope: !753, inlinedAt: !754)
!753 = distinct !DISubprogram(name: "__construct_at_end<std::__1::__wrap_iter<const double *>, std::__1::__wrap_iter<const double *> >", scope: !13, file: !13, line: 1080, type: !9, scopeLine: 1080, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!754 = distinct !DILocation(line: 760, column: 7, scope: !732, inlinedAt: !733)
!755 = !DILocation(line: 173, column: 28, scope: !756, inlinedAt: !757)
!756 = distinct !DISubprogram(name: "construct<std::__1::complex<double>, const double &>", scope: !382, file: !382, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!757 = distinct !DILocation(line: 296, column: 9, scope: !758, inlinedAt: !759)
!758 = distinct !DISubprogram(name: "construct<std::__1::complex<double>, const double &, void>", scope: !409, file: !409, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!759 = distinct !DILocation(line: 550, column: 5, scope: !749, inlinedAt: !750)
!760 = !{!761}
!761 = distinct !{!761, !762}
!762 = distinct !{!762, !"LVerDomain"}
!763 = !DILocation(line: 421, column: 104, scope: !414, inlinedAt: !764)
!764 = distinct !DILocation(line: 173, column: 24, scope: !756, inlinedAt: !757)
!765 = distinct !{!765, !748, !766, !35, !278, !279}
!766 = !DILocation(line: 553, column: 3, scope: !749, inlinedAt: !750)
!767 = !DILocation(line: 421, column: 91, scope: !414, inlinedAt: !764)
!768 = !DILocation(line: 551, column: 5, scope: !749, inlinedAt: !750)
!769 = !DILocation(line: 552, column: 5, scope: !749, inlinedAt: !750)
!770 = !DILocation(line: 549, column: 19, scope: !749, inlinedAt: !750)
!771 = distinct !{!771, !748, !766, !35, !278}
!772 = !DILocation(line: 52, column: 44, scope: !427, inlinedAt: !773)
!773 = distinct !DILocation(line: 78, column: 10, scope: !430, inlinedAt: !774)
!774 = distinct !DILocation(line: 594, column: 10, scope: !751, inlinedAt: !752)
!775 = !DILocation(line: 52, column: 24, scope: !427, inlinedAt: !773)
!776 = !DILocation(line: 882, column: 19, scope: !434, inlinedAt: !777)
!777 = distinct !DILocation(line: 1083, column: 1, scope: !753, inlinedAt: !754)
!778 = !DILocation(line: 1083, column: 1, scope: !753, inlinedAt: !754)
!779 = !DILocation(line: 764, column: 3, scope: !732, inlinedAt: !733)
!780 = !DILocation(line: 489, column: 18, scope: !439, inlinedAt: !781)
!781 = distinct !DILocation(line: 86, column: 7, scope: !441, inlinedAt: !782)
!782 = distinct !DILocation(line: 764, column: 3, scope: !732, inlinedAt: !733)
!783 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !781)
!784 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !781)
!785 = !DILocation(line: 927, column: 18, scope: !447, inlinedAt: !786)
!786 = distinct !DILocation(line: 920, column: 5, scope: !449, inlinedAt: !787)
!787 = distinct !DILocation(line: 490, column: 16, scope: !439, inlinedAt: !781)
!788 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !789)
!789 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !790)
!790 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !791)
!791 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !792)
!792 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !793)
!793 = distinct !DILocation(line: 492, column: 9, scope: !439, inlinedAt: !781)
!794 = !DILocation(line: 493, column: 7, scope: !439, inlinedAt: !781)
!795 = !DILocation(line: 58, column: 5, scope: !706)
!796 = !DILocation(line: 60, column: 14, scope: !706)
!797 = !{!798, !798, i64 0}
!798 = !{!"long", !18, i64 0}
!799 = !DILocation(line: 61, column: 26, scope: !706)
!800 = !DILocation(line: 61, column: 5, scope: !706)
!801 = !DILocation(line: 489, column: 27, scope: !439, inlinedAt: !802)
!802 = distinct !DILocation(line: 501, column: 67, scope: !657, inlinedAt: !803)
!803 = distinct !DILocation(line: 66, column: 1, scope: !706)
!804 = !DILocation(line: 489, column: 11, scope: !439, inlinedAt: !802)
!805 = !DILocation(line: 936, column: 7, scope: !806, inlinedAt: !807)
!806 = distinct !DISubprogram(name: "norm<double>", scope: !114, file: !114, line: 935, type: !9, scopeLine: 935, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!807 = distinct !DILocation(line: 62, column: 20, scope: !706)
!808 = !DILocation(line: 1394, column: 10, scope: !39, inlinedAt: !809)
!809 = distinct !DILocation(line: 62, column: 30, scope: !706)
!810 = !DILocation(line: 425, column: 72, scope: !113, inlinedAt: !811)
!811 = distinct !DILocation(line: 936, column: 34, scope: !806, inlinedAt: !807)
!812 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !813)
!813 = distinct !DILocation(line: 936, column: 7, scope: !806, inlinedAt: !807)
!814 = !DILocation(line: 426, column: 72, scope: !815, inlinedAt: !816)
!815 = distinct !DISubprogram(name: "imag", scope: !114, file: !114, line: 426, type: !9, scopeLine: 426, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!816 = distinct !DILocation(line: 938, column: 34, scope: !806, inlinedAt: !807)
!817 = !DILocation(line: 589, column: 10, scope: !130, inlinedAt: !818)
!818 = distinct !DILocation(line: 938, column: 7, scope: !806, inlinedAt: !807)
!819 = !DILocation(line: 938, column: 7, scope: !806, inlinedAt: !807)
!820 = !DILocation(line: 940, column: 47, scope: !806, inlinedAt: !807)
!821 = !DILocation(line: 940, column: 34, scope: !806, inlinedAt: !807)
!822 = !DILocation(line: 940, column: 3, scope: !806, inlinedAt: !807)
!823 = !DILocation(line: 0, scope: !806, inlinedAt: !807)
!824 = !DILocation(line: 63, column: 15, scope: !706)
!825 = !DILocation(line: 63, column: 13, scope: !706)
!826 = !DILocation(line: 63, column: 44, scope: !706)
!827 = !DILocation(line: 63, column: 49, scope: !706)
!828 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !829)
!829 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !830)
!830 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !831)
!831 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !832)
!832 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !833)
!833 = distinct !DILocation(line: 492, column: 9, scope: !439, inlinedAt: !802)
!834 = !DILocation(line: 493, column: 7, scope: !439, inlinedAt: !802)
!835 = !DILocation(line: 66, column: 1, scope: !706)
!836 = !DILocation(line: 0, scope: !706)
!837 = !DILocation(line: 61, column: 42, scope: !706)
!838 = distinct !{!838, !800, !839, !35}
!839 = !DILocation(line: 64, column: 5, scope: !706)
!840 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 68, type: !9, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!841 = !DILocation(line: 69, column: 5, scope: !840)
!842 = !DILocation(line: 727, column: 11, scope: !843, inlinedAt: !844)
!843 = distinct !DISubprogram(name: "vector", scope: !13, file: !13, line: 1240, type: !9, scopeLine: 1240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!844 = distinct !DILocation(line: 69, column: 22, scope: !840)
!845 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !846)
!846 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !847)
!847 = distinct !DILocation(line: 125, column: 32, scope: !848, inlinedAt: !849)
!848 = distinct !DISubprogram(name: "allocate", scope: !382, file: !382, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!849 = distinct !DILocation(line: 55, column: 19, scope: !850, inlinedAt: !851)
!850 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<int> >", scope: !385, file: !385, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!851 = distinct !DILocation(line: 741, column: 25, scope: !852, inlinedAt: !853)
!852 = distinct !DISubprogram(name: "__vallocate", scope: !13, file: !13, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!853 = distinct !DILocation(line: 1243, column: 5, scope: !843, inlinedAt: !844)
!854 = !DILocation(line: 728, column: 46, scope: !843, inlinedAt: !844)
!855 = !DILocation(line: 742, column: 23, scope: !852, inlinedAt: !853)
!856 = !DILocation(line: 744, column: 34, scope: !852, inlinedAt: !853)
!857 = !DILocation(line: 744, column: 23, scope: !852, inlinedAt: !853)
!858 = !DILocation(line: 212, column: 5, scope: !859, inlinedAt: !861)
!859 = distinct !DISubprogram(name: "__constexpr_memmove<int, const int, 0>", scope: !860, file: !860, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!860 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!861 = distinct !DILocation(line: 66, column: 3, scope: !862, inlinedAt: !864)
!862 = distinct !DISubprogram(name: "__copy_trivial_impl<const int, int>", scope: !863, file: !863, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!863 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!864 = distinct !DILocation(line: 104, column: 12, scope: !865, inlinedAt: !867)
!865 = distinct !DISubprogram(name: "operator()<const int, int, 0>", scope: !866, file: !866, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!866 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!867 = distinct !DILocation(line: 109, column: 19, scope: !868, inlinedAt: !869)
!868 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, const int *, const int *, int *, 0>", scope: !863, file: !863, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!869 = distinct !DILocation(line: 133, column: 10, scope: !870, inlinedAt: !871)
!870 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, const int *, const int *, int *>", scope: !863, file: !863, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!871 = distinct !DILocation(line: 111, column: 10, scope: !872, inlinedAt: !873)
!872 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, const int *, const int *, int *>", scope: !866, file: !866, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!873 = distinct !DILocation(line: 118, column: 10, scope: !874, inlinedAt: !875)
!874 = distinct !DISubprogram(name: "copy<const int *, int *>", scope: !866, file: !866, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!875 = distinct !DILocation(line: 584, column: 12, scope: !876, inlinedAt: !877)
!876 = distinct !DISubprogram(name: "__uninitialized_allocator_copy_impl<std::__1::allocator<int>, const int, int, int, nullptr>", scope: !399, file: !399, line: 574, type: !9, scopeLine: 574, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!877 = distinct !DILocation(line: 592, column: 28, scope: !878, inlinedAt: !879)
!878 = distinct !DISubprogram(name: "__uninitialized_allocator_copy<std::__1::allocator<int>, const int *, const int *, int *>", scope: !399, file: !399, line: 590, type: !9, scopeLine: 590, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!879 = distinct !DILocation(line: 1082, column: 17, scope: !880, inlinedAt: !881)
!880 = distinct !DISubprogram(name: "__construct_at_end<const int *, const int *>", scope: !13, file: !13, line: 1080, type: !9, scopeLine: 1080, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!881 = distinct !DILocation(line: 1244, column: 5, scope: !843, inlinedAt: !844)
!882 = !DILocation(line: 882, column: 19, scope: !883, inlinedAt: !884)
!883 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !13, file: !13, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!884 = distinct !DILocation(line: 1083, column: 1, scope: !880, inlinedAt: !881)
!885 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !886)
!886 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !887)
!887 = distinct !DILocation(line: 125, column: 32, scope: !848, inlinedAt: !888)
!888 = distinct !DILocation(line: 55, column: 19, scope: !850, inlinedAt: !889)
!889 = distinct !DILocation(line: 741, column: 25, scope: !852, inlinedAt: !890)
!890 = distinct !DILocation(line: 1243, column: 5, scope: !843, inlinedAt: !891)
!891 = distinct !DILocation(line: 69, column: 40, scope: !840)
!892 = !DILocation(line: 1247, column: 1, scope: !843, inlinedAt: !891)
!893 = !DILocation(line: 727, column: 11, scope: !843, inlinedAt: !891)
!894 = !DILocation(line: 728, column: 46, scope: !843, inlinedAt: !891)
!895 = !DILocation(line: 742, column: 23, scope: !852, inlinedAt: !890)
!896 = !DILocation(line: 744, column: 34, scope: !852, inlinedAt: !890)
!897 = !DILocation(line: 744, column: 23, scope: !852, inlinedAt: !890)
!898 = !DILocation(line: 212, column: 5, scope: !859, inlinedAt: !899)
!899 = distinct !DILocation(line: 66, column: 3, scope: !862, inlinedAt: !900)
!900 = distinct !DILocation(line: 104, column: 12, scope: !865, inlinedAt: !901)
!901 = distinct !DILocation(line: 109, column: 19, scope: !868, inlinedAt: !902)
!902 = distinct !DILocation(line: 133, column: 10, scope: !870, inlinedAt: !903)
!903 = distinct !DILocation(line: 111, column: 10, scope: !872, inlinedAt: !904)
!904 = distinct !DILocation(line: 118, column: 10, scope: !874, inlinedAt: !905)
!905 = distinct !DILocation(line: 584, column: 12, scope: !876, inlinedAt: !906)
!906 = distinct !DILocation(line: 592, column: 28, scope: !878, inlinedAt: !907)
!907 = distinct !DILocation(line: 1082, column: 17, scope: !880, inlinedAt: !908)
!908 = distinct !DILocation(line: 1244, column: 5, scope: !843, inlinedAt: !891)
!909 = !DILocation(line: 882, column: 19, scope: !883, inlinedAt: !910)
!910 = distinct !DILocation(line: 1083, column: 1, scope: !880, inlinedAt: !908)
!911 = !DILocation(line: 70, column: 5, scope: !840)
!912 = !DILocation(line: 70, column: 32, scope: !840)
!913 = !DILocation(line: 1369, column: 28, scope: !914, inlinedAt: !915)
!914 = distinct !DISubprogram(name: "begin", scope: !13, file: !13, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!915 = distinct !DILocation(line: 71, column: 22, scope: !840)
!916 = !DILocation(line: 1381, column: 28, scope: !917, inlinedAt: !918)
!917 = distinct !DISubprogram(name: "end", scope: !13, file: !13, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!918 = distinct !DILocation(line: 71, column: 22, scope: !840)
!919 = !DILocation(line: 109, column: 21, scope: !920, inlinedAt: !921)
!920 = distinct !DISubprogram(name: "operator==<long long *>", scope: !266, file: !266, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!921 = distinct !DILocation(line: 133, column: 16, scope: !922, inlinedAt: !923)
!922 = distinct !DISubprogram(name: "operator!=<long long *>", scope: !266, file: !266, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!923 = distinct !DILocation(line: 71, column: 22, scope: !840)
!924 = !DILocation(line: 71, column: 22, scope: !840)
!925 = !DILocation(line: 72, column: 5, scope: !840)
!926 = !DILocation(line: 74, column: 5, scope: !840)
!927 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !928)
!928 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !929)
!929 = distinct !DILocation(line: 125, column: 32, scope: !930, inlinedAt: !931)
!930 = distinct !DISubprogram(name: "allocate", scope: !382, file: !382, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!931 = distinct !DILocation(line: 55, column: 19, scope: !932, inlinedAt: !933)
!932 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<double> >", scope: !385, file: !385, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!933 = distinct !DILocation(line: 741, column: 25, scope: !934, inlinedAt: !935)
!934 = distinct !DISubprogram(name: "__vallocate", scope: !13, file: !13, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!935 = distinct !DILocation(line: 1121, column: 5, scope: !936, inlinedAt: !937)
!936 = distinct !DISubprogram(name: "vector", scope: !13, file: !13, line: 1118, type: !9, scopeLine: 1118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!937 = distinct !DILocation(line: 74, column: 25, scope: !840)
!938 = !DILocation(line: 1125, column: 1, scope: !936, inlinedAt: !937)
!939 = !DILocation(line: 727, column: 11, scope: !936, inlinedAt: !937)
!940 = !DILocation(line: 728, column: 46, scope: !936, inlinedAt: !937)
!941 = !DILocation(line: 742, column: 23, scope: !934, inlinedAt: !935)
!942 = !DILocation(line: 744, column: 34, scope: !934, inlinedAt: !935)
!943 = !DILocation(line: 744, column: 23, scope: !934, inlinedAt: !935)
!944 = !DILocation(line: 173, column: 5, scope: !945, inlinedAt: !946)
!945 = distinct !DISubprogram(name: "construct<double>", scope: !382, file: !382, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!946 = distinct !DILocation(line: 296, column: 9, scope: !947, inlinedAt: !948)
!947 = distinct !DISubprogram(name: "construct<double, void>", scope: !409, file: !409, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!948 = distinct !DILocation(line: 1057, column: 5, scope: !949, inlinedAt: !950)
!949 = distinct !DISubprogram(name: "__construct_at_end", scope: !13, file: !13, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!950 = distinct !DILocation(line: 1122, column: 5, scope: !936, inlinedAt: !937)
!951 = !DILocation(line: 882, column: 19, scope: !952, inlinedAt: !953)
!952 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !13, file: !13, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!953 = distinct !DILocation(line: 1059, column: 1, scope: !949, inlinedAt: !950)
!954 = !DILocation(line: 75, column: 5, scope: !840)
!955 = !DILocation(line: 75, column: 31, scope: !840)
!956 = !DILocation(line: 76, column: 55, scope: !840)
!957 = !DILocation(line: 76, column: 53, scope: !840)
!958 = !DILocation(line: 76, column: 57, scope: !840)
!959 = !DILocation(line: 76, column: 18, scope: !840)
!960 = !DILocation(line: 76, column: 106, scope: !840)
!961 = !DILocation(line: 76, column: 110, scope: !840)
!962 = !DILocation(line: 76, column: 70, scope: !840)
!963 = !DILocation(line: 76, column: 62, scope: !840)
!964 = !DILocation(line: 1394, column: 10, scope: !965, inlinedAt: !966)
!965 = distinct !DISubprogram(name: "operator[]", scope: !13, file: !13, line: 1392, type: !9, scopeLine: 1392, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!966 = distinct !DILocation(line: 76, column: 9, scope: !840)
!967 = !DILocation(line: 76, column: 16, scope: !840)
!968 = distinct !{!968, !954, !969, !35, !278, !279}
!969 = !DILocation(line: 76, column: 113, scope: !840)
!970 = !DILocation(line: 81, column: 1, scope: !840)
!971 = !DILocation(line: 71, column: 27, scope: !840)
!972 = !DILocation(line: 53, column: 5, scope: !973, inlinedAt: !974)
!973 = distinct !DISubprogram(name: "operator++", scope: !266, file: !266, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!974 = distinct !DILocation(line: 71, column: 22, scope: !840)
!975 = distinct !{!975, !976, !977}
!976 = !DILocation(line: 71, column: 5, scope: !840)
!977 = !DILocation(line: 71, column: 49, scope: !840)
!978 = !DILocation(line: 77, column: 5, scope: !840)
!979 = !DILocation(line: 78, column: 16, scope: !840)
!980 = !DILocation(line: 79, column: 46, scope: !840)
!981 = !DILocation(line: 79, column: 5, scope: !840)
!982 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !983)
!983 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !984)
!984 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !985)
!985 = distinct !DILocation(line: 139, column: 7, scope: !986, inlinedAt: !987)
!986 = distinct !DISubprogram(name: "deallocate", scope: !382, file: !382, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!987 = distinct !DILocation(line: 289, column: 9, scope: !988, inlinedAt: !989)
!988 = distinct !DISubprogram(name: "deallocate", scope: !409, file: !409, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!989 = distinct !DILocation(line: 492, column: 9, scope: !990, inlinedAt: !991)
!990 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!991 = distinct !DILocation(line: 501, column: 67, scope: !992, inlinedAt: !993)
!992 = distinct !DISubprogram(name: "~vector", scope: !13, file: !13, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!993 = distinct !DILocation(line: 81, column: 1, scope: !840)
!994 = !DILocation(line: 489, column: 18, scope: !599, inlinedAt: !995)
!995 = distinct !DILocation(line: 501, column: 67, scope: !996, inlinedAt: !997)
!996 = distinct !DISubprogram(name: "~vector", scope: !13, file: !13, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!997 = distinct !DILocation(line: 81, column: 1, scope: !840)
!998 = !DILocation(line: 489, column: 27, scope: !599, inlinedAt: !995)
!999 = !DILocation(line: 489, column: 11, scope: !599, inlinedAt: !995)
!1000 = !DILocation(line: 927, column: 18, scope: !610, inlinedAt: !1001)
!1001 = distinct !DILocation(line: 920, column: 5, scope: !612, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 490, column: 16, scope: !599, inlinedAt: !995)
!1003 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1004)
!1004 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 139, column: 7, scope: !619, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 289, column: 9, scope: !621, inlinedAt: !1008)
!1008 = distinct !DILocation(line: 492, column: 9, scope: !599, inlinedAt: !995)
!1009 = !DILocation(line: 493, column: 7, scope: !599, inlinedAt: !995)
!1010 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1011)
!1011 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1012)
!1012 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1013)
!1013 = distinct !DILocation(line: 139, column: 7, scope: !1014, inlinedAt: !1015)
!1014 = distinct !DISubprogram(name: "deallocate", scope: !382, file: !382, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1015 = distinct !DILocation(line: 289, column: 9, scope: !1016, inlinedAt: !1017)
!1016 = distinct !DISubprogram(name: "deallocate", scope: !409, file: !409, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1017 = distinct !DILocation(line: 492, column: 9, scope: !1018, inlinedAt: !1019)
!1018 = distinct !DISubprogram(name: "operator()", scope: !13, file: !13, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1019 = distinct !DILocation(line: 501, column: 67, scope: !1020, inlinedAt: !1021)
!1020 = distinct !DISubprogram(name: "~vector", scope: !13, file: !13, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1021 = distinct !DILocation(line: 81, column: 1, scope: !840)
!1022 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1024)
!1024 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1025)
!1025 = distinct !DILocation(line: 139, column: 7, scope: !1014, inlinedAt: !1026)
!1026 = distinct !DILocation(line: 289, column: 9, scope: !1016, inlinedAt: !1027)
!1027 = distinct !DILocation(line: 492, column: 9, scope: !1018, inlinedAt: !1028)
!1028 = distinct !DILocation(line: 501, column: 67, scope: !1020, inlinedAt: !1029)
!1029 = distinct !DILocation(line: 81, column: 1, scope: !840)
!1030 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1031)
!1031 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1033)
!1033 = distinct !DILocation(line: 139, column: 7, scope: !986, inlinedAt: !1034)
!1034 = distinct !DILocation(line: 289, column: 9, scope: !988, inlinedAt: !1035)
!1035 = distinct !DILocation(line: 492, column: 9, scope: !990, inlinedAt: !1036)
!1036 = distinct !DILocation(line: 501, column: 67, scope: !992, inlinedAt: !1037)
!1037 = distinct !DILocation(line: 81, column: 1, scope: !840)
!1038 = !DILocation(line: 489, column: 18, scope: !599, inlinedAt: !1039)
!1039 = distinct !DILocation(line: 501, column: 67, scope: !996, inlinedAt: !1040)
!1040 = distinct !DILocation(line: 81, column: 1, scope: !840)
!1041 = !DILocation(line: 489, column: 27, scope: !599, inlinedAt: !1039)
!1042 = !DILocation(line: 489, column: 11, scope: !599, inlinedAt: !1039)
!1043 = !DILocation(line: 927, column: 18, scope: !610, inlinedAt: !1044)
!1044 = distinct !DILocation(line: 920, column: 5, scope: !612, inlinedAt: !1045)
!1045 = distinct !DILocation(line: 490, column: 16, scope: !599, inlinedAt: !1039)
!1046 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1047)
!1047 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1048)
!1048 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1049)
!1049 = distinct !DILocation(line: 139, column: 7, scope: !619, inlinedAt: !1050)
!1050 = distinct !DILocation(line: 289, column: 9, scope: !621, inlinedAt: !1051)
!1051 = distinct !DILocation(line: 492, column: 9, scope: !599, inlinedAt: !1039)
!1052 = !DILocation(line: 493, column: 7, scope: !599, inlinedAt: !1039)
!1053 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1054)
!1054 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1055)
!1055 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1056)
!1056 = distinct !DILocation(line: 139, column: 7, scope: !1014, inlinedAt: !1057)
!1057 = distinct !DILocation(line: 289, column: 9, scope: !1016, inlinedAt: !1058)
!1058 = distinct !DILocation(line: 492, column: 9, scope: !1018, inlinedAt: !1059)
!1059 = distinct !DILocation(line: 501, column: 67, scope: !1020, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 81, column: 1, scope: !840)
!1061 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1062)
!1062 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1063)
!1063 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1064)
!1064 = distinct !DILocation(line: 139, column: 7, scope: !1014, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 289, column: 9, scope: !1016, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 492, column: 9, scope: !1018, inlinedAt: !1067)
!1067 = distinct !DILocation(line: 501, column: 67, scope: !1020, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 81, column: 1, scope: !840)
!1069 = !DILocation(line: 0, scope: !840)
!1070 = distinct !DISubprogram(name: "__throw_length_error", scope: !13, file: !13, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1071 = !DILocation(line: 940, column: 78, scope: !1070)
!1072 = distinct !DISubprogram(name: "__throw_length_error", scope: !1073, file: !1073, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1073 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!1074 = !DILocation(line: 241, column: 3, scope: !1072)
!1075 = !DILocation(line: 241, column: 9, scope: !1072)
!1076 = !DILocation(line: 245, column: 1, scope: !1072)
!1077 = distinct !DISubprogram(name: "length_error", scope: !1073, file: !1073, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1078 = !DILocation(line: 152, column: 66, scope: !1077)
!1079 = !DILocation(line: 152, column: 83, scope: !1077)
!1080 = !{!1081, !1081, i64 0}
!1081 = !{!"vtable pointer", !19, i64 0}
!1082 = !DILocation(line: 152, column: 84, scope: !1077)
!1083 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !389, file: !389, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1084 = !DILocation(line: 174, column: 3, scope: !1083)
!1085 = !DILocation(line: 174, column: 9, scope: !1083)
!1086 = distinct !DISubprogram(name: "__append", scope: !13, file: !13, line: 1090, type: !9, scopeLine: 1090, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1087 = !DILocation(line: 913, column: 18, scope: !1088, inlinedAt: !1089)
!1088 = distinct !DISubprogram(name: "__end_cap", scope: !13, file: !13, line: 912, type: !9, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1089 = distinct !DILocation(line: 1091, column: 36, scope: !1086)
!1090 = !DILocation(line: 1091, column: 36, scope: !1086)
!1091 = !DILocation(line: 1091, column: 56, scope: !1086)
!1092 = !DILocation(line: 1091, column: 48, scope: !1086)
!1093 = !DILocation(line: 1091, column: 64, scope: !1086)
!1094 = !DILocation(line: 1091, column: 7, scope: !1086)
!1095 = !DILocation(line: 1056, column: 43, scope: !1096, inlinedAt: !1097)
!1096 = distinct !DISubprogram(name: "__construct_at_end", scope: !13, file: !13, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1097 = distinct !DILocation(line: 1092, column: 11, scope: !1086)
!1098 = !DILocation(line: 1056, column: 3, scope: !1096, inlinedAt: !1097)
!1099 = !DILocation(line: 421, column: 104, scope: !414, inlinedAt: !1100)
!1100 = distinct !DILocation(line: 173, column: 24, scope: !1101, inlinedAt: !1102)
!1101 = distinct !DISubprogram(name: "construct<std::__1::complex<double> >", scope: !382, file: !382, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1102 = distinct !DILocation(line: 296, column: 9, scope: !1103, inlinedAt: !1104)
!1103 = distinct !DISubprogram(name: "construct<std::__1::complex<double>, void>", scope: !409, file: !409, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1104 = distinct !DILocation(line: 1057, column: 5, scope: !1096, inlinedAt: !1097)
!1105 = !DILocation(line: 882, column: 19, scope: !434, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 1059, column: 1, scope: !1096, inlinedAt: !1097)
!1107 = !DILocation(line: 0, scope: !1096, inlinedAt: !1097)
!1108 = !DILocation(line: 1092, column: 5, scope: !1086)
!1109 = !DILocation(line: 595, column: 56, scope: !12, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 1095, column: 65, scope: !1086)
!1111 = !DILocation(line: 595, column: 48, scope: !12, inlinedAt: !1110)
!1112 = !DILocation(line: 1095, column: 72, scope: !1086)
!1113 = !DILocation(line: 1039, column: 18, scope: !1114, inlinedAt: !1115)
!1114 = distinct !DISubprogram(name: "__recommend", scope: !13, file: !13, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1115 = distinct !DILocation(line: 1095, column: 53, scope: !1086)
!1116 = !DILocation(line: 1039, column: 7, scope: !1114, inlinedAt: !1115)
!1117 = !DILocation(line: 1040, column: 11, scope: !1114, inlinedAt: !1115)
!1118 = !DILocation(line: 598, column: 47, scope: !1119, inlinedAt: !1120)
!1119 = distinct !DISubprogram(name: "capacity", scope: !13, file: !13, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1120 = distinct !DILocation(line: 1041, column: 27, scope: !1114, inlinedAt: !1115)
!1121 = !DILocation(line: 1042, column: 13, scope: !1114, inlinedAt: !1115)
!1122 = !DILocation(line: 1042, column: 7, scope: !1114, inlinedAt: !1115)
!1123 = !DILocation(line: 340, column: 13, scope: !1124, inlinedAt: !1126)
!1124 = distinct !DISubprogram(name: "__split_buffer", scope: !1125, file: !1125, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1125 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!1126 = distinct !DILocation(line: 1095, column: 49, scope: !1086)
!1127 = !DILocation(line: 340, column: 7, scope: !1124, inlinedAt: !1126)
!1128 = !DILocation(line: 120, column: 13, scope: !381, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 55, column: 19, scope: !384, inlinedAt: !1130)
!1130 = distinct !DILocation(line: 343, column: 25, scope: !1124, inlinedAt: !1126)
!1131 = !DILocation(line: 120, column: 9, scope: !381, inlinedAt: !1129)
!1132 = !DILocation(line: 121, column: 7, scope: !381, inlinedAt: !1129)
!1133 = !DILocation(line: 125, column: 59, scope: !381, inlinedAt: !1129)
!1134 = !DILocation(line: 271, column: 10, scope: !388, inlinedAt: !1135)
!1135 = distinct !DILocation(line: 295, column: 10, scope: !391, inlinedAt: !1136)
!1136 = distinct !DILocation(line: 125, column: 32, scope: !381, inlinedAt: !1129)
!1137 = !DILocation(line: 0, scope: !1124, inlinedAt: !1126)
!1138 = !DILocation(line: 347, column: 32, scope: !1124, inlinedAt: !1126)
!1139 = !DILocation(line: 348, column: 32, scope: !1124, inlinedAt: !1126)
!1140 = !DILocation(line: 248, column: 3, scope: !1141, inlinedAt: !1142)
!1141 = distinct !DISubprogram(name: "__construct_at_end", scope: !1125, file: !1125, line: 246, type: !9, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1142 = distinct !DILocation(line: 1096, column: 9, scope: !1086)
!1143 = !DILocation(line: 421, column: 104, scope: !414, inlinedAt: !1144)
!1144 = distinct !DILocation(line: 173, column: 24, scope: !1101, inlinedAt: !1145)
!1145 = distinct !DILocation(line: 296, column: 9, scope: !1103, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 249, column: 5, scope: !1141, inlinedAt: !1142)
!1147 = !DILocation(line: 238, column: 21, scope: !1148, inlinedAt: !1150)
!1148 = distinct !DISubprogram(name: "operator!=<std::__1::complex<double> *, std::__1::complex<double> *>", scope: !1149, file: !1149, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1149 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!1150 = distinct !DILocation(line: 41, column: 20, scope: !1151, inlinedAt: !1153)
!1151 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *> >", scope: !1152, file: !1152, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1152 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!1153 = distinct !DILocation(line: 109, column: 19, scope: !1154, inlinedAt: !1155)
!1154 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *>, 0>", scope: !863, file: !863, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1155 = distinct !DILocation(line: 133, column: 10, scope: !1156, inlinedAt: !1157)
!1156 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *> >", scope: !863, file: !863, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1157 = distinct !DILocation(line: 112, column: 10, scope: !1158, inlinedAt: !1159)
!1158 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *> >", scope: !1152, file: !1152, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1159 = distinct !DILocation(line: 122, column: 10, scope: !1160, inlinedAt: !1161)
!1160 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *> >", scope: !1152, file: !1152, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1161 = distinct !DILocation(line: 647, column: 12, scope: !1162, inlinedAt: !1163)
!1162 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<std::__1::complex<double> >, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::reverse_iterator<std::__1::complex<double> *>, std::__1::complex<double>, void>", scope: !399, file: !399, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1163 = distinct !DILocation(line: 990, column: 20, scope: !1164, inlinedAt: !1165)
!1164 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !13, file: !13, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1165 = distinct !DILocation(line: 1097, column: 5, scope: !1086)
!1166 = !DILocation(line: 41, column: 5, scope: !1151, inlinedAt: !1153)
!1167 = !DILocation(line: 132, column: 13, scope: !1168, inlinedAt: !1169)
!1168 = distinct !DISubprogram(name: "operator*", scope: !1149, file: !1149, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1169 = distinct !DILocation(line: 119, column: 22, scope: !1170, inlinedAt: !1172)
!1170 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<std::__1::complex<double> *> &, 0>", scope: !1171, file: !1171, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1171 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!1172 = distinct !DILocation(line: 42, column: 19, scope: !1151, inlinedAt: !1153)
!1173 = !DILocation(line: 132, column: 13, scope: !1168, inlinedAt: !1174)
!1174 = distinct !DILocation(line: 42, column: 7, scope: !1151, inlinedAt: !1153)
!1175 = !DILocation(line: 42, column: 17, scope: !1151, inlinedAt: !1153)
!1176 = !{!1177, !1179, !1181, !1183}
!1177 = distinct !{!1177, !1178, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPNS_7complexIdEEEES8_S8_EENS_4pairIT_T1_EESA_T0_SB_: argument 0"}
!1178 = distinct !{!1178, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPNS_7complexIdEEEES8_S8_EENS_4pairIT_T1_EESA_T0_SB_"}
!1179 = distinct !{!1179, !1180, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPNS_7complexIdEEEESB_SB_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISD_SF_EESD_SE_SF_: argument 0"}
!1180 = distinct !{!1180, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPNS_7complexIdEEEESB_SB_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISD_SF_EESD_SE_SF_"}
!1181 = distinct !{!1181, !1182, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPNS_7complexIdEEEES9_S9_EENS_4pairIT2_T4_EESB_T3_SC_: argument 0"}
!1182 = distinct !{!1182, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPNS_7complexIdEEEES9_S9_EENS_4pairIT2_T4_EESB_T3_SC_"}
!1183 = distinct !{!1183, !1184, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPNS_7complexIdEEEES6_S6_EENS_4pairIT0_T2_EES8_T1_S9_: argument 0"}
!1184 = distinct !{!1184, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPNS_7complexIdEEEES6_S6_EENS_4pairIT0_T2_EES8_T1_S9_"}
!1185 = distinct !{!1185, !1166, !1186, !35}
!1186 = !DILocation(line: 45, column: 5, scope: !1151, inlinedAt: !1153)
!1187 = !DILocation(line: 42, column: 11, scope: !1188, inlinedAt: !1189)
!1188 = distinct !DISubprogram(name: "swap<std::__1::complex<double> *>", scope: !46, file: !46, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1189 = distinct !DILocation(line: 993, column: 3, scope: !1164, inlinedAt: !1165)
!1190 = !DILocation(line: 0, scope: !1151, inlinedAt: !1153)
!1191 = !DILocation(line: 43, column: 7, scope: !1188, inlinedAt: !1189)
!1192 = !DILocation(line: 43, column: 7, scope: !1188, inlinedAt: !1193)
!1193 = distinct !DILocation(line: 994, column: 3, scope: !1164, inlinedAt: !1165)
!1194 = !DILocation(line: 43, column: 7, scope: !1188, inlinedAt: !1195)
!1195 = distinct !DILocation(line: 995, column: 3, scope: !1164, inlinedAt: !1165)
!1196 = !DILocation(line: 354, column: 7, scope: !1197, inlinedAt: !1198)
!1197 = distinct !DISubprogram(name: "~__split_buffer", scope: !1125, file: !1125, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1198 = distinct !DILocation(line: 1098, column: 3, scope: !1086)
!1199 = !DILocation(line: 280, column: 3, scope: !452, inlinedAt: !1200)
!1200 = distinct !DILocation(line: 302, column: 10, scope: !454, inlinedAt: !1201)
!1201 = distinct !DILocation(line: 317, column: 12, scope: !456, inlinedAt: !1202)
!1202 = distinct !DILocation(line: 139, column: 7, scope: !458, inlinedAt: !1203)
!1203 = distinct !DILocation(line: 289, column: 9, scope: !460, inlinedAt: !1204)
!1204 = distinct !DILocation(line: 355, column: 5, scope: !1197, inlinedAt: !1198)
!1205 = !DILocation(line: 355, column: 5, scope: !1197, inlinedAt: !1198)
!1206 = !DILocation(line: 1099, column: 1, scope: !1086)
!1207 = distinct !DISubprogram(name: "__throw_length_error", scope: !13, file: !13, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1208 = !DILocation(line: 940, column: 78, scope: !1207)
