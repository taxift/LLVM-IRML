; ModuleID = 's17_function_bind.cpp'
source_filename = "s17_function_bind.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::__function::__value_func" = type { %"struct.std::__1::aligned_storage<24>::type", ptr, [8 x i8] }
%"struct.std::__1::aligned_storage<24>::type" = type { [32 x i8] }
%"class.std::__1::function" = type { %"class.std::__1::__function::__value_func" }
%"class.std::__1::__function::__func.64" = type { %"class.std::__1::__function::__base", %"class.std::__1::__function::__alloc_func.65" }
%"class.std::__1::__function::__base" = type { ptr }
%"class.std::__1::__function::__alloc_func.65" = type { %"class.std::__1::__compressed_pair.66" }
%"class.std::__1::__compressed_pair.66" = type { %"struct.std::__1::__compressed_pair_elem.67" }
%"struct.std::__1::__compressed_pair_elem.67" = type { %"class.std::__1::__bind" }
%"class.std::__1::__bind" = type <{ ptr, %"class.std::__1::tuple", [4 x i8] }>
%"class.std::__1::tuple" = type { %"struct.std::__1::__tuple_impl" }
%"struct.std::__1::__tuple_impl" = type { %"class.std::__1::__tuple_leaf.1" }
%"class.std::__1::__tuple_leaf.1" = type { i32 }
%"class.std::__1::__function::__func.100" = type <{ %"class.std::__1::__function::__base", %"class.std::__1::__function::__alloc_func.101", [4 x i8] }>
%"class.std::__1::__function::__alloc_func.101" = type { %"class.std::__1::__compressed_pair.102" }
%"class.std::__1::__compressed_pair.102" = type { %"struct.std::__1::__compressed_pair_elem.103" }
%"struct.std::__1::__compressed_pair_elem.103" = type { %class.anon.2 }
%class.anon.2 = type { i32 }
%"class.std::__1::__function::__value_func.13" = type { %"struct.std::__1::aligned_storage<24>::type", ptr, [8 x i8] }
%"class.std::__1::__function::__func.138" = type { %"class.std::__1::__function::__base", %"class.std::__1::__function::__alloc_func.139" }
%"class.std::__1::__function::__alloc_func.139" = type { %"class.std::__1::__compressed_pair.140" }
%"class.std::__1::__compressed_pair.140" = type { %"struct.std::__1::__compressed_pair_elem.141" }
%"struct.std::__1::__compressed_pair_elem.141" = type { %class.anon.15 }
%class.anon.15 = type { ptr }
%"class.std::__1::vector.16" = type { ptr, ptr, %"class.std::__1::__compressed_pair.17" }
%"class.std::__1::__compressed_pair.17" = type { %"struct.std::__1::__compressed_pair_elem.18" }
%"struct.std::__1::__compressed_pair_elem.18" = type { ptr }
%struct.Accum = type { i32 }
%"class.std::type_info" = type { ptr, ptr }
%"class.std::__1::__function::__func" = type <{ %"class.std::__1::__function::__base", %"class.std::__1::__function::__alloc_func", [7 x i8] }>
%"class.std::__1::__function::__alloc_func" = type { %"class.std::__1::__compressed_pair.33" }
%"class.std::__1::__compressed_pair.33" = type { i8 }

$_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEED2B8ne180100Ev = comdat any

$_ZNSt3__125__throw_bad_function_callB8ne180100Ev = comdat any

$_ZNSt3__117bad_function_callD0Ev = comdat any

$__clang_call_terminate = comdat any

$_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE21__push_back_slow_pathIS3_EEPS3_OT_ = comdat any

$_ZNKSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

$_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEED0Ev = comdat any

$_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7__cloneEv = comdat any

$_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7__cloneEPNS0_6__baseISD_EE = comdat any

$_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7destroyEv = comdat any

$_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE18destroy_deallocateEv = comdat any

$_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEclEOi = comdat any

$_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE6targetERKSt9type_info = comdat any

$_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE11target_typeEv = comdat any

$_ZNSt3__110__function6__baseIFiiEED2Ev = comdat any

$_ZTSNSt3__117bad_function_callE = comdat any

$_ZTINSt3__117bad_function_callE = comdat any

$_ZTVNSt3__117bad_function_callE = comdat any

$_ZTSNSt3__110__function6__baseIFiiEEE = comdat any

$_ZTINSt3__110__function6__baseIFiiEEE = comdat any

$_ZTVNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE = comdat any

$_ZTSNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE = comdat any

$_ZTINSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE = comdat any

$_ZTSNSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE = comdat any

$_ZTSNSt3__118__weak_result_typeIPFiiiEEE = comdat any

$_ZTSNSt3__134__binary_function_keep_layout_baseIiiiEE = comdat any

$_ZTINSt3__134__binary_function_keep_layout_baseIiiiEE = comdat any

$_ZTINSt3__118__weak_result_typeIPFiiiEEE = comdat any

$_ZTINSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE = comdat any

@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTSNSt3__117bad_function_callE = linkonce_odr dso_local constant [28 x i8] c"NSt3__117bad_function_callE\00", comdat, align 1
@_ZTISt9exception = external constant ptr
@_ZTINSt3__117bad_function_callE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__117bad_function_callE, ptr @_ZTISt9exception }, comdat, align 8
@_ZTVNSt3__117bad_function_callE = linkonce_odr dso_local unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTINSt3__117bad_function_callE, ptr @_ZNSt9exceptionD2Ev, ptr @_ZNSt3__117bad_function_callD0Ev, ptr @_ZNKSt9exception4whatEv] }, comdat, align 8
@.str = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr
@"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal unnamed_addr constant { [11 x ptr] } { [11 x ptr] [ptr null, ptr @"_ZTINSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZNSt3__110__function6__baseIFiiEED2Ev, ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEED0Ev", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE", ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv", ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv", ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEclEOi", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"] }, align 8
@"_ZTSNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant [73 x i8] c"NSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE\00", align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTSNSt3__110__function6__baseIFiiEEE = linkonce_odr dso_local constant [34 x i8] c"NSt3__110__function6__baseIFiiEEE\00", comdat, align 1
@_ZTINSt3__110__function6__baseIFiiEEE = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSNSt3__110__function6__baseIFiiEEE }, comdat, align 8
@"_ZTINSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @"_ZTSNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZTINSt3__110__function6__baseIFiiEEE }, align 8
@"_ZTSZ11fn_pipelineiE3$_0" = internal constant [21 x i8] c"Z11fn_pipelineiE3$_0\00", align 1
@"_ZTIZ11fn_pipelineiE3$_0" = internal constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @"_ZTSZ11fn_pipelineiE3$_0" }, align 8
@_ZTVNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE = linkonce_odr dso_local unnamed_addr constant { [11 x ptr] } { [11 x ptr] [ptr null, ptr @_ZTINSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE, ptr @_ZNSt3__110__function6__baseIFiiEED2Ev, ptr @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEED0Ev, ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7__cloneEv, ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7__cloneEPNS0_6__baseISD_EE, ptr @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7destroyEv, ptr @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE18destroy_deallocateEv, ptr @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEclEOi, ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE6targetERKSt9type_info, ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE11target_typeEv] }, comdat, align 8
@_ZTSNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE = linkonce_odr dso_local constant [106 x i8] c"NSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE\00", comdat, align 1
@_ZTINSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE, ptr @_ZTINSt3__110__function6__baseIFiiEEE }, comdat, align 8
@_ZTSNSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE = linkonce_odr dso_local constant [58 x i8] c"NSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE\00", comdat, align 1
@_ZTSNSt3__118__weak_result_typeIPFiiiEEE = linkonce_odr dso_local constant [37 x i8] c"NSt3__118__weak_result_typeIPFiiiEEE\00", comdat, align 1
@_ZTSNSt3__134__binary_function_keep_layout_baseIiiiEE = linkonce_odr dso_local constant [50 x i8] c"NSt3__134__binary_function_keep_layout_baseIiiiEE\00", comdat, align 1
@_ZTINSt3__134__binary_function_keep_layout_baseIiiiEE = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSNSt3__134__binary_function_keep_layout_baseIiiiEE }, comdat, align 8
@_ZTINSt3__118__weak_result_typeIPFiiiEEE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__118__weak_result_typeIPFiiiEEE, ptr @_ZTINSt3__134__binary_function_keep_layout_baseIiiiEE }, comdat, align 8
@_ZTINSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSNSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE, ptr @_ZTINSt3__118__weak_result_typeIPFiiiEEE }, comdat, align 8
@"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE" = internal unnamed_addr constant { [11 x ptr] } { [11 x ptr] [ptr null, ptr @"_ZTINSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE", ptr @_ZNSt3__110__function6__baseIFiiEED2Ev, ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEED0Ev", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE7__cloneEv", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE", ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE7destroyEv", ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv", ptr @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEclEOi", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info", ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE11target_typeEv"] }, align 8
@"_ZTSNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE" = internal constant [73 x i8] c"NSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE\00", align 1
@"_ZTINSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE" = internal constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @"_ZTSNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE", ptr @_ZTINSt3__110__function6__baseIFiiEEE }, align 8
@"_ZTSZ11fn_pipelineiE3$_1" = internal constant [21 x i8] c"Z11fn_pipelineiE3$_1\00", align 1
@"_ZTIZ11fn_pipelineiE3$_1" = internal constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @"_ZTSZ11fn_pipelineiE3$_1" }, align 8
@"_ZTVNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal unnamed_addr constant { [11 x ptr] } { [11 x ptr] [ptr null, ptr @"_ZTINSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZNSt3__110__function6__baseIFiiEED2Ev, ptr @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEED0Ev", ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv", ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE", ptr @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv", ptr @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv", ptr @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEclEOi", ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info", ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"] }, align 8
@"_ZTSNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant [74 x i8] c"NSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE\00", align 1
@"_ZTINSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE" = internal constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @"_ZTSNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", ptr @_ZTINSt3__110__function6__baseIFiiEEE }, align 8
@"_ZTSZ12fn_recursiveiE3$_0" = internal constant [22 x i8] c"Z12fn_recursiveiE3$_0\00", align 1
@"_ZTIZ12fn_recursiveiE3$_0" = internal constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @"_ZTSZ12fn_recursiveiE3$_0" }, align 8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z6fn_addii(i32 noundef %0, i32 noundef %1) #0 !dbg !8 {
  %3 = add nsw i32 %1, %0, !dbg !11
  ret i32 %3, !dbg !12
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z12fn_apply_allRKNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEEEi(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !13 {
  %3 = alloca i32, align 4
  %4 = load ptr, ptr %0, align 8, !dbg !14, !tbaa !18
  %5 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !25
  %6 = load ptr, ptr %5, align 8, !dbg !25, !tbaa !28
  %7 = icmp eq ptr %4, %6, !dbg !29
  br i1 %7, label %8, label %10, !dbg !35

8:                                                ; preds = %17, %2
  %9 = phi i32 [ %1, %2 ], [ %21, %17 ]
  ret i32 %9, !dbg !36

10:                                               ; preds = %2, %17
  %11 = phi i32 [ %21, %17 ], [ %1, %2 ]
  %12 = phi ptr [ %22, %17 ], [ %4, %2 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  store i32 %11, ptr %3, align 4, !tbaa !37
  %13 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %12, i64 0, i32 1, !dbg !39
  %14 = load ptr, ptr %13, align 16, !dbg !39, !tbaa !45
  %15 = icmp eq ptr %14, null, !dbg !48
  br i1 %15, label %16, label %17, !dbg !39

16:                                               ; preds = %10
  call void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #20, !dbg !49
  unreachable, !dbg !49

17:                                               ; preds = %10
  %18 = load ptr, ptr %14, align 8, !dbg !50, !tbaa !51
  %19 = getelementptr inbounds ptr, ptr %18, i64 6, !dbg !50
  %20 = load ptr, ptr %19, align 8, !dbg !50
  %21 = call noundef i32 %20(ptr noundef nonnull align 8 dereferenceable(8) %14, ptr noundef nonnull align 4 dereferenceable(4) %3), !dbg !50
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !53
  %22 = getelementptr inbounds %"class.std::__1::function", ptr %12, i64 1, !dbg !54
  %23 = icmp eq ptr %22, %6, !dbg !29
  br i1 %23, label %8, label %10, !dbg !35, !llvm.loop !57
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z11fn_pipelinei(i32 noundef %0) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !60 {
  %2 = alloca i32, align 4
  %3 = alloca %"class.std::__1::vector", align 8
  %4 = alloca %"class.std::__1::function", align 16
  %5 = alloca %"class.std::__1::function", align 16
  %6 = alloca %"class.std::__1::function", align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #21, !dbg !61
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, i8 0, i64 24, i1 false), !dbg !62
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %4) #21, !dbg !65
  %7 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %4, i64 0, i32 1, !dbg !66
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %4, align 16, !dbg !73, !tbaa !51
  store ptr %4, ptr %7, align 16, !dbg !76, !tbaa !45
  %8 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 1, !dbg !77
  %9 = getelementptr inbounds %"class.std::__1::vector", ptr %3, i64 0, i32 2, !dbg !80
  %10 = invoke noundef ptr @_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE21__push_back_slow_pathIS3_EEPS3_OT_(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 16 dereferenceable(48) %4)
          to label %11 unwind label %138, !dbg !83

11:                                               ; preds = %1
  %12 = load ptr, ptr %7, align 16, !dbg !84, !tbaa !45
  store ptr %10, ptr %8, align 8, !dbg !89, !tbaa !28
  %13 = icmp eq ptr %12, %4, !dbg !90
  br i1 %13, label %16, label %14, !dbg !91

14:                                               ; preds = %11
  %15 = icmp eq ptr %12, null, !dbg !92
  br i1 %15, label %23, label %16, !dbg !92

16:                                               ; preds = %14, %11
  %17 = phi ptr [ %4, %11 ], [ %12, %14 ]
  %18 = phi i64 [ 4, %11 ], [ 5, %14 ]
  %19 = load ptr, ptr %17, align 8, !dbg !93, !tbaa !51
  %20 = getelementptr inbounds ptr, ptr %19, i64 %18, !dbg !93
  %21 = load ptr, ptr %20, align 8, !dbg !93
  call void %21(ptr noundef nonnull align 8 dereferenceable(8) %17) #21, !dbg !93
  %22 = load ptr, ptr %8, align 8, !dbg !94, !tbaa !28
  br label %23, !dbg !96

23:                                               ; preds = %14, %16
  %24 = phi ptr [ %10, %14 ], [ %22, %16 ], !dbg !94
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %4) #21, !dbg !97
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %5) #21, !dbg !98
  %25 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %5, i64 0, i32 1, !dbg !99
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @_ZTVNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE, i64 0, inrange i32 0, i64 2), ptr %5, align 16, !dbg !106, !tbaa !51
  %26 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %5, i64 0, i32 1, !dbg !109
  store ptr @_Z6fn_addii, ptr %26, align 8, !dbg !110
  %27 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %5, i64 0, i32 1, i32 0, i32 0, i32 0, i32 1, !dbg !110
  store i32 10, ptr %27, align 16, !dbg !110
  store ptr %5, ptr %25, align 16, !dbg !118, !tbaa !45
  %28 = load ptr, ptr %9, align 8, !dbg !119, !tbaa !120
  %29 = icmp ult ptr %24, %28, !dbg !121
  br i1 %29, label %30, label %41, !dbg !122

30:                                               ; preds = %23
  %31 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %24, i64 0, i32 1, !dbg !123
  store ptr %24, ptr %31, align 16, !dbg !136, !tbaa !45
  %32 = load ptr, ptr %25, align 16, !dbg !137, !tbaa !45
  %33 = load ptr, ptr %32, align 8, !dbg !138, !tbaa !51
  %34 = getelementptr inbounds ptr, ptr %33, i64 3, !dbg !138
  %35 = load ptr, ptr %34, align 8, !dbg !138
  invoke void %35(ptr noundef nonnull align 8 dereferenceable(8) %32, ptr noundef nonnull %24)
          to label %39 unwind label %36, !dbg !138

36:                                               ; preds = %30
  %37 = landingpad { ptr, i32 }
          catch ptr null, !dbg !139
  %38 = extractvalue { ptr, i32 } %37, 0, !dbg !139
  call void @__clang_call_terminate(ptr %38) #22, !dbg !139
  unreachable, !dbg !139

39:                                               ; preds = %30
  %40 = getelementptr inbounds %"class.std::__1::function", ptr %24, i64 1, !dbg !140
  br label %43, !dbg !141

41:                                               ; preds = %23
  %42 = invoke noundef ptr @_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE21__push_back_slow_pathIS3_EEPS3_OT_(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 16 dereferenceable(48) %5)
          to label %43 unwind label %151, !dbg !142

43:                                               ; preds = %39, %41
  %44 = phi ptr [ %40, %39 ], [ %42, %41 ], !dbg !143
  store ptr %44, ptr %8, align 8, !dbg !144, !tbaa !28
  %45 = load ptr, ptr %25, align 16, !dbg !145, !tbaa !45
  %46 = icmp eq ptr %45, %5, !dbg !148
  br i1 %46, label %49, label %47, !dbg !149

47:                                               ; preds = %43
  %48 = icmp eq ptr %45, null, !dbg !150
  br i1 %48, label %56, label %49, !dbg !150

49:                                               ; preds = %47, %43
  %50 = phi ptr [ %5, %43 ], [ %45, %47 ]
  %51 = phi i64 [ 4, %43 ], [ 5, %47 ]
  %52 = load ptr, ptr %50, align 8, !dbg !151, !tbaa !51
  %53 = getelementptr inbounds ptr, ptr %52, i64 %51, !dbg !151
  %54 = load ptr, ptr %53, align 8, !dbg !151
  call void %54(ptr noundef nonnull align 8 dereferenceable(8) %50) #21, !dbg !151
  %55 = load ptr, ptr %8, align 8, !dbg !152, !tbaa !28
  br label %56, !dbg !154

56:                                               ; preds = %49, %47
  %57 = phi ptr [ %55, %49 ], [ %44, %47 ], !dbg !152
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %5) #21, !dbg !155
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %6) #21, !dbg !156
  %58 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %6, i64 0, i32 1, !dbg !157
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %6, align 16, !dbg !164, !tbaa !51
  %59 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %6, i64 0, i32 1, !dbg !167
  store i32 3, ptr %59, align 8, !dbg !168, !tbaa !37
  store ptr %6, ptr %58, align 16, !dbg !175, !tbaa !45
  %60 = load ptr, ptr %9, align 8, !dbg !176, !tbaa !120
  %61 = icmp ult ptr %57, %60, !dbg !177
  br i1 %61, label %62, label %73, !dbg !178

62:                                               ; preds = %56
  %63 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %57, i64 0, i32 1, !dbg !179
  store ptr %57, ptr %63, align 16, !dbg !185, !tbaa !45
  %64 = load ptr, ptr %58, align 16, !dbg !186, !tbaa !45
  %65 = load ptr, ptr %64, align 8, !dbg !187, !tbaa !51
  %66 = getelementptr inbounds ptr, ptr %65, i64 3, !dbg !187
  %67 = load ptr, ptr %66, align 8, !dbg !187
  invoke void %67(ptr noundef nonnull align 8 dereferenceable(8) %64, ptr noundef nonnull %57)
          to label %71 unwind label %68, !dbg !187

68:                                               ; preds = %62
  %69 = landingpad { ptr, i32 }
          catch ptr null, !dbg !188
  %70 = extractvalue { ptr, i32 } %69, 0, !dbg !188
  call void @__clang_call_terminate(ptr %70) #22, !dbg !188
  unreachable, !dbg !188

71:                                               ; preds = %62
  %72 = getelementptr inbounds %"class.std::__1::function", ptr %57, i64 1, !dbg !189
  br label %75, !dbg !190

73:                                               ; preds = %56
  %74 = invoke noundef ptr @_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE21__push_back_slow_pathIS3_EEPS3_OT_(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 16 dereferenceable(48) %6)
          to label %75 unwind label %164, !dbg !191

75:                                               ; preds = %71, %73
  %76 = phi ptr [ %72, %71 ], [ %74, %73 ], !dbg !192
  store ptr %76, ptr %8, align 8, !dbg !193, !tbaa !28
  %77 = load ptr, ptr %58, align 16, !dbg !194, !tbaa !45
  %78 = icmp eq ptr %77, %6, !dbg !197
  br i1 %78, label %81, label %79, !dbg !198

79:                                               ; preds = %75
  %80 = icmp eq ptr %77, null, !dbg !199
  br i1 %80, label %88, label %81, !dbg !199

81:                                               ; preds = %79, %75
  %82 = phi ptr [ %6, %75 ], [ %77, %79 ]
  %83 = phi i64 [ 4, %75 ], [ 5, %79 ]
  %84 = load ptr, ptr %82, align 8, !dbg !200, !tbaa !51
  %85 = getelementptr inbounds ptr, ptr %84, i64 %83, !dbg !200
  %86 = load ptr, ptr %85, align 8, !dbg !200
  call void %86(ptr noundef nonnull align 8 dereferenceable(8) %82) #21, !dbg !200
  %87 = load ptr, ptr %8, align 8, !dbg !201, !tbaa !28
  br label %88, !dbg !204

88:                                               ; preds = %79, %81
  %89 = phi ptr [ %76, %79 ], [ %87, %81 ], !dbg !201
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %6) #21, !dbg !205
  %90 = load ptr, ptr %3, align 8, !dbg !206, !tbaa !18
  %91 = icmp eq ptr %90, %89, !dbg !208
  br i1 %91, label %110, label %92, !dbg !211

92:                                               ; preds = %88, %105
  %93 = phi i32 [ %104, %105 ], [ %0, %88 ]
  %94 = phi ptr [ %106, %105 ], [ %90, %88 ]
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2)
  store i32 %93, ptr %2, align 4, !tbaa !37
  %95 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %94, i64 0, i32 1, !dbg !212
  %96 = load ptr, ptr %95, align 16, !dbg !212, !tbaa !45
  %97 = icmp eq ptr %96, null, !dbg !215
  br i1 %97, label %98, label %100, !dbg !212

98:                                               ; preds = %92
  invoke void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #20
          to label %99 unwind label %179, !dbg !216

99:                                               ; preds = %98
  unreachable, !dbg !216

100:                                              ; preds = %92
  %101 = load ptr, ptr %96, align 8, !dbg !217, !tbaa !51
  %102 = getelementptr inbounds ptr, ptr %101, i64 6, !dbg !217
  %103 = load ptr, ptr %102, align 8, !dbg !217
  %104 = invoke noundef i32 %103(ptr noundef nonnull align 8 dereferenceable(8) %96, ptr noundef nonnull align 4 dereferenceable(4) %2)
          to label %105 unwind label %177, !dbg !217

105:                                              ; preds = %100
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2), !dbg !218
  %106 = getelementptr inbounds %"class.std::__1::function", ptr %94, i64 1, !dbg !219
  %107 = icmp eq ptr %106, %89, !dbg !208
  br i1 %107, label %108, label %92, !dbg !211, !llvm.loop !221

108:                                              ; preds = %105
  %109 = load ptr, ptr %3, align 8, !dbg !224, !tbaa !18
  br label %110, !dbg !224

110:                                              ; preds = %108, %88
  %111 = phi ptr [ %109, %108 ], [ %89, %88 ], !dbg !224
  %112 = phi i32 [ %104, %108 ], [ %0, %88 ]
  %113 = icmp eq ptr %111, null, !dbg !229
  br i1 %113, label %137, label %114, !dbg !230

114:                                              ; preds = %110
  %115 = load ptr, ptr %8, align 8, !dbg !231, !tbaa !28
  %116 = icmp eq ptr %115, %111, !dbg !236
  br i1 %116, label %135, label %117, !dbg !237

117:                                              ; preds = %114, %131
  %118 = phi ptr [ %119, %131 ], [ %115, %114 ]
  %119 = getelementptr inbounds %"class.std::__1::function", ptr %118, i64 -1, !dbg !238
  %120 = getelementptr %"class.std::__1::function", ptr %118, i64 -1, i32 0, i32 1, !dbg !239
  %121 = load ptr, ptr %120, align 16, !dbg !239, !tbaa !45
  %122 = icmp eq ptr %121, %119, !dbg !246
  br i1 %122, label %125, label %123, !dbg !247

123:                                              ; preds = %117
  %124 = icmp eq ptr %121, null, !dbg !248
  br i1 %124, label %131, label %125, !dbg !248

125:                                              ; preds = %123, %117
  %126 = phi ptr [ %119, %117 ], [ %121, %123 ]
  %127 = phi i64 [ 4, %117 ], [ 5, %123 ]
  %128 = load ptr, ptr %126, align 8, !dbg !249, !tbaa !51
  %129 = getelementptr inbounds ptr, ptr %128, i64 %127, !dbg !249
  %130 = load ptr, ptr %129, align 8, !dbg !249
  call void %130(ptr noundef nonnull align 8 dereferenceable(8) %126) #21, !dbg !249
  br label %131, !dbg !250

131:                                              ; preds = %125, %123
  %132 = icmp eq ptr %119, %111, !dbg !236
  br i1 %132, label %133, label %117, !dbg !237

133:                                              ; preds = %131
  %134 = load ptr, ptr %3, align 8, !dbg !251, !tbaa !18
  br label %135, !dbg !252

135:                                              ; preds = %133, %114
  %136 = phi ptr [ %134, %133 ], [ %111, %114 ], !dbg !251
  store ptr %111, ptr %8, align 8, !dbg !252, !tbaa !28
  call void @_ZdlPv(ptr noundef %136) #23, !dbg !253
  br label %137, !dbg !265

137:                                              ; preds = %110, %135
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #21, !dbg !266
  ret i32 %112, !dbg !266

138:                                              ; preds = %1
  %139 = landingpad { ptr, i32 }
          cleanup, !dbg !266
  %140 = load ptr, ptr %7, align 16, !dbg !267, !tbaa !45
  %141 = icmp eq ptr %140, %4, !dbg !270
  br i1 %141, label %144, label %142, !dbg !271

142:                                              ; preds = %138
  %143 = icmp eq ptr %140, null, !dbg !272
  br i1 %143, label %150, label %144, !dbg !272

144:                                              ; preds = %142, %138
  %145 = phi ptr [ %4, %138 ], [ %140, %142 ]
  %146 = phi i64 [ 4, %138 ], [ 5, %142 ]
  %147 = load ptr, ptr %145, align 8, !dbg !273, !tbaa !51
  %148 = getelementptr inbounds ptr, ptr %147, i64 %146, !dbg !273
  %149 = load ptr, ptr %148, align 8, !dbg !273
  call void %149(ptr noundef nonnull align 8 dereferenceable(8) %145) #21, !dbg !273
  br label %150, !dbg !274

150:                                              ; preds = %144, %142
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %4) #21, !dbg !97
  br label %181, !dbg !97

151:                                              ; preds = %41
  %152 = landingpad { ptr, i32 }
          cleanup, !dbg !266
  %153 = load ptr, ptr %25, align 16, !dbg !275, !tbaa !45
  %154 = icmp eq ptr %153, %5, !dbg !278
  br i1 %154, label %157, label %155, !dbg !279

155:                                              ; preds = %151
  %156 = icmp eq ptr %153, null, !dbg !280
  br i1 %156, label %163, label %157, !dbg !280

157:                                              ; preds = %155, %151
  %158 = phi ptr [ %5, %151 ], [ %153, %155 ]
  %159 = phi i64 [ 4, %151 ], [ 5, %155 ]
  %160 = load ptr, ptr %158, align 8, !dbg !281, !tbaa !51
  %161 = getelementptr inbounds ptr, ptr %160, i64 %159, !dbg !281
  %162 = load ptr, ptr %161, align 8, !dbg !281
  call void %162(ptr noundef nonnull align 8 dereferenceable(8) %158) #21, !dbg !281
  br label %163, !dbg !282

163:                                              ; preds = %157, %155
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %5) #21, !dbg !155
  br label %181, !dbg !155

164:                                              ; preds = %73
  %165 = landingpad { ptr, i32 }
          cleanup, !dbg !266
  %166 = load ptr, ptr %58, align 16, !dbg !283, !tbaa !45
  %167 = icmp eq ptr %166, %6, !dbg !286
  br i1 %167, label %170, label %168, !dbg !287

168:                                              ; preds = %164
  %169 = icmp eq ptr %166, null, !dbg !288
  br i1 %169, label %176, label %170, !dbg !288

170:                                              ; preds = %168, %164
  %171 = phi ptr [ %6, %164 ], [ %166, %168 ]
  %172 = phi i64 [ 4, %164 ], [ 5, %168 ]
  %173 = load ptr, ptr %171, align 8, !dbg !289, !tbaa !51
  %174 = getelementptr inbounds ptr, ptr %173, i64 %172, !dbg !289
  %175 = load ptr, ptr %174, align 8, !dbg !289
  call void %175(ptr noundef nonnull align 8 dereferenceable(8) %171) #21, !dbg !289
  br label %176, !dbg !290

176:                                              ; preds = %170, %168
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %6) #21, !dbg !205
  br label %181, !dbg !205

177:                                              ; preds = %100
  %178 = landingpad { ptr, i32 }
          cleanup, !dbg !266
  br label %181, !dbg !266

179:                                              ; preds = %98
  %180 = landingpad { ptr, i32 }
          cleanup, !dbg !266
  br label %181, !dbg !266

181:                                              ; preds = %177, %179, %176, %163, %150
  %182 = phi { ptr, i32 } [ %165, %176 ], [ %152, %163 ], [ %139, %150 ], [ %178, %177 ], [ %180, %179 ]
  call void @_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #21, !dbg !266
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #21, !dbg !266
  resume { ptr, i32 } %182, !dbg !266
}

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEED2B8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #3 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !227 {
  %2 = load ptr, ptr %0, align 8, !dbg !291, !tbaa !18
  %3 = icmp eq ptr %2, null, !dbg !293
  br i1 %3, label %28, label %4, !dbg !294

4:                                                ; preds = %1
  %5 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !295
  %6 = load ptr, ptr %5, align 8, !dbg !295, !tbaa !28
  %7 = icmp eq ptr %6, %2, !dbg !298
  br i1 %7, label %26, label %8, !dbg !299

8:                                                ; preds = %4, %22
  %9 = phi ptr [ %10, %22 ], [ %6, %4 ]
  %10 = getelementptr inbounds %"class.std::__1::function", ptr %9, i64 -1, !dbg !300
  %11 = getelementptr %"class.std::__1::function", ptr %9, i64 -1, i32 0, i32 1, !dbg !301
  %12 = load ptr, ptr %11, align 16, !dbg !301, !tbaa !45
  %13 = icmp eq ptr %12, %10, !dbg !306
  br i1 %13, label %16, label %14, !dbg !307

14:                                               ; preds = %8
  %15 = icmp eq ptr %12, null, !dbg !308
  br i1 %15, label %22, label %16, !dbg !308

16:                                               ; preds = %14, %8
  %17 = phi ptr [ %10, %8 ], [ %12, %14 ]
  %18 = phi i64 [ 4, %8 ], [ 5, %14 ]
  %19 = load ptr, ptr %17, align 8, !dbg !309, !tbaa !51
  %20 = getelementptr inbounds ptr, ptr %19, i64 %18, !dbg !309
  %21 = load ptr, ptr %20, align 8, !dbg !309
  tail call void %21(ptr noundef nonnull align 8 dereferenceable(8) %17) #21, !dbg !309
  br label %22, !dbg !310

22:                                               ; preds = %16, %14
  %23 = icmp eq ptr %10, %2, !dbg !298
  br i1 %23, label %24, label %8, !dbg !299

24:                                               ; preds = %22
  %25 = load ptr, ptr %0, align 8, !dbg !311, !tbaa !18
  br label %26, !dbg !312

26:                                               ; preds = %24, %4
  %27 = phi ptr [ %25, %24 ], [ %2, %4 ], !dbg !311
  store ptr %2, ptr %5, align 8, !dbg !312, !tbaa !28
  tail call void @_ZdlPv(ptr noundef %27) #23, !dbg !313
  br label %28, !dbg !319

28:                                               ; preds = %1, %26
  ret void, !dbg !320
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z14fn_bind_memberi(i32 noundef %0) local_unnamed_addr #0 !dbg !321 {
  %2 = icmp sgt i32 %0, 0, !dbg !322
  br i1 %2, label %3, label %13, !dbg !323

3:                                                ; preds = %1
  %4 = add nsw i32 %0, -1, !dbg !323
  %5 = zext nneg i32 %4 to i33, !dbg !323
  %6 = add nsw i32 %0, -2, !dbg !323
  %7 = zext i32 %6 to i33, !dbg !323
  %8 = mul i33 %5, %7, !dbg !323
  %9 = lshr i33 %8, 1, !dbg !323
  %10 = trunc i33 %9 to i32, !dbg !323
  %11 = add i32 %10, %0, !dbg !323
  %12 = add i32 %11, -1, !dbg !323
  br label %13, !dbg !324

13:                                               ; preds = %3, %1
  %14 = phi i32 [ 0, %1 ], [ %12, %3 ], !dbg !325
  ret i32 %14, !dbg !324
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z9fn_invokei(i32 noundef %0) local_unnamed_addr #0 !dbg !326 {
  %2 = shl nsw i32 %0, 1, !dbg !327
  ret i32 %2, !dbg !335
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z14fn_empty_checkRKNSt3__18functionIFvvEEE(ptr nocapture noundef nonnull readonly align 16 dereferenceable(48) %0) local_unnamed_addr #4 !dbg !336 {
  %2 = getelementptr inbounds %"class.std::__1::__function::__value_func.13", ptr %0, i64 0, i32 1, !dbg !337
  %3 = load ptr, ptr %2, align 16, !dbg !337, !tbaa !342
  %4 = icmp ne ptr %3, null, !dbg !344
  ret i1 %4, !dbg !345
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z12fn_recursivei(i32 noundef %0) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !346 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %"class.std::__1::function", align 16
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %7) #21, !dbg !347
  %8 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %7, i64 0, i32 1, !dbg !348
  %9 = ptrtoint ptr %7 to i64, !dbg !355
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %7, align 16, !dbg !356, !tbaa !51
  %10 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %7, i64 0, i32 1, !dbg !359
  store i64 %9, ptr %10, align 8, !dbg !360, !tbaa !120
  store ptr %7, ptr %8, align 16, !dbg !367, !tbaa !45
  %11 = icmp slt i32 %0, 2, !dbg !368
  br i1 %11, label %88, label %12, !dbg !381

12:                                               ; preds = %1
  %13 = icmp eq i32 %0, 2, !dbg !382
  %14 = add nsw i32 %0, -2, !dbg !390
  br i1 %13, label %15, label %16, !dbg !391

15:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6)
  store i32 %14, ptr %6, align 4, !tbaa !37
  br label %75, !dbg !392

16:                                               ; preds = %12
  %17 = icmp ult i32 %14, 2, !dbg !395
  %18 = add nsw i32 %0, -3, !dbg !403
  br i1 %17, label %19, label %20, !dbg !404

19:                                               ; preds = %16
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5)
  store i32 %18, ptr %5, align 4, !tbaa !37
  br label %60, !dbg !405

20:                                               ; preds = %16
  %21 = icmp ult i32 %18, 2, !dbg !408
  %22 = add nsw i32 %0, -4, !dbg !416
  br i1 %21, label %23, label %24, !dbg !417

23:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  store i32 %22, ptr %4, align 4, !tbaa !37
  br label %45, !dbg !418

24:                                               ; preds = %20
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  store i32 %22, ptr %3, align 4, !tbaa !37
  %25 = invoke noundef i32 @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEclEOi"(ptr noundef nonnull align 8 dereferenceable(8) %7, ptr noundef nonnull align 4 dereferenceable(4) %3)
          to label %26 unwind label %97, !dbg !421

26:                                               ; preds = %24
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !424
  %27 = load ptr, ptr %10, align 8, !dbg !425, !tbaa !426
  %28 = add nsw i32 %0, -5, !dbg !428
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2)
  store i32 %28, ptr %2, align 4, !tbaa !37
  %29 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %27, i64 0, i32 1, !dbg !429
  %30 = load ptr, ptr %29, align 16, !dbg !429, !tbaa !45
  %31 = icmp eq ptr %30, null, !dbg !432
  br i1 %31, label %32, label %34, !dbg !429

32:                                               ; preds = %39, %67, %52, %26
  invoke void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #20
          to label %33 unwind label %97, !dbg !433

33:                                               ; preds = %32
  unreachable

34:                                               ; preds = %26
  %35 = load ptr, ptr %30, align 8, !dbg !435, !tbaa !51
  %36 = getelementptr inbounds ptr, ptr %35, i64 6, !dbg !435
  %37 = load ptr, ptr %36, align 8, !dbg !435
  %38 = invoke noundef i32 %37(ptr noundef nonnull align 8 dereferenceable(8) %30, ptr noundef nonnull align 4 dereferenceable(4) %2)
          to label %39 unwind label %97, !dbg !435

39:                                               ; preds = %34
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2), !dbg !436
  %40 = add nsw i32 %38, %25, !dbg !437
  %41 = load ptr, ptr %10, align 8, !dbg !438, !tbaa !426
  %42 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %41, i64 0, i32 1
  %43 = load ptr, ptr %42, align 16, !dbg !418, !tbaa !45
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  store i32 %22, ptr %4, align 4, !tbaa !37
  %44 = icmp eq ptr %43, null, !dbg !439
  br i1 %44, label %32, label %45, !dbg !418

45:                                               ; preds = %23, %39
  %46 = phi i32 [ %18, %23 ], [ %40, %39 ]
  %47 = phi ptr [ %7, %23 ], [ %43, %39 ]
  %48 = load ptr, ptr %47, align 8, !dbg !440, !tbaa !51
  %49 = getelementptr inbounds ptr, ptr %48, i64 6, !dbg !440
  %50 = load ptr, ptr %49, align 8, !dbg !440
  %51 = invoke noundef i32 %50(ptr noundef nonnull align 8 dereferenceable(8) %47, ptr noundef nonnull align 4 dereferenceable(4) %4)
          to label %52 unwind label %97, !dbg !440

52:                                               ; preds = %45
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4), !dbg !441
  %53 = load ptr, ptr %10, align 8, !dbg !442, !tbaa !426
  %54 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %53, i64 0, i32 1
  %55 = load ptr, ptr %54, align 16, !dbg !405, !tbaa !45
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %5)
  store i32 %18, ptr %5, align 4, !tbaa !37
  %56 = icmp eq ptr %55, null, !dbg !443
  br i1 %56, label %32, label %57, !dbg !405

57:                                               ; preds = %52
  %58 = add nsw i32 %51, %46, !dbg !444
  %59 = load ptr, ptr %55, align 8, !dbg !445, !tbaa !51
  br label %60, !dbg !405

60:                                               ; preds = %57, %19
  %61 = phi ptr [ getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), %19 ], [ %59, %57 ], !dbg !445
  %62 = phi i32 [ 1, %19 ], [ %58, %57 ]
  %63 = phi ptr [ %7, %19 ], [ %55, %57 ]
  %64 = getelementptr inbounds ptr, ptr %61, i64 6, !dbg !445
  %65 = load ptr, ptr %64, align 8, !dbg !445
  %66 = invoke noundef i32 %65(ptr noundef nonnull align 8 dereferenceable(8) %63, ptr noundef nonnull align 4 dereferenceable(4) %5)
          to label %67 unwind label %97, !dbg !445

67:                                               ; preds = %60
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %5), !dbg !446
  %68 = load ptr, ptr %10, align 8, !dbg !447, !tbaa !426
  %69 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %68, i64 0, i32 1
  %70 = load ptr, ptr %69, align 16, !dbg !392, !tbaa !45
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %6)
  store i32 %14, ptr %6, align 4, !tbaa !37
  %71 = icmp eq ptr %70, null, !dbg !448
  br i1 %71, label %32, label %72, !dbg !392

72:                                               ; preds = %67
  %73 = add nsw i32 %66, %62, !dbg !449
  %74 = load ptr, ptr %70, align 8, !dbg !450, !tbaa !51
  br label %75, !dbg !392

75:                                               ; preds = %72, %15
  %76 = phi ptr [ getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), %15 ], [ %74, %72 ], !dbg !450
  %77 = phi i32 [ 1, %15 ], [ %73, %72 ]
  %78 = phi ptr [ %7, %15 ], [ %70, %72 ]
  %79 = getelementptr inbounds ptr, ptr %76, i64 6, !dbg !450
  %80 = load ptr, ptr %79, align 8, !dbg !450
  %81 = invoke noundef i32 %80(ptr noundef nonnull align 8 dereferenceable(8) %78, ptr noundef nonnull align 4 dereferenceable(4) %6)
          to label %82 unwind label %97, !dbg !450

82:                                               ; preds = %75
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %6), !dbg !451
  %83 = add nsw i32 %81, %77, !dbg !452
  %84 = load ptr, ptr %8, align 16, !dbg !453, !tbaa !45
  %85 = icmp eq ptr %84, %7, !dbg !456
  br i1 %85, label %88, label %86, !dbg !457

86:                                               ; preds = %82
  %87 = icmp eq ptr %84, null, !dbg !458
  br i1 %87, label %95, label %88, !dbg !458

88:                                               ; preds = %1, %86, %82
  %89 = phi i32 [ %83, %82 ], [ %83, %86 ], [ %0, %1 ]
  %90 = phi ptr [ %7, %82 ], [ %84, %86 ], [ %7, %1 ]
  %91 = phi i64 [ 4, %82 ], [ 5, %86 ], [ 4, %1 ]
  %92 = load ptr, ptr %90, align 8, !dbg !459, !tbaa !51
  %93 = getelementptr inbounds ptr, ptr %92, i64 %91, !dbg !459
  %94 = load ptr, ptr %93, align 8, !dbg !459
  call void %94(ptr noundef nonnull align 8 dereferenceable(8) %90) #21, !dbg !459
  br label %95, !dbg !460

95:                                               ; preds = %86, %88
  %96 = phi i32 [ %83, %86 ], [ %89, %88 ]
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %7) #21, !dbg !461
  ret i32 %96, !dbg !461

97:                                               ; preds = %32, %34, %24, %45, %60, %75
  %98 = landingpad { ptr, i32 }
          cleanup, !dbg !461
  %99 = load ptr, ptr %8, align 16, !dbg !462, !tbaa !45
  %100 = icmp eq ptr %99, %7, !dbg !465
  br i1 %100, label %103, label %101, !dbg !466

101:                                              ; preds = %97
  %102 = icmp eq ptr %99, null, !dbg !467
  br i1 %102, label %109, label %103, !dbg !467

103:                                              ; preds = %101, %97
  %104 = phi ptr [ %7, %97 ], [ %99, %101 ]
  %105 = phi i64 [ 4, %97 ], [ 5, %101 ]
  %106 = load ptr, ptr %104, align 8, !dbg !468, !tbaa !51
  %107 = getelementptr inbounds ptr, ptr %106, i64 %105, !dbg !468
  %108 = load ptr, ptr %107, align 8, !dbg !468
  call void %108(ptr noundef nonnull align 8 dereferenceable(8) %104) #21, !dbg !468
  br label %109, !dbg !469

109:                                              ; preds = %101, %103
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %7) #21, !dbg !461
  resume { ptr, i32 } %98, !dbg !461
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z9fn_mem_fnRNSt3__16vectorI5AccumNS_9allocatorIS1_EEEEi(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !470 {
  %3 = load ptr, ptr %0, align 8, !dbg !471, !tbaa !474
  %4 = getelementptr inbounds %"class.std::__1::vector.16", ptr %0, i64 0, i32 1, !dbg !478
  %5 = load ptr, ptr %4, align 8, !dbg !478, !tbaa !481
  %6 = icmp eq ptr %3, %5, !dbg !482
  br i1 %6, label %42, label %7, !dbg !487

7:                                                ; preds = %2
  %8 = ptrtoint ptr %5 to i64, !dbg !482
  %9 = ptrtoint ptr %3 to i64, !dbg !478
  %10 = add i64 %8, -4, !dbg !488
  %11 = sub i64 %10, %9, !dbg !488
  %12 = lshr i64 %11, 2, !dbg !488
  %13 = add nuw nsw i64 %12, 1, !dbg !488
  %14 = icmp ult i64 %11, 28, !dbg !488
  br i1 %14, label %31, label %15, !dbg !488

15:                                               ; preds = %7
  %16 = and i64 %13, 9223372036854775800, !dbg !488
  %17 = shl i64 %16, 2, !dbg !488
  %18 = getelementptr i8, ptr %3, i64 %17, !dbg !488
  %19 = insertelement <8 x i32> poison, i32 %1, i64 0, !dbg !488
  %20 = shufflevector <8 x i32> %19, <8 x i32> poison, <8 x i32> zeroinitializer, !dbg !488
  br label %21, !dbg !488

21:                                               ; preds = %21, %15
  %22 = phi i64 [ 0, %15 ], [ %27, %21 ]
  %23 = shl i64 %22, 2, !dbg !488
  %24 = getelementptr i8, ptr %3, i64 %23, !dbg !488
  %25 = load <8 x i32>, ptr %24, align 4, !dbg !489, !tbaa !497
  %26 = add nsw <8 x i32> %25, %20, !dbg !489
  store <8 x i32> %26, ptr %24, align 4, !dbg !489, !tbaa !497
  %27 = add nuw i64 %22, 8
  %28 = icmp eq i64 %27, %16
  br i1 %28, label %29, label %21, !llvm.loop !499

29:                                               ; preds = %21
  %30 = icmp eq i64 %13, %16, !dbg !487
  br i1 %30, label %39, label %31, !dbg !487

31:                                               ; preds = %7, %29
  %32 = phi ptr [ %3, %7 ], [ %18, %29 ]
  br label %33, !dbg !488

33:                                               ; preds = %31, %33
  %34 = phi ptr [ %37, %33 ], [ %32, %31 ]
  %35 = load i32, ptr %34, align 4, !dbg !489, !tbaa !497
  %36 = add nsw i32 %35, %1, !dbg !489
  store i32 %36, ptr %34, align 4, !dbg !489, !tbaa !497
  %37 = getelementptr inbounds %struct.Accum, ptr %34, i64 1, !dbg !503
  %38 = icmp eq ptr %37, %5, !dbg !482
  br i1 %38, label %39, label %33, !dbg !487, !llvm.loop !506

39:                                               ; preds = %33, %29
  %40 = getelementptr inbounds %struct.Accum, ptr %5, i64 -1, !dbg !507
  %41 = load i32, ptr %40, align 4, !dbg !510, !tbaa !497
  br label %42, !dbg !511

42:                                               ; preds = %2, %39
  %43 = phi i32 [ %41, %39 ], [ 0, %2 ], !dbg !511
  ret i32 %43, !dbg !512
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() local_unnamed_addr #6 comdat !dbg !513 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #21, !dbg !514
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVNSt3__117bad_function_callE, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !515, !tbaa !51
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTINSt3__117bad_function_callE, ptr nonnull @_ZNSt9exceptionD2Ev) #20, !dbg !514
  unreachable, !dbg !514
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #7

; Function Attrs: nounwind
declare void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__117bad_function_callD0Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #3 comdat align 2 !dbg !518 {
  tail call void @_ZNSt9exceptionD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) #21, !dbg !519
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !519
  ret void, !dbg !520
}

; Function Attrs: nounwind
declare noundef ptr @_ZNKSt9exception4whatEv(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #9

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #10 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #21
  tail call void @_ZSt9terminatev() #22
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr dso_local noundef ptr @_ZNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE21__push_back_slow_pathIS3_EEPS3_OT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 16 dereferenceable(48) %1) local_unnamed_addr #11 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !521 {
  %3 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 2, !dbg !522
  %4 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !525
  %5 = load ptr, ptr %4, align 8, !dbg !525, !tbaa !28
  %6 = load ptr, ptr %0, align 8, !dbg !528, !tbaa !18
  %7 = ptrtoint ptr %5 to i64, !dbg !529
  %8 = ptrtoint ptr %6 to i64, !dbg !529
  %9 = sub i64 %7, %8, !dbg !529
  %10 = sdiv exact i64 %9, 48, !dbg !529
  %11 = add nsw i64 %10, 1, !dbg !530
  %12 = icmp ugt i64 %11, 384307168202282325, !dbg !531
  br i1 %12, label %13, label %14, !dbg !534

13:                                               ; preds = %2
  tail call void @_ZNKSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #20, !dbg !535
  unreachable, !dbg !535

14:                                               ; preds = %2
  %15 = load ptr, ptr %3, align 8, !dbg !536, !tbaa !120
  %16 = ptrtoint ptr %15 to i64, !dbg !539
  %17 = sub i64 %16, %8, !dbg !539
  %18 = sdiv exact i64 %17, 48, !dbg !539
  %19 = icmp ult i64 %18, 192153584101141162, !dbg !540
  %20 = shl nuw nsw i64 %18, 1, !dbg !541
  %21 = tail call i64 @llvm.umax.i64(i64 %20, i64 %11), !dbg !541
  %22 = select i1 %19, i64 %21, i64 384307168202282325, !dbg !541
  %23 = icmp eq i64 %22, 0, !dbg !542
  br i1 %23, label %30, label %24, !dbg !546

24:                                               ; preds = %14
  %25 = icmp ugt i64 %22, 384307168202282325, !dbg !547
  br i1 %25, label %26, label %27, !dbg !553

26:                                               ; preds = %24
  tail call void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #20, !dbg !554
  unreachable, !dbg !554

27:                                               ; preds = %24
  %28 = mul nuw i64 %22, 48, !dbg !555
  %29 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %28) #24, !dbg !556
  br label %30

30:                                               ; preds = %14, %27
  %31 = phi ptr [ %29, %27 ], [ null, %14 ], !dbg !561
  %32 = getelementptr inbounds %"class.std::__1::function", ptr %31, i64 %10, !dbg !562
  %33 = getelementptr inbounds %"class.std::__1::function", ptr %31, i64 %22, !dbg !563
  %34 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %1, i64 0, i32 1, !dbg !564
  %35 = load ptr, ptr %34, align 16, !dbg !564, !tbaa !45
  %36 = icmp eq ptr %35, null, !dbg !569
  br i1 %36, label %37, label %39, !dbg !570

37:                                               ; preds = %30
  %38 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %32, i64 0, i32 1, !dbg !571
  br label %50, !dbg !571

39:                                               ; preds = %30
  %40 = icmp eq ptr %35, %1, !dbg !572
  %41 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %32, i64 0, i32 1, !dbg !573
  br i1 %40, label %42, label %49, !dbg !574

42:                                               ; preds = %39
  store ptr %32, ptr %41, align 16, !dbg !575, !tbaa !45
  %43 = load ptr, ptr %1, align 16, !dbg !576, !tbaa !51
  %44 = getelementptr inbounds ptr, ptr %43, i64 3, !dbg !576
  %45 = load ptr, ptr %44, align 8, !dbg !576
  invoke void %45(ptr noundef nonnull align 8 dereferenceable(8) %1, ptr noundef nonnull %32)
          to label %46 unwind label %52, !dbg !576

46:                                               ; preds = %42
  %47 = load ptr, ptr %4, align 8, !dbg !577, !tbaa !28
  %48 = load ptr, ptr %0, align 8, !dbg !580, !tbaa !18
  br label %55, !dbg !576

49:                                               ; preds = %39
  store ptr %35, ptr %41, align 16, !dbg !581, !tbaa !45
  br label %50

50:                                               ; preds = %49, %37
  %51 = phi ptr [ %34, %49 ], [ %38, %37 ]
  store ptr null, ptr %51, align 16, !dbg !573, !tbaa !45
  br label %55, !dbg !582

52:                                               ; preds = %42
  %53 = landingpad { ptr, i32 }
          catch ptr null, !dbg !583
  %54 = extractvalue { ptr, i32 } %53, 0, !dbg !583
  tail call void @__clang_call_terminate(ptr %54) #22, !dbg !583
  unreachable, !dbg !583

55:                                               ; preds = %46, %50
  %56 = phi ptr [ %48, %46 ], [ %6, %50 ], !dbg !580
  %57 = phi ptr [ %47, %46 ], [ %5, %50 ], !dbg !577
  %58 = getelementptr inbounds %"class.std::__1::function", ptr %32, i64 1, !dbg !584
  %59 = icmp eq ptr %57, %56, !dbg !585
  br i1 %59, label %86, label %60, !dbg !592

60:                                               ; preds = %55, %84
  %61 = phi ptr [ %63, %84 ], [ %32, %55 ]
  %62 = phi ptr [ %64, %84 ], [ %57, %55 ]
  %63 = getelementptr inbounds %"class.std::__1::function", ptr %61, i64 -1, !dbg !593
  %64 = getelementptr inbounds %"class.std::__1::function", ptr %62, i64 -1, !dbg !603
  %65 = getelementptr %"class.std::__1::function", ptr %62, i64 -1, i32 0, i32 1, !dbg !605
  %66 = load ptr, ptr %65, align 16, !dbg !605, !tbaa !45
  %67 = icmp eq ptr %66, null, !dbg !610
  br i1 %67, label %68, label %70, !dbg !611

68:                                               ; preds = %60
  %69 = getelementptr %"class.std::__1::function", ptr %61, i64 -1, i32 0, i32 1, !dbg !612
  br label %79, !dbg !612

70:                                               ; preds = %60
  %71 = icmp eq ptr %66, %64, !dbg !613
  %72 = getelementptr %"class.std::__1::function", ptr %61, i64 -1, i32 0, i32 1, !dbg !614
  br i1 %71, label %73, label %78, !dbg !615

73:                                               ; preds = %70
  store ptr %63, ptr %72, align 16, !dbg !616, !tbaa !45
  %74 = load ptr, ptr %65, align 16, !dbg !617, !tbaa !45
  %75 = load ptr, ptr %74, align 8, !dbg !618, !tbaa !51
  %76 = getelementptr inbounds ptr, ptr %75, i64 3, !dbg !618
  %77 = load ptr, ptr %76, align 8, !dbg !618
  invoke void %77(ptr noundef nonnull align 8 dereferenceable(8) %74, ptr noundef nonnull %63)
          to label %84 unwind label %81, !dbg !618

78:                                               ; preds = %70
  store ptr %66, ptr %72, align 16, !dbg !619, !tbaa !45
  br label %79

79:                                               ; preds = %78, %68
  %80 = phi ptr [ %65, %78 ], [ %69, %68 ]
  store ptr null, ptr %80, align 16, !dbg !614, !tbaa !45
  br label %84, !dbg !620

81:                                               ; preds = %73
  %82 = landingpad { ptr, i32 }
          catch ptr null, !dbg !621
  %83 = extractvalue { ptr, i32 } %82, 0, !dbg !621
  tail call void @__clang_call_terminate(ptr %83) #22, !dbg !621
  unreachable, !dbg !621

84:                                               ; preds = %79, %73
  %85 = icmp eq ptr %64, %56, !dbg !585
  br i1 %85, label %86, label %60, !dbg !592, !llvm.loop !622

86:                                               ; preds = %84, %55
  %87 = phi ptr [ %32, %55 ], [ %63, %84 ], !dbg !625
  %88 = load ptr, ptr %0, align 8, !dbg !626, !tbaa !120
  store ptr %87, ptr %0, align 8, !dbg !630, !tbaa !120
  %89 = load ptr, ptr %4, align 8, !dbg !631, !tbaa !120
  store ptr %58, ptr %4, align 8, !dbg !633, !tbaa !120
  store ptr %33, ptr %3, align 8, !dbg !634, !tbaa !120
  %90 = icmp eq ptr %89, %88, !dbg !636
  br i1 %90, label %107, label %91, !dbg !645

91:                                               ; preds = %86, %105
  %92 = phi ptr [ %93, %105 ], [ %89, %86 ]
  %93 = getelementptr inbounds %"class.std::__1::function", ptr %92, i64 -1, !dbg !646
  %94 = getelementptr %"class.std::__1::function", ptr %92, i64 -1, i32 0, i32 1, !dbg !647
  %95 = load ptr, ptr %94, align 16, !dbg !647, !tbaa !45
  %96 = icmp eq ptr %95, %93, !dbg !652
  br i1 %96, label %99, label %97, !dbg !653

97:                                               ; preds = %91
  %98 = icmp eq ptr %95, null, !dbg !654
  br i1 %98, label %105, label %99, !dbg !654

99:                                               ; preds = %97, %91
  %100 = phi ptr [ %93, %91 ], [ %95, %97 ]
  %101 = phi i64 [ 4, %91 ], [ 5, %97 ]
  %102 = load ptr, ptr %100, align 8, !dbg !655, !tbaa !51
  %103 = getelementptr inbounds ptr, ptr %102, i64 %101, !dbg !655
  %104 = load ptr, ptr %103, align 8, !dbg !655
  tail call void %104(ptr noundef nonnull align 8 dereferenceable(8) %100) #21, !dbg !655
  br label %105, !dbg !656

105:                                              ; preds = %99, %97
  %106 = icmp eq ptr %93, %88, !dbg !636
  br i1 %106, label %107, label %91, !dbg !645

107:                                              ; preds = %105, %86
  %108 = icmp eq ptr %88, null, !dbg !657
  br i1 %108, label %110, label %109, !dbg !657

109:                                              ; preds = %107
  tail call void @_ZdlPv(ptr noundef nonnull %88) #23, !dbg !658
  br label %110, !dbg !664

110:                                              ; preds = %107, %109
  ret ptr %58, !dbg !665
}

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #12 comdat align 2 !dbg !666 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str) #20, !dbg !667
  unreachable, !dbg !667
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #6 comdat personality ptr @__gxx_personality_v0 !dbg !668 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #21, !dbg !670
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !671

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #20, !dbg !670
  unreachable, !dbg !670

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !672
  tail call void @__cxa_free_exception(ptr %2) #21, !dbg !670
  resume { ptr, i32 } %5, !dbg !670
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #1 comdat align 2 !dbg !673 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !674
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !675, !tbaa !51
  ret void, !dbg !676
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #8

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #13

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #6 comdat !dbg !677 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #21, !dbg !678
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #21, !dbg !679
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #20, !dbg !678
  unreachable, !dbg !678
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #8

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #14

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #15

; Function Attrs: inlinehint mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEED0Ev"(ptr noundef nonnull align 8 dereferenceable(9) %0) unnamed_addr #16 align 2 !dbg !680 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !681
  ret void, !dbg !681
}

; Function Attrs: mustprogress uwtable
define internal noalias noundef nonnull ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #1 align 2 personality ptr @__gxx_personality_v0 !dbg !682 {
  %2 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #24, !dbg !683
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %2, align 8, !dbg !688, !tbaa !51
  ret ptr %2, !dbg !691
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define internal void @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef writeonly %1) unnamed_addr #17 align 2 personality ptr @__gxx_personality_v0 !dbg !692 {
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !693, !tbaa !51
  ret void, !dbg !696
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal void @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !697 {
  ret void, !dbg !698
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv"(ptr noundef nonnull align 8 dereferenceable(9) %0) unnamed_addr #3 align 2 personality ptr @__gxx_personality_v0 !dbg !699 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !700
  ret void, !dbg !706
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef i32 @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEEclEOi"(ptr nocapture nonnull readnone align 8 %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(4) %1) unnamed_addr #4 align 2 !dbg !707 {
  %3 = load i32, ptr %1, align 4, !dbg !708, !tbaa !37
  %4 = shl nsw i32 %3, 1, !dbg !709
  ret i32 %4, !dbg !718
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info"(ptr noundef nonnull readnone align 8 dereferenceable(9) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %1) unnamed_addr #4 align 2 !dbg !719 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !720
  %4 = load ptr, ptr %3, align 8, !dbg !720, !tbaa !724
  %5 = icmp eq ptr %4, @"_ZTSZ11fn_pipelineiE3$_0", !dbg !726
  %6 = getelementptr inbounds %"class.std::__1::__function::__func", ptr %0, i64 0, i32 1
  %7 = select i1 %5, ptr %6, ptr null, !dbg !729
  ret ptr %7, !dbg !730
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef nonnull align 8 dereferenceable(16) ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !731 {
  ret ptr @"_ZTIZ11fn_pipelineiE3$_0", !dbg !732
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEED0Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #16 comdat align 2 !dbg !733 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !734
  ret void, !dbg !734
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7__cloneEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #1 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !735 {
  %2 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %0, i64 0, i32 1, !dbg !736
  %3 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #24, !dbg !737
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @_ZTVNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE, i64 0, inrange i32 0, i64 2), ptr %3, align 8, !dbg !742, !tbaa !51
  %4 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %3, i64 0, i32 1, !dbg !745
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !746
  ret ptr %3, !dbg !753
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7__cloneEPNS0_6__baseISD_EE(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1) unnamed_addr #1 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !754 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %0, i64 0, i32 1, !dbg !755
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @_ZTVNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEE, i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !756, !tbaa !51
  %4 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %1, i64 0, i32 1, !dbg !759
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) %3, i64 16, i1 false), !dbg !760
  ret void, !dbg !766
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE7destroyEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #3 comdat align 2 !dbg !767 {
  ret void, !dbg !768
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE18destroy_deallocateEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #3 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !769 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !770
  ret void, !dbg !776
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef i32 @_ZNSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEEclEOi(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 4 dereferenceable(4) %1) unnamed_addr #1 comdat align 2 !dbg !777 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %0, i64 0, i32 1, !dbg !778
  %4 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %0, i64 0, i32 1, i32 0, i32 0, i32 0, i32 1, !dbg !779
  %5 = load ptr, ptr %3, align 8, !dbg !789, !tbaa !120
  %6 = load i32, ptr %1, align 4, !dbg !794, !tbaa !37
  %7 = load i32, ptr %4, align 8, !dbg !794, !tbaa !37
  %8 = tail call noundef i32 %5(i32 noundef %6, i32 noundef %7), !dbg !795
  ret i32 %8, !dbg !796
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden noundef ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE6targetERKSt9type_info(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(16) %1) unnamed_addr #3 comdat align 2 !dbg !797 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !798
  %4 = load ptr, ptr %3, align 8, !dbg !798, !tbaa !724
  %5 = icmp eq ptr %4, @_ZTSNSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE, !dbg !800
  %6 = getelementptr inbounds %"class.std::__1::__function::__func.64", ptr %0, i64 0, i32 1
  %7 = select i1 %5, ptr %6, ptr null, !dbg !802
  ret ptr %7, !dbg !803
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNKSt3__110__function6__funcINS_6__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEENS_9allocatorISA_EEFiiEE11target_typeEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #3 comdat align 2 !dbg !804 {
  ret ptr @_ZTINSt3__16__bindIRFiiiEJRKNS_12placeholders4__phILi1EEEiEEE, !dbg !805
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEED0Ev"(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #16 align 2 !dbg !806 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !807
  ret void, !dbg !807
}

; Function Attrs: mustprogress uwtable
define internal noalias noundef nonnull ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE7__cloneEv"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0) unnamed_addr #1 align 2 personality ptr @__gxx_personality_v0 !dbg !808 {
  %2 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %0, i64 0, i32 1, !dbg !809
  %3 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #24, !dbg !810
  %4 = load i32, ptr %2, align 8, !dbg !815, !tbaa !37
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %3, align 8, !dbg !816, !tbaa !51
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %3, i64 0, i32 1, !dbg !819
  store i32 %4, ptr %5, align 4, !dbg !820, !tbaa !37
  ret ptr %3, !dbg !827
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal void @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0, ptr nocapture noundef writeonly %1) unnamed_addr #18 align 2 personality ptr @__gxx_personality_v0 !dbg !828 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %0, i64 0, i32 1, !dbg !829
  %4 = load i32, ptr %3, align 8, !dbg !830, !tbaa !37
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !831, !tbaa !51
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %1, i64 0, i32 1, !dbg !834
  store i32 %4, ptr %5, align 4, !dbg !835, !tbaa !37
  ret void, !dbg !841
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal void @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE7destroyEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !842 {
  ret void, !dbg !843
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv"(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #3 align 2 personality ptr @__gxx_personality_v0 !dbg !844 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !845
  ret void, !dbg !851
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef i32 @"_ZNSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEEclEOi"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(4) %1) unnamed_addr #4 align 2 !dbg !852 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %0, i64 0, i32 1, !dbg !853
  %4 = load i32, ptr %3, align 8, !dbg !853, !tbaa !854
  %5 = load i32, ptr %1, align 4, !dbg !853, !tbaa !37
  %6 = sub nsw i32 %5, %4, !dbg !856
  ret i32 %6, !dbg !865
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info"(ptr noundef nonnull readnone align 8 dereferenceable(12) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %1) unnamed_addr #4 align 2 !dbg !866 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !867
  %4 = load ptr, ptr %3, align 8, !dbg !867, !tbaa !724
  %5 = icmp eq ptr %4, @"_ZTSZ11fn_pipelineiE3$_1", !dbg !869
  %6 = getelementptr inbounds %"class.std::__1::__function::__func.100", ptr %0, i64 0, i32 1
  %7 = select i1 %5, ptr %6, ptr null, !dbg !871
  ret ptr %7, !dbg !872
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef nonnull align 8 dereferenceable(16) ptr @"_ZNKSt3__110__function6__funcIZ11fn_pipelineiE3$_1NS_9allocatorIS2_EEFiiEE11target_typeEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !873 {
  ret ptr @"_ZTIZ11fn_pipelineiE3$_1", !dbg !874
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__110__function6__baseIFiiEED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #3 comdat align 2 !dbg !875 {
  ret void, !dbg !876
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEED0Ev"(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #16 align 2 !dbg !877 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !878
  ret void, !dbg !878
}

; Function Attrs: mustprogress uwtable
define internal noalias noundef nonnull ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEv"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0) unnamed_addr #1 align 2 personality ptr @__gxx_personality_v0 !dbg !879 {
  %2 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %0, i64 0, i32 1, !dbg !880
  %3 = tail call noalias noundef nonnull dereferenceable(16) ptr @_Znwm(i64 noundef 16) #24, !dbg !881
  %4 = load i64, ptr %2, align 8, !dbg !886, !tbaa !120
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %3, align 8, !dbg !887, !tbaa !51
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %3, i64 0, i32 1, !dbg !890
  store i64 %4, ptr %5, align 8, !dbg !891, !tbaa !120
  ret ptr %3, !dbg !898
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal void @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE7__cloneEPNS0_6__baseIS5_EE"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0, ptr nocapture noundef writeonly %1) unnamed_addr #18 align 2 personality ptr @__gxx_personality_v0 !dbg !899 {
  %3 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %0, i64 0, i32 1, !dbg !900
  %4 = load i64, ptr %3, align 8, !dbg !901, !tbaa !120
  store ptr getelementptr inbounds ({ [11 x ptr] }, ptr @"_ZTVNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEE", i64 0, inrange i32 0, i64 2), ptr %1, align 8, !dbg !902, !tbaa !51
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %1, i64 0, i32 1, !dbg !905
  store i64 %4, ptr %5, align 8, !dbg !906, !tbaa !120
  ret void, !dbg !912
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal void @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE7destroyEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !913 {
  ret void, !dbg !914
}

; Function Attrs: mustprogress nounwind uwtable
define internal void @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE18destroy_deallocateEv"(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #3 align 2 personality ptr @__gxx_personality_v0 !dbg !915 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #23, !dbg !916
  ret void, !dbg !922
}

; Function Attrs: mustprogress uwtable
define internal noundef i32 @"_ZNSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEEclEOi"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(4) %1) unnamed_addr #1 align 2 !dbg !377 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %0, i64 0, i32 1, !dbg !923
  %6 = load i32, ptr %1, align 4, !dbg !923, !tbaa !37
  %7 = icmp slt i32 %6, 2, !dbg !924
  br i1 %7, label %32, label %8, !dbg !929

8:                                                ; preds = %2
  %9 = load ptr, ptr %5, align 8, !dbg !930, !tbaa !426
  %10 = add nsw i32 %6, -1, !dbg !931
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %4)
  store i32 %10, ptr %4, align 4, !tbaa !37
  %11 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %9, i64 0, i32 1, !dbg !932
  %12 = load ptr, ptr %11, align 16, !dbg !932, !tbaa !45
  %13 = icmp eq ptr %12, null, !dbg !935
  br i1 %13, label %14, label %15, !dbg !932

14:                                               ; preds = %8
  tail call void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #20, !dbg !936
  unreachable, !dbg !936

15:                                               ; preds = %8
  %16 = load ptr, ptr %12, align 8, !dbg !937, !tbaa !51
  %17 = getelementptr inbounds ptr, ptr %16, i64 6, !dbg !937
  %18 = load ptr, ptr %17, align 8, !dbg !937
  %19 = call noundef i32 %18(ptr noundef nonnull align 8 dereferenceable(8) %12, ptr noundef nonnull align 4 dereferenceable(4) %4), !dbg !937
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %4), !dbg !938
  %20 = load ptr, ptr %5, align 8, !dbg !939, !tbaa !426
  %21 = add nsw i32 %6, -2, !dbg !940
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3)
  store i32 %21, ptr %3, align 4, !tbaa !37
  %22 = getelementptr inbounds %"class.std::__1::__function::__value_func", ptr %20, i64 0, i32 1, !dbg !941
  %23 = load ptr, ptr %22, align 16, !dbg !941, !tbaa !45
  %24 = icmp eq ptr %23, null, !dbg !944
  br i1 %24, label %25, label %26, !dbg !941

25:                                               ; preds = %15
  call void @_ZNSt3__125__throw_bad_function_callB8ne180100Ev() #20, !dbg !945
  unreachable, !dbg !945

26:                                               ; preds = %15
  %27 = load ptr, ptr %23, align 8, !dbg !946, !tbaa !51
  %28 = getelementptr inbounds ptr, ptr %27, i64 6, !dbg !946
  %29 = load ptr, ptr %28, align 8, !dbg !946
  %30 = call noundef i32 %29(ptr noundef nonnull align 8 dereferenceable(8) %23, ptr noundef nonnull align 4 dereferenceable(4) %3), !dbg !946
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !947
  %31 = add nsw i32 %30, %19, !dbg !948
  br label %32, !dbg !929

32:                                               ; preds = %2, %26
  %33 = phi i32 [ %31, %26 ], [ %6, %2 ], !dbg !929
  ret i32 %33, !dbg !949
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal noundef ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE6targetERKSt9type_info"(ptr noundef nonnull readnone align 8 dereferenceable(16) %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %1) unnamed_addr #4 align 2 !dbg !950 {
  %3 = getelementptr inbounds %"class.std::type_info", ptr %1, i64 0, i32 1, !dbg !951
  %4 = load ptr, ptr %3, align 8, !dbg !951, !tbaa !724
  %5 = icmp eq ptr %4, @"_ZTSZ12fn_recursiveiE3$_0", !dbg !953
  %6 = getelementptr inbounds %"class.std::__1::__function::__func.138", ptr %0, i64 0, i32 1
  %7 = select i1 %5, ptr %6, ptr null, !dbg !955
  ret ptr %7, !dbg !956
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef nonnull align 8 dereferenceable(16) ptr @"_ZNKSt3__110__function6__funcIZ12fn_recursiveiE3$_0NS_9allocatorIS2_EEFiiEE11target_typeEv"(ptr nocapture nonnull readnone align 8 %0) unnamed_addr #0 align 2 !dbg !957 {
  ret ptr @"_ZTIZ12fn_recursiveiE3$_0", !dbg !958
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #19

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #8 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { inlinehint mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #14 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #15 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #17 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #18 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #19 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #20 = { noreturn }
attributes #21 = { nounwind }
attributes #22 = { noreturn nounwind }
attributes #23 = { builtin nounwind }
attributes #24 = { builtin allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s17_function_bind.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "fn_add", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 4, column: 37, scope: !8)
!12 = !DILocation(line: 4, column: 28, scope: !8)
!13 = distinct !DISubprogram(name: "fn_apply_all", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DILocation(line: 1375, column: 28, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "begin", scope: !16, file: !16, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!16 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!17 = distinct !DILocation(line: 12, column: 22, scope: !13)
!18 = !{!19, !20, i64 0}
!19 = !{!"_ZTSNSt3__16vectorINS_8functionIFiiEEENS_9allocatorIS3_EEEE", !20, i64 0, !20, i64 8, !23, i64 16}
!20 = !{!"any pointer", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !{!"_ZTSNSt3__117__compressed_pairIPNS_8functionIFiiEEENS_9allocatorIS3_EEEE", !24, i64 0}
!24 = !{!"_ZTSNSt3__122__compressed_pair_elemIPNS_8functionIFiiEEELi0ELb0EEE", !20, i64 0}
!25 = !DILocation(line: 1387, column: 28, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "end", scope: !16, file: !16, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = distinct !DILocation(line: 12, column: 22, scope: !13)
!28 = !{!19, !20, i64 8}
!29 = !DILocation(line: 109, column: 21, scope: !30, inlinedAt: !32)
!30 = distinct !DISubprogram(name: "operator==<const std::__1::function<int (int)> *>", scope: !31, file: !31, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!32 = distinct !DILocation(line: 133, column: 16, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "operator!=<const std::__1::function<int (int)> *>", scope: !31, file: !31, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!34 = distinct !DILocation(line: 12, column: 22, scope: !13)
!35 = !DILocation(line: 12, column: 22, scope: !13)
!36 = !DILocation(line: 13, column: 3, scope: !13)
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !21, i64 0}
!39 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !42)
!40 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 425, type: !9, scopeLine: 425, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!41 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/function.h", directory: "")
!42 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !44)
!43 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 980, type: !9, scopeLine: 980, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = distinct !DILocation(line: 12, column: 32, scope: !13)
!45 = !{!46, !20, i64 32}
!46 = !{!"_ZTSNSt3__110__function12__value_funcIFiiEEE", !47, i64 0, !20, i64 32}
!47 = !{!"_ZTSNSt3__115aligned_storageILm24ELm16EE4typeE", !21, i64 0}
!48 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !42)
!49 = !DILocation(line: 427, column: 7, scope: !40, inlinedAt: !42)
!50 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !42)
!51 = !{!52, !52, i64 0}
!52 = !{!"vtable pointer", !22, i64 0}
!53 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !44)
!54 = !DILocation(line: 53, column: 5, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "operator++", scope: !31, file: !31, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = distinct !DILocation(line: 12, column: 22, scope: !13)
!57 = distinct !{!57, !58, !59}
!58 = !DILocation(line: 12, column: 3, scope: !13)
!59 = !DILocation(line: 12, column: 35, scope: !13)
!60 = distinct !DISubprogram(name: "fn_pipeline", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = !DILocation(line: 17, column: 3, scope: !60)
!62 = !DILocation(line: 727, column: 11, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "vector", scope: !16, file: !16, line: 415, type: !9, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 17, column: 40, scope: !60)
!65 = !DILocation(line: 18, column: 16, scope: !60)
!66 = !DILocation(line: 350, column: 70, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "__value_func<(lambda at s17_function_bind.cpp:18:16), std::__1::allocator<(lambda at s17_function_bind.cpp:18:16)> >", scope: !41, file: !41, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = distinct !DILocation(line: 370, column: 60, scope: !69, inlinedAt: !70)
!69 = distinct !DISubprogram(name: "__value_func<(lambda at s17_function_bind.cpp:18:16), 0>", scope: !41, file: !41, line: 370, type: !9, scopeLine: 370, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = distinct !DILocation(line: 938, column: 50, scope: !71, inlinedAt: !72)
!71 = distinct !DISubprogram(name: "function<(lambda at s17_function_bind.cpp:18:16), void>", scope: !41, file: !41, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = distinct !DILocation(line: 18, column: 16, scope: !60)
!73 = !DILocation(line: 266, column: 105, scope: !74, inlinedAt: !75)
!74 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 266, type: !9, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!75 = distinct !DILocation(line: 359, column: 39, scope: !67, inlinedAt: !68)
!76 = !DILocation(line: 359, column: 14, scope: !67, inlinedAt: !68)
!77 = !DILocation(line: 1474, column: 25, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "push_back", scope: !16, file: !16, line: 1473, type: !9, scopeLine: 1473, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = distinct !DILocation(line: 18, column: 6, scope: !60)
!80 = !DILocation(line: 913, column: 18, scope: !81, inlinedAt: !82)
!81 = distinct !DISubprogram(name: "__end_cap", scope: !16, file: !16, line: 912, type: !9, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!82 = distinct !DILocation(line: 1475, column: 21, scope: !78, inlinedAt: !79)
!83 = !DILocation(line: 1479, column: 13, scope: !78, inlinedAt: !79)
!84 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !86)
!85 = distinct !DISubprogram(name: "~__value_func", scope: !41, file: !41, line: 394, type: !9, scopeLine: 394, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !88)
!87 = distinct !DISubprogram(name: "~function", scope: !41, file: !41, line: 972, type: !9, scopeLine: 972, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = distinct !DILocation(line: 18, column: 3, scope: !60)
!89 = !DILocation(line: 1481, column: 16, scope: !78, inlinedAt: !79)
!90 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !86)
!91 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !86)
!92 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !86)
!93 = !DILocation(line: 0, scope: !85, inlinedAt: !86)
!94 = !DILocation(line: 1474, column: 25, scope: !78, inlinedAt: !95)
!95 = distinct !DILocation(line: 19, column: 6, scope: !60)
!96 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !86)
!97 = !DILocation(line: 18, column: 3, scope: !60)
!98 = !DILocation(line: 19, column: 16, scope: !60)
!99 = !DILocation(line: 350, column: 70, scope: !100, inlinedAt: !101)
!100 = distinct !DISubprogram(name: "__value_func<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int>, std::__1::allocator<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> > >", scope: !41, file: !41, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = distinct !DILocation(line: 370, column: 60, scope: !102, inlinedAt: !103)
!102 = distinct !DISubprogram(name: "__value_func<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int>, 0>", scope: !41, file: !41, line: 370, type: !9, scopeLine: 370, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!103 = distinct !DILocation(line: 938, column: 50, scope: !104, inlinedAt: !105)
!104 = distinct !DISubprogram(name: "function<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int>, void>", scope: !41, file: !41, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!105 = distinct !DILocation(line: 19, column: 16, scope: !60)
!106 = !DILocation(line: 266, column: 105, scope: !107, inlinedAt: !108)
!107 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 266, type: !9, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = distinct !DILocation(line: 359, column: 39, scope: !100, inlinedAt: !101)
!109 = !DILocation(line: 266, column: 68, scope: !107, inlinedAt: !108)
!110 = !DILocation(line: 60, column: 9, scope: !111, inlinedAt: !113)
!111 = distinct !DISubprogram(name: "__compressed_pair_elem<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &&, 0UL>", scope: !112, file: !112, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!112 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/compressed_pair.h", directory: "")
!113 = distinct !DILocation(line: 125, column: 9, scope: !114, inlinedAt: !115)
!114 = distinct !DISubprogram(name: "__compressed_pair<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &&, std::__1::allocator<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> > &&>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!115 = distinct !DILocation(line: 165, column: 9, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 164, type: !9, scopeLine: 165, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 266, column: 68, scope: !107, inlinedAt: !108)
!118 = !DILocation(line: 359, column: 14, scope: !100, inlinedAt: !101)
!119 = !DILocation(line: 1475, column: 21, scope: !78, inlinedAt: !95)
!120 = !{!20, !20, i64 0}
!121 = !DILocation(line: 1475, column: 13, scope: !78, inlinedAt: !95)
!122 = !DILocation(line: 1475, column: 7, scope: !78, inlinedAt: !95)
!123 = !DILocation(line: 0, scope: !124, inlinedAt: !125)
!124 = distinct !DISubprogram(name: "__value_func", scope: !41, file: !41, line: 382, type: !9, scopeLine: 382, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!125 = distinct !DILocation(line: 928, column: 67, scope: !126, inlinedAt: !127)
!126 = distinct !DISubprogram(name: "function", scope: !41, file: !41, line: 928, type: !9, scopeLine: 928, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!127 = distinct !DILocation(line: 173, column: 24, scope: !128, inlinedAt: !130)
!128 = distinct !DISubprogram(name: "construct<std::__1::function<int (int)>, std::__1::function<int (int)> >", scope: !129, file: !129, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!129 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!130 = distinct !DILocation(line: 296, column: 9, scope: !131, inlinedAt: !133)
!131 = distinct !DISubprogram(name: "construct<std::__1::function<int (int)>, std::__1::function<int (int)>, void>", scope: !132, file: !132, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!132 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!133 = distinct !DILocation(line: 902, column: 5, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "__construct_one_at_end<std::__1::function<int (int)> >", scope: !16, file: !16, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!135 = distinct !DILocation(line: 1476, column: 5, scope: !78, inlinedAt: !95)
!136 = !DILocation(line: 386, column: 12, scope: !124, inlinedAt: !125)
!137 = !DILocation(line: 387, column: 11, scope: !124, inlinedAt: !125)
!138 = !DILocation(line: 387, column: 17, scope: !124, inlinedAt: !125)
!139 = !DILocation(line: 386, column: 14, scope: !124, inlinedAt: !125)
!140 = !DILocation(line: 903, column: 5, scope: !134, inlinedAt: !135)
!141 = !DILocation(line: 1478, column: 3, scope: !78, inlinedAt: !95)
!142 = !DILocation(line: 1479, column: 13, scope: !78, inlinedAt: !95)
!143 = !DILocation(line: 0, scope: !78, inlinedAt: !95)
!144 = !DILocation(line: 1481, column: 16, scope: !78, inlinedAt: !95)
!145 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !146)
!146 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !147)
!147 = distinct !DILocation(line: 19, column: 3, scope: !60)
!148 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !146)
!149 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !146)
!150 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !146)
!151 = !DILocation(line: 0, scope: !85, inlinedAt: !146)
!152 = !DILocation(line: 1474, column: 25, scope: !78, inlinedAt: !153)
!153 = distinct !DILocation(line: 20, column: 6, scope: !60)
!154 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !146)
!155 = !DILocation(line: 19, column: 3, scope: !60)
!156 = !DILocation(line: 20, column: 16, scope: !60)
!157 = !DILocation(line: 350, column: 70, scope: !158, inlinedAt: !159)
!158 = distinct !DISubprogram(name: "__value_func<(lambda at s17_function_bind.cpp:20:16), std::__1::allocator<(lambda at s17_function_bind.cpp:20:16)> >", scope: !41, file: !41, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!159 = distinct !DILocation(line: 370, column: 60, scope: !160, inlinedAt: !161)
!160 = distinct !DISubprogram(name: "__value_func<(lambda at s17_function_bind.cpp:20:16), 0>", scope: !41, file: !41, line: 370, type: !9, scopeLine: 370, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!161 = distinct !DILocation(line: 938, column: 50, scope: !162, inlinedAt: !163)
!162 = distinct !DISubprogram(name: "function<(lambda at s17_function_bind.cpp:20:16), void>", scope: !41, file: !41, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!163 = distinct !DILocation(line: 20, column: 16, scope: !60)
!164 = !DILocation(line: 266, column: 105, scope: !165, inlinedAt: !166)
!165 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 266, type: !9, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!166 = distinct !DILocation(line: 359, column: 39, scope: !158, inlinedAt: !159)
!167 = !DILocation(line: 266, column: 68, scope: !165, inlinedAt: !166)
!168 = !DILocation(line: 60, column: 9, scope: !169, inlinedAt: !170)
!169 = distinct !DISubprogram(name: "__compressed_pair_elem<(lambda at s17_function_bind.cpp:20:16) &&, 0UL>", scope: !112, file: !112, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!170 = distinct !DILocation(line: 125, column: 9, scope: !171, inlinedAt: !172)
!171 = distinct !DISubprogram(name: "__compressed_pair<(lambda at s17_function_bind.cpp:20:16) &&, std::__1::allocator<(lambda at s17_function_bind.cpp:20:16)> &&>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!172 = distinct !DILocation(line: 165, column: 9, scope: !173, inlinedAt: !174)
!173 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 164, type: !9, scopeLine: 165, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!174 = distinct !DILocation(line: 266, column: 68, scope: !165, inlinedAt: !166)
!175 = !DILocation(line: 359, column: 14, scope: !158, inlinedAt: !159)
!176 = !DILocation(line: 1475, column: 21, scope: !78, inlinedAt: !153)
!177 = !DILocation(line: 1475, column: 13, scope: !78, inlinedAt: !153)
!178 = !DILocation(line: 1475, column: 7, scope: !78, inlinedAt: !153)
!179 = !DILocation(line: 0, scope: !124, inlinedAt: !180)
!180 = distinct !DILocation(line: 928, column: 67, scope: !126, inlinedAt: !181)
!181 = distinct !DILocation(line: 173, column: 24, scope: !128, inlinedAt: !182)
!182 = distinct !DILocation(line: 296, column: 9, scope: !131, inlinedAt: !183)
!183 = distinct !DILocation(line: 902, column: 5, scope: !134, inlinedAt: !184)
!184 = distinct !DILocation(line: 1476, column: 5, scope: !78, inlinedAt: !153)
!185 = !DILocation(line: 386, column: 12, scope: !124, inlinedAt: !180)
!186 = !DILocation(line: 387, column: 11, scope: !124, inlinedAt: !180)
!187 = !DILocation(line: 387, column: 17, scope: !124, inlinedAt: !180)
!188 = !DILocation(line: 386, column: 14, scope: !124, inlinedAt: !180)
!189 = !DILocation(line: 903, column: 5, scope: !134, inlinedAt: !184)
!190 = !DILocation(line: 1478, column: 3, scope: !78, inlinedAt: !153)
!191 = !DILocation(line: 1479, column: 13, scope: !78, inlinedAt: !153)
!192 = !DILocation(line: 0, scope: !78, inlinedAt: !153)
!193 = !DILocation(line: 1481, column: 16, scope: !78, inlinedAt: !153)
!194 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !195)
!195 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !196)
!196 = distinct !DILocation(line: 20, column: 3, scope: !60)
!197 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !195)
!198 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !195)
!199 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !195)
!200 = !DILocation(line: 0, scope: !85, inlinedAt: !195)
!201 = !DILocation(line: 1387, column: 28, scope: !26, inlinedAt: !202)
!202 = distinct !DILocation(line: 12, column: 22, scope: !13, inlinedAt: !203)
!203 = distinct !DILocation(line: 21, column: 10, scope: !60)
!204 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !195)
!205 = !DILocation(line: 20, column: 3, scope: !60)
!206 = !DILocation(line: 1375, column: 28, scope: !15, inlinedAt: !207)
!207 = distinct !DILocation(line: 12, column: 22, scope: !13, inlinedAt: !203)
!208 = !DILocation(line: 109, column: 21, scope: !30, inlinedAt: !209)
!209 = distinct !DILocation(line: 133, column: 16, scope: !33, inlinedAt: !210)
!210 = distinct !DILocation(line: 12, column: 22, scope: !13, inlinedAt: !203)
!211 = !DILocation(line: 12, column: 22, scope: !13, inlinedAt: !203)
!212 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !213)
!213 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !214)
!214 = distinct !DILocation(line: 12, column: 32, scope: !13, inlinedAt: !203)
!215 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !213)
!216 = !DILocation(line: 427, column: 7, scope: !40, inlinedAt: !213)
!217 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !213)
!218 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !214)
!219 = !DILocation(line: 53, column: 5, scope: !55, inlinedAt: !220)
!220 = distinct !DILocation(line: 12, column: 22, scope: !13, inlinedAt: !203)
!221 = distinct !{!221, !222, !223}
!222 = !DILocation(line: 12, column: 3, scope: !13, inlinedAt: !203)
!223 = !DILocation(line: 12, column: 35, scope: !13, inlinedAt: !203)
!224 = !DILocation(line: 489, column: 18, scope: !225, inlinedAt: !226)
!225 = distinct !DISubprogram(name: "operator()", scope: !16, file: !16, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!226 = distinct !DILocation(line: 501, column: 67, scope: !227, inlinedAt: !228)
!227 = distinct !DISubprogram(name: "~vector", scope: !16, file: !16, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!228 = distinct !DILocation(line: 22, column: 1, scope: !60)
!229 = !DILocation(line: 489, column: 27, scope: !225, inlinedAt: !226)
!230 = !DILocation(line: 489, column: 11, scope: !225, inlinedAt: !226)
!231 = !DILocation(line: 924, column: 38, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !16, file: !16, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 920, column: 5, scope: !234, inlinedAt: !235)
!234 = distinct !DISubprogram(name: "__clear", scope: !16, file: !16, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!235 = distinct !DILocation(line: 490, column: 16, scope: !225, inlinedAt: !226)
!236 = !DILocation(line: 925, column: 23, scope: !232, inlinedAt: !233)
!237 = !DILocation(line: 925, column: 5, scope: !232, inlinedAt: !233)
!238 = !DILocation(line: 926, column: 60, scope: !232, inlinedAt: !233)
!239 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !240)
!240 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !241)
!241 = distinct !DILocation(line: 176, column: 87, scope: !242, inlinedAt: !243)
!242 = distinct !DISubprogram(name: "destroy", scope: !129, file: !129, line: 176, type: !9, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!243 = distinct !DILocation(line: 311, column: 9, scope: !244, inlinedAt: !245)
!244 = distinct !DISubprogram(name: "destroy<std::__1::function<int (int)>, void>", scope: !132, file: !132, line: 309, type: !9, scopeLine: 309, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!245 = distinct !DILocation(line: 926, column: 7, scope: !232, inlinedAt: !233)
!246 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !240)
!247 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !240)
!248 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !240)
!249 = !DILocation(line: 0, scope: !85, inlinedAt: !240)
!250 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !240)
!251 = !DILocation(line: 492, column: 61, scope: !225, inlinedAt: !226)
!252 = !DILocation(line: 927, column: 18, scope: !232, inlinedAt: !233)
!253 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !256)
!254 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !255, file: !255, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!255 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!256 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !258)
!257 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !255, file: !255, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!258 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !260)
!259 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !255, file: !255, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!260 = distinct !DILocation(line: 139, column: 7, scope: !261, inlinedAt: !262)
!261 = distinct !DISubprogram(name: "deallocate", scope: !129, file: !129, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!262 = distinct !DILocation(line: 289, column: 9, scope: !263, inlinedAt: !264)
!263 = distinct !DISubprogram(name: "deallocate", scope: !132, file: !132, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!264 = distinct !DILocation(line: 492, column: 9, scope: !225, inlinedAt: !226)
!265 = !DILocation(line: 493, column: 7, scope: !225, inlinedAt: !226)
!266 = !DILocation(line: 22, column: 1, scope: !60)
!267 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !268)
!268 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !269)
!269 = distinct !DILocation(line: 18, column: 3, scope: !60)
!270 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !268)
!271 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !268)
!272 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !268)
!273 = !DILocation(line: 0, scope: !85, inlinedAt: !268)
!274 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !268)
!275 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !276)
!276 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !277)
!277 = distinct !DILocation(line: 19, column: 3, scope: !60)
!278 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !276)
!279 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !276)
!280 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !276)
!281 = !DILocation(line: 0, scope: !85, inlinedAt: !276)
!282 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !276)
!283 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !284)
!284 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !285)
!285 = distinct !DILocation(line: 20, column: 3, scope: !60)
!286 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !284)
!287 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !284)
!288 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !284)
!289 = !DILocation(line: 0, scope: !85, inlinedAt: !284)
!290 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !284)
!291 = !DILocation(line: 489, column: 18, scope: !225, inlinedAt: !292)
!292 = distinct !DILocation(line: 501, column: 67, scope: !227)
!293 = !DILocation(line: 489, column: 27, scope: !225, inlinedAt: !292)
!294 = !DILocation(line: 489, column: 11, scope: !225, inlinedAt: !292)
!295 = !DILocation(line: 924, column: 38, scope: !232, inlinedAt: !296)
!296 = distinct !DILocation(line: 920, column: 5, scope: !234, inlinedAt: !297)
!297 = distinct !DILocation(line: 490, column: 16, scope: !225, inlinedAt: !292)
!298 = !DILocation(line: 925, column: 23, scope: !232, inlinedAt: !296)
!299 = !DILocation(line: 925, column: 5, scope: !232, inlinedAt: !296)
!300 = !DILocation(line: 926, column: 60, scope: !232, inlinedAt: !296)
!301 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !302)
!302 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !303)
!303 = distinct !DILocation(line: 176, column: 87, scope: !242, inlinedAt: !304)
!304 = distinct !DILocation(line: 311, column: 9, scope: !244, inlinedAt: !305)
!305 = distinct !DILocation(line: 926, column: 7, scope: !232, inlinedAt: !296)
!306 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !302)
!307 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !302)
!308 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !302)
!309 = !DILocation(line: 0, scope: !85, inlinedAt: !302)
!310 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !302)
!311 = !DILocation(line: 492, column: 61, scope: !225, inlinedAt: !292)
!312 = !DILocation(line: 927, column: 18, scope: !232, inlinedAt: !296)
!313 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !314)
!314 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !315)
!315 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !316)
!316 = distinct !DILocation(line: 139, column: 7, scope: !261, inlinedAt: !317)
!317 = distinct !DILocation(line: 289, column: 9, scope: !263, inlinedAt: !318)
!318 = distinct !DILocation(line: 492, column: 9, scope: !225, inlinedAt: !292)
!319 = !DILocation(line: 493, column: 7, scope: !225, inlinedAt: !292)
!320 = !DILocation(line: 501, column: 95, scope: !227)
!321 = distinct !DISubprogram(name: "fn_bind_member", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!322 = !DILocation(line: 27, column: 21, scope: !321)
!323 = !DILocation(line: 27, column: 3, scope: !321)
!324 = !DILocation(line: 28, column: 3, scope: !321)
!325 = !DILocation(line: 28, column: 12, scope: !321)
!326 = distinct !DISubprogram(name: "fn_invoke", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!327 = !DILocation(line: 4, column: 37, scope: !8, inlinedAt: !328)
!328 = distinct !DILocation(line: 344, column: 25, scope: !329, inlinedAt: !331)
!329 = distinct !DISubprogram(name: "__invoke<int (&)(int, int), int &, int &>", scope: !330, file: !330, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!330 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!331 = distinct !DILocation(line: 28, column: 10, scope: !332, inlinedAt: !334)
!332 = distinct !DISubprogram(name: "invoke<int (&)(int, int), int &, int &>", scope: !333, file: !333, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!333 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/invoke.h", directory: "")
!334 = distinct !DILocation(line: 34, column: 10, scope: !326)
!335 = !DILocation(line: 34, column: 3, scope: !326)
!336 = distinct !DISubprogram(name: "fn_empty_check", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!337 = !DILocation(line: 463, column: 75, scope: !338, inlinedAt: !339)
!338 = distinct !DISubprogram(name: "operator bool", scope: !41, file: !41, line: 463, type: !9, scopeLine: 463, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!339 = distinct !DILocation(line: 886, column: 93, scope: !340, inlinedAt: !341)
!340 = distinct !DISubprogram(name: "operator bool", scope: !41, file: !41, line: 886, type: !9, scopeLine: 886, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!341 = distinct !DILocation(line: 37, column: 80, scope: !336)
!342 = !{!343, !20, i64 32}
!343 = !{!"_ZTSNSt3__110__function12__value_funcIFvvEEE", !47, i64 0, !20, i64 32}
!344 = !DILocation(line: 463, column: 80, scope: !338, inlinedAt: !339)
!345 = !DILocation(line: 37, column: 55, scope: !336)
!346 = distinct !DISubprogram(name: "fn_recursive", scope: !1, file: !1, line: 39, type: !9, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!347 = !DILocation(line: 40, column: 3, scope: !346)
!348 = !DILocation(line: 350, column: 70, scope: !349, inlinedAt: !350)
!349 = distinct !DISubprogram(name: "__value_func<(lambda at s17_function_bind.cpp:40:33), std::__1::allocator<(lambda at s17_function_bind.cpp:40:33)> >", scope: !41, file: !41, line: 350, type: !9, scopeLine: 350, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!350 = distinct !DILocation(line: 370, column: 60, scope: !351, inlinedAt: !352)
!351 = distinct !DISubprogram(name: "__value_func<(lambda at s17_function_bind.cpp:40:33), 0>", scope: !41, file: !41, line: 370, type: !9, scopeLine: 370, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!352 = distinct !DILocation(line: 938, column: 50, scope: !353, inlinedAt: !354)
!353 = distinct !DISubprogram(name: "function<(lambda at s17_function_bind.cpp:40:33), void>", scope: !41, file: !41, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!354 = distinct !DILocation(line: 40, column: 33, scope: !346)
!355 = !DILocation(line: 359, column: 39, scope: !349, inlinedAt: !350)
!356 = !DILocation(line: 266, column: 105, scope: !357, inlinedAt: !358)
!357 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 266, type: !9, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!358 = distinct !DILocation(line: 359, column: 39, scope: !349, inlinedAt: !350)
!359 = !DILocation(line: 266, column: 68, scope: !357, inlinedAt: !358)
!360 = !DILocation(line: 60, column: 9, scope: !361, inlinedAt: !362)
!361 = distinct !DISubprogram(name: "__compressed_pair_elem<(lambda at s17_function_bind.cpp:40:33) &&, 0UL>", scope: !112, file: !112, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!362 = distinct !DILocation(line: 125, column: 9, scope: !363, inlinedAt: !364)
!363 = distinct !DISubprogram(name: "__compressed_pair<(lambda at s17_function_bind.cpp:40:33) &&, std::__1::allocator<(lambda at s17_function_bind.cpp:40:33)> &&>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!364 = distinct !DILocation(line: 165, column: 9, scope: !365, inlinedAt: !366)
!365 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 164, type: !9, scopeLine: 165, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!366 = distinct !DILocation(line: 266, column: 68, scope: !357, inlinedAt: !358)
!367 = !DILocation(line: 359, column: 14, scope: !349, inlinedAt: !350)
!368 = !DILocation(line: 40, column: 58, scope: !369, inlinedAt: !370)
!369 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!370 = distinct !DILocation(line: 344, column: 25, scope: !371, inlinedAt: !372)
!371 = distinct !DISubprogram(name: "__invoke<(lambda at s17_function_bind.cpp:40:33) &, int>", scope: !330, file: !330, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!372 = distinct !DILocation(line: 411, column: 12, scope: !373, inlinedAt: !374)
!373 = distinct !DISubprogram(name: "__call<(lambda at s17_function_bind.cpp:40:33) &, int>", scope: !330, file: !330, line: 410, type: !9, scopeLine: 410, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!374 = distinct !DILocation(line: 169, column: 12, scope: !375, inlinedAt: !376)
!375 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!376 = distinct !DILocation(line: 311, column: 10, scope: !377, inlinedAt: !378)
!377 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 310, type: !9, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!378 = distinct !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !379)
!379 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !380)
!380 = distinct !DILocation(line: 41, column: 10, scope: !346)
!381 = !DILocation(line: 40, column: 56, scope: !369, inlinedAt: !370)
!382 = !DILocation(line: 40, column: 58, scope: !369, inlinedAt: !383)
!383 = distinct !DILocation(line: 344, column: 25, scope: !371, inlinedAt: !384)
!384 = distinct !DILocation(line: 411, column: 12, scope: !373, inlinedAt: !385)
!385 = distinct !DILocation(line: 169, column: 12, scope: !375, inlinedAt: !386)
!386 = distinct !DILocation(line: 311, column: 10, scope: !377, inlinedAt: !387)
!387 = distinct !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !388)
!388 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !389)
!389 = distinct !DILocation(line: 40, column: 68, scope: !369, inlinedAt: !370)
!390 = !DILocation(line: 40, scope: !369, inlinedAt: !370)
!391 = !DILocation(line: 40, column: 56, scope: !369, inlinedAt: !383)
!392 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !393)
!393 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !394)
!394 = distinct !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !370)
!395 = !DILocation(line: 40, column: 58, scope: !369, inlinedAt: !396)
!396 = distinct !DILocation(line: 344, column: 25, scope: !371, inlinedAt: !397)
!397 = distinct !DILocation(line: 411, column: 12, scope: !373, inlinedAt: !398)
!398 = distinct !DILocation(line: 169, column: 12, scope: !375, inlinedAt: !399)
!399 = distinct !DILocation(line: 311, column: 10, scope: !377, inlinedAt: !400)
!400 = distinct !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !401)
!401 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !402)
!402 = distinct !DILocation(line: 40, column: 68, scope: !369, inlinedAt: !383)
!403 = !DILocation(line: 40, scope: !369, inlinedAt: !383)
!404 = !DILocation(line: 40, column: 56, scope: !369, inlinedAt: !396)
!405 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !406)
!406 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !407)
!407 = distinct !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !383)
!408 = !DILocation(line: 40, column: 58, scope: !369, inlinedAt: !409)
!409 = distinct !DILocation(line: 344, column: 25, scope: !371, inlinedAt: !410)
!410 = distinct !DILocation(line: 411, column: 12, scope: !373, inlinedAt: !411)
!411 = distinct !DILocation(line: 169, column: 12, scope: !375, inlinedAt: !412)
!412 = distinct !DILocation(line: 311, column: 10, scope: !377, inlinedAt: !413)
!413 = distinct !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !414)
!414 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !415)
!415 = distinct !DILocation(line: 40, column: 68, scope: !369, inlinedAt: !396)
!416 = !DILocation(line: 40, scope: !369, inlinedAt: !396)
!417 = !DILocation(line: 40, column: 56, scope: !369, inlinedAt: !409)
!418 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !419)
!419 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !420)
!420 = distinct !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !396)
!421 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !422)
!422 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !423)
!423 = distinct !DILocation(line: 40, column: 68, scope: !369, inlinedAt: !409)
!424 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !423)
!425 = !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !409)
!426 = !{!427, !20, i64 0}
!427 = !{!"_ZTSZ12fn_recursiveiE3$_0", !20, i64 0}
!428 = !DILocation(line: 40, column: 87, scope: !369, inlinedAt: !409)
!429 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !430)
!430 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !431)
!431 = distinct !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !409)
!432 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !430)
!433 = !DILocation(line: 0, scope: !40, inlinedAt: !434)
!434 = !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !390)
!435 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !430)
!436 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !431)
!437 = !DILocation(line: 40, column: 79, scope: !369, inlinedAt: !409)
!438 = !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !396)
!439 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !419)
!440 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !419)
!441 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !420)
!442 = !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !383)
!443 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !406)
!444 = !DILocation(line: 40, column: 79, scope: !369, inlinedAt: !396)
!445 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !406)
!446 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !407)
!447 = !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !370)
!448 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !393)
!449 = !DILocation(line: 40, column: 79, scope: !369, inlinedAt: !383)
!450 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !393)
!451 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !394)
!452 = !DILocation(line: 40, column: 79, scope: !369, inlinedAt: !370)
!453 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !454)
!454 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !455)
!455 = distinct !DILocation(line: 42, column: 1, scope: !346)
!456 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !454)
!457 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !454)
!458 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !454)
!459 = !DILocation(line: 0, scope: !85, inlinedAt: !454)
!460 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !454)
!461 = !DILocation(line: 42, column: 1, scope: !346)
!462 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !463)
!463 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !464)
!464 = distinct !DILocation(line: 42, column: 1, scope: !346)
!465 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !463)
!466 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !463)
!467 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !463)
!468 = !DILocation(line: 0, scope: !85, inlinedAt: !463)
!469 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !463)
!470 = distinct !DISubprogram(name: "fn_mem_fn", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!471 = !DILocation(line: 1369, column: 28, scope: !472, inlinedAt: !473)
!472 = distinct !DISubprogram(name: "begin", scope: !16, file: !16, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!473 = distinct !DILocation(line: 46, column: 16, scope: !470)
!474 = !{!475, !20, i64 0}
!475 = !{!"_ZTSNSt3__16vectorI5AccumNS_9allocatorIS1_EEEE", !20, i64 0, !20, i64 8, !476, i64 16}
!476 = !{!"_ZTSNSt3__117__compressed_pairIP5AccumNS_9allocatorIS1_EEEE", !477, i64 0}
!477 = !{!"_ZTSNSt3__122__compressed_pair_elemIP5AccumLi0ELb0EEE", !20, i64 0}
!478 = !DILocation(line: 1381, column: 28, scope: !479, inlinedAt: !480)
!479 = distinct !DISubprogram(name: "end", scope: !16, file: !16, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!480 = distinct !DILocation(line: 46, column: 16, scope: !470)
!481 = !{!475, !20, i64 8}
!482 = !DILocation(line: 109, column: 21, scope: !483, inlinedAt: !484)
!483 = distinct !DISubprogram(name: "operator==<Accum *>", scope: !31, file: !31, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!484 = distinct !DILocation(line: 133, column: 16, scope: !485, inlinedAt: !486)
!485 = distinct !DISubprogram(name: "operator!=<Accum *>", scope: !31, file: !31, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!486 = distinct !DILocation(line: 46, column: 16, scope: !470)
!487 = !DILocation(line: 46, column: 16, scope: !470)
!488 = !DILocation(line: 46, column: 3, scope: !470)
!489 = !DILocation(line: 8, column: 27, scope: !490, inlinedAt: !491)
!490 = distinct !DISubprogram(name: "add", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!491 = distinct !DILocation(line: 298, column: 25, scope: !492, inlinedAt: !493)
!492 = distinct !DISubprogram(name: "__invoke<void (Accum::*const &)(int), Accum &, int &, void>", scope: !330, file: !330, line: 296, type: !9, scopeLine: 298, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!493 = distinct !DILocation(line: 43, column: 12, scope: !494, inlinedAt: !496)
!494 = distinct !DISubprogram(name: "operator()<Accum &, int &>", scope: !495, file: !495, line: 42, type: !9, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!495 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/mem_fn.h", directory: "")
!496 = distinct !DILocation(line: 46, column: 21, scope: !470)
!497 = !{!498, !38, i64 0}
!498 = !{!"_ZTS5Accum", !38, i64 0}
!499 = distinct !{!499, !488, !500, !501, !502}
!500 = !DILocation(line: 46, column: 27, scope: !470)
!501 = !{!"llvm.loop.isvectorized", i32 1}
!502 = !{!"llvm.loop.unroll.runtime.disable"}
!503 = !DILocation(line: 53, column: 5, scope: !504, inlinedAt: !505)
!504 = distinct !DISubprogram(name: "operator++", scope: !31, file: !31, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!505 = distinct !DILocation(line: 46, column: 16, scope: !470)
!506 = distinct !{!506, !488, !500, !502, !501}
!507 = !DILocation(line: 622, column: 27, scope: !508, inlinedAt: !509)
!508 = distinct !DISubprogram(name: "back", scope: !16, file: !16, line: 620, type: !9, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!509 = distinct !DILocation(line: 47, column: 28, scope: !470)
!510 = !DILocation(line: 47, column: 35, scope: !470)
!511 = !DILocation(line: 47, column: 10, scope: !470)
!512 = !DILocation(line: 47, column: 3, scope: !470)
!513 = distinct !DISubprogram(name: "__throw_bad_function_call", scope: !41, file: !41, line: 79, type: !9, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!514 = !DILocation(line: 81, column: 3, scope: !513)
!515 = !DILocation(line: 61, column: 98, scope: !516, inlinedAt: !517)
!516 = distinct !DISubprogram(name: "bad_function_call", scope: !41, file: !41, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!517 = distinct !DILocation(line: 81, column: 9, scope: !513)
!518 = distinct !DISubprogram(name: "~bad_function_call", scope: !41, file: !41, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!519 = !DILocation(line: 70, column: 73, scope: !518)
!520 = !DILocation(line: 70, column: 74, scope: !518)
!521 = distinct !DISubprogram(name: "__push_back_slow_path<std::__1::function<int (int)> >", scope: !16, file: !16, line: 1449, type: !9, scopeLine: 1449, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!522 = !DILocation(line: 907, column: 18, scope: !523, inlinedAt: !524)
!523 = distinct !DISubprogram(name: "__alloc", scope: !16, file: !16, line: 906, type: !9, scopeLine: 906, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!524 = distinct !DILocation(line: 1450, column: 31, scope: !521)
!525 = !DILocation(line: 595, column: 41, scope: !526, inlinedAt: !527)
!526 = distinct !DISubprogram(name: "size", scope: !16, file: !16, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!527 = distinct !DILocation(line: 1451, column: 63, scope: !521)
!528 = !DILocation(line: 595, column: 56, scope: !526, inlinedAt: !527)
!529 = !DILocation(line: 595, column: 48, scope: !526, inlinedAt: !527)
!530 = !DILocation(line: 1451, column: 70, scope: !521)
!531 = !DILocation(line: 1039, column: 18, scope: !532, inlinedAt: !533)
!532 = distinct !DISubprogram(name: "__recommend", scope: !16, file: !16, line: 1037, type: !9, scopeLine: 1037, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!533 = distinct !DILocation(line: 1451, column: 51, scope: !521)
!534 = !DILocation(line: 1039, column: 7, scope: !532, inlinedAt: !533)
!535 = !DILocation(line: 1040, column: 11, scope: !532, inlinedAt: !533)
!536 = !DILocation(line: 598, column: 35, scope: !537, inlinedAt: !538)
!537 = distinct !DISubprogram(name: "capacity", scope: !16, file: !16, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!538 = distinct !DILocation(line: 1041, column: 27, scope: !532, inlinedAt: !533)
!539 = !DILocation(line: 598, column: 47, scope: !537, inlinedAt: !538)
!540 = !DILocation(line: 1042, column: 13, scope: !532, inlinedAt: !533)
!541 = !DILocation(line: 1042, column: 7, scope: !532, inlinedAt: !533)
!542 = !DILocation(line: 340, column: 13, scope: !543, inlinedAt: !545)
!543 = distinct !DISubprogram(name: "__split_buffer", scope: !544, file: !544, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!544 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!545 = distinct !DILocation(line: 1451, column: 47, scope: !521)
!546 = !DILocation(line: 340, column: 7, scope: !543, inlinedAt: !545)
!547 = !DILocation(line: 120, column: 13, scope: !548, inlinedAt: !549)
!548 = distinct !DISubprogram(name: "allocate", scope: !129, file: !129, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!549 = distinct !DILocation(line: 55, column: 19, scope: !550, inlinedAt: !552)
!550 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<std::__1::function<int (int)> > >", scope: !551, file: !551, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!551 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!552 = distinct !DILocation(line: 343, column: 25, scope: !543, inlinedAt: !545)
!553 = !DILocation(line: 120, column: 9, scope: !548, inlinedAt: !549)
!554 = !DILocation(line: 121, column: 7, scope: !548, inlinedAt: !549)
!555 = !DILocation(line: 125, column: 59, scope: !548, inlinedAt: !549)
!556 = !DILocation(line: 271, column: 10, scope: !557, inlinedAt: !558)
!557 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !255, file: !255, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!558 = distinct !DILocation(line: 295, column: 10, scope: !559, inlinedAt: !560)
!559 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !255, file: !255, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!560 = distinct !DILocation(line: 125, column: 32, scope: !548, inlinedAt: !549)
!561 = !DILocation(line: 0, scope: !543, inlinedAt: !545)
!562 = !DILocation(line: 347, column: 32, scope: !543, inlinedAt: !545)
!563 = !DILocation(line: 348, column: 32, scope: !543, inlinedAt: !545)
!564 = !DILocation(line: 383, column: 13, scope: !124, inlinedAt: !565)
!565 = distinct !DILocation(line: 928, column: 67, scope: !126, inlinedAt: !566)
!566 = distinct !DILocation(line: 173, column: 24, scope: !128, inlinedAt: !567)
!567 = distinct !DILocation(line: 296, column: 9, scope: !131, inlinedAt: !568)
!568 = distinct !DILocation(line: 1453, column: 3, scope: !521)
!569 = !DILocation(line: 383, column: 18, scope: !124, inlinedAt: !565)
!570 = !DILocation(line: 383, column: 9, scope: !124, inlinedAt: !565)
!571 = !DILocation(line: 384, column: 7, scope: !124, inlinedAt: !565)
!572 = !DILocation(line: 385, column: 30, scope: !124, inlinedAt: !565)
!573 = !DILocation(line: 0, scope: !124, inlinedAt: !565)
!574 = !DILocation(line: 385, column: 14, scope: !124, inlinedAt: !565)
!575 = !DILocation(line: 386, column: 12, scope: !124, inlinedAt: !565)
!576 = !DILocation(line: 387, column: 17, scope: !124, inlinedAt: !565)
!577 = !DILocation(line: 991, column: 42, scope: !578, inlinedAt: !579)
!578 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !16, file: !16, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!579 = distinct !DILocation(line: 1455, column: 3, scope: !521)
!580 = !DILocation(line: 991, column: 60, scope: !578, inlinedAt: !579)
!581 = !DILocation(line: 389, column: 16, scope: !124, inlinedAt: !565)
!582 = !DILocation(line: 392, column: 3, scope: !124, inlinedAt: !565)
!583 = !DILocation(line: 386, column: 14, scope: !124, inlinedAt: !565)
!584 = !DILocation(line: 1454, column: 13, scope: !521)
!585 = !DILocation(line: 238, column: 21, scope: !586, inlinedAt: !588)
!586 = distinct !DISubprogram(name: "operator!=<std::__1::function<int (int)> *, std::__1::function<int (int)> *>", scope: !587, file: !587, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!587 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!588 = distinct !DILocation(line: 610, column: 19, scope: !589, inlinedAt: !591)
!589 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<std::__1::function<int (int)> >, std::__1::reverse_iterator<std::__1::function<int (int)> *>, std::__1::reverse_iterator<std::__1::function<int (int)> *>, std::__1::reverse_iterator<std::__1::function<int (int)> *> >", scope: !590, file: !590, line: 604, type: !9, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!590 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!591 = distinct !DILocation(line: 990, column: 20, scope: !578, inlinedAt: !579)
!592 = !DILocation(line: 610, column: 3, scope: !589, inlinedAt: !591)
!593 = !DILocation(line: 132, column: 13, scope: !594, inlinedAt: !595)
!594 = distinct !DISubprogram(name: "operator*", scope: !587, file: !587, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!595 = distinct !DILocation(line: 146, column: 106, scope: !596, inlinedAt: !597)
!596 = distinct !DISubprogram(name: "operator->", scope: !587, file: !587, line: 146, type: !9, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!597 = distinct !DILocation(line: 216, column: 34, scope: !598, inlinedAt: !600)
!598 = distinct !DISubprogram(name: "__call", scope: !599, file: !599, line: 215, type: !9, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!599 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/pointer_traits.h", directory: "")
!600 = distinct !DILocation(line: 208, column: 10, scope: !601, inlinedAt: !602)
!601 = distinct !DISubprogram(name: "__to_address<std::__1::reverse_iterator<std::__1::function<int (int)> *>, void>", scope: !599, file: !599, line: 207, type: !9, scopeLine: 207, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!602 = distinct !DILocation(line: 612, column: 50, scope: !589, inlinedAt: !591)
!603 = !DILocation(line: 132, column: 13, scope: !594, inlinedAt: !604)
!604 = distinct !DILocation(line: 612, column: 101, scope: !589, inlinedAt: !591)
!605 = !DILocation(line: 383, column: 13, scope: !124, inlinedAt: !606)
!606 = distinct !DILocation(line: 928, column: 67, scope: !126, inlinedAt: !607)
!607 = distinct !DILocation(line: 173, column: 24, scope: !128, inlinedAt: !608)
!608 = distinct !DILocation(line: 296, column: 9, scope: !131, inlinedAt: !609)
!609 = distinct !DILocation(line: 612, column: 5, scope: !589, inlinedAt: !591)
!610 = !DILocation(line: 383, column: 18, scope: !124, inlinedAt: !606)
!611 = !DILocation(line: 383, column: 9, scope: !124, inlinedAt: !606)
!612 = !DILocation(line: 384, column: 7, scope: !124, inlinedAt: !606)
!613 = !DILocation(line: 385, column: 30, scope: !124, inlinedAt: !606)
!614 = !DILocation(line: 0, scope: !124, inlinedAt: !606)
!615 = !DILocation(line: 385, column: 14, scope: !124, inlinedAt: !606)
!616 = !DILocation(line: 386, column: 12, scope: !124, inlinedAt: !606)
!617 = !DILocation(line: 387, column: 11, scope: !124, inlinedAt: !606)
!618 = !DILocation(line: 387, column: 17, scope: !124, inlinedAt: !606)
!619 = !DILocation(line: 389, column: 16, scope: !124, inlinedAt: !606)
!620 = !DILocation(line: 392, column: 3, scope: !124, inlinedAt: !606)
!621 = !DILocation(line: 386, column: 14, scope: !124, inlinedAt: !606)
!622 = distinct !{!622, !592, !623, !624}
!623 = !DILocation(line: 618, column: 3, scope: !589, inlinedAt: !591)
!624 = !{!"llvm.loop.mustprogress"}
!625 = !DILocation(line: 620, column: 10, scope: !589, inlinedAt: !591)
!626 = !DILocation(line: 42, column: 11, scope: !627, inlinedAt: !629)
!627 = distinct !DISubprogram(name: "swap<std::__1::function<int (int)> *>", scope: !628, file: !628, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!628 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!629 = distinct !DILocation(line: 993, column: 3, scope: !578, inlinedAt: !579)
!630 = !DILocation(line: 43, column: 7, scope: !627, inlinedAt: !629)
!631 = !DILocation(line: 42, column: 11, scope: !627, inlinedAt: !632)
!632 = distinct !DILocation(line: 994, column: 3, scope: !578, inlinedAt: !579)
!633 = !DILocation(line: 43, column: 7, scope: !627, inlinedAt: !632)
!634 = !DILocation(line: 43, column: 7, scope: !627, inlinedAt: !635)
!635 = distinct !DILocation(line: 995, column: 3, scope: !578, inlinedAt: !579)
!636 = !DILocation(line: 326, column: 21, scope: !637, inlinedAt: !638)
!637 = distinct !DISubprogram(name: "__destruct_at_end", scope: !544, file: !544, line: 325, type: !9, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!638 = distinct !DILocation(line: 184, column: 5, scope: !639, inlinedAt: !640)
!639 = distinct !DISubprogram(name: "__destruct_at_end", scope: !544, file: !544, line: 183, type: !9, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!640 = distinct !DILocation(line: 120, column: 80, scope: !641, inlinedAt: !642)
!641 = distinct !DISubprogram(name: "clear", scope: !544, file: !544, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!642 = distinct !DILocation(line: 353, column: 3, scope: !643, inlinedAt: !644)
!643 = distinct !DISubprogram(name: "~__split_buffer", scope: !544, file: !544, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!644 = distinct !DILocation(line: 1457, column: 1, scope: !521)
!645 = !DILocation(line: 326, column: 3, scope: !637, inlinedAt: !638)
!646 = !DILocation(line: 327, column: 58, scope: !637, inlinedAt: !638)
!647 = !DILocation(line: 395, column: 16, scope: !85, inlinedAt: !648)
!648 = distinct !DILocation(line: 972, column: 43, scope: !87, inlinedAt: !649)
!649 = distinct !DILocation(line: 176, column: 87, scope: !242, inlinedAt: !650)
!650 = distinct !DILocation(line: 311, column: 9, scope: !244, inlinedAt: !651)
!651 = distinct !DILocation(line: 327, column: 5, scope: !637, inlinedAt: !638)
!652 = !DILocation(line: 395, column: 21, scope: !85, inlinedAt: !648)
!653 = !DILocation(line: 395, column: 9, scope: !85, inlinedAt: !648)
!654 = !DILocation(line: 397, column: 14, scope: !85, inlinedAt: !648)
!655 = !DILocation(line: 0, scope: !85, inlinedAt: !648)
!656 = !DILocation(line: 399, column: 3, scope: !85, inlinedAt: !648)
!657 = !DILocation(line: 354, column: 7, scope: !643, inlinedAt: !644)
!658 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !659)
!659 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !660)
!660 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !661)
!661 = distinct !DILocation(line: 139, column: 7, scope: !261, inlinedAt: !662)
!662 = distinct !DILocation(line: 289, column: 9, scope: !263, inlinedAt: !663)
!663 = distinct !DILocation(line: 355, column: 5, scope: !643, inlinedAt: !644)
!664 = !DILocation(line: 355, column: 5, scope: !643, inlinedAt: !644)
!665 = !DILocation(line: 1457, column: 1, scope: !521)
!666 = distinct !DISubprogram(name: "__throw_length_error", scope: !16, file: !16, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!667 = !DILocation(line: 940, column: 78, scope: !666)
!668 = distinct !DISubprogram(name: "__throw_length_error", scope: !669, file: !669, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!669 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!670 = !DILocation(line: 241, column: 3, scope: !668)
!671 = !DILocation(line: 241, column: 9, scope: !668)
!672 = !DILocation(line: 245, column: 1, scope: !668)
!673 = distinct !DISubprogram(name: "length_error", scope: !669, file: !669, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!674 = !DILocation(line: 152, column: 66, scope: !673)
!675 = !DILocation(line: 152, column: 83, scope: !673)
!676 = !DILocation(line: 152, column: 84, scope: !673)
!677 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !255, file: !255, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!678 = !DILocation(line: 174, column: 3, scope: !677)
!679 = !DILocation(line: 174, column: 9, scope: !677)
!680 = distinct !DISubprogram(name: "~__func", scope: !41, file: !41, line: 253, type: !9, scopeLine: 253, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!681 = !DILocation(line: 253, column: 7, scope: !680)
!682 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 280, type: !9, scopeLine: 280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!683 = !DILocation(line: 271, column: 10, scope: !557, inlinedAt: !684)
!684 = distinct !DILocation(line: 295, column: 10, scope: !559, inlinedAt: !685)
!685 = distinct !DILocation(line: 125, column: 32, scope: !686, inlinedAt: !687)
!686 = distinct !DISubprogram(name: "allocate", scope: !129, file: !129, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!687 = distinct !DILocation(line: 285, column: 38, scope: !682)
!688 = !DILocation(line: 264, column: 99, scope: !689, inlinedAt: !690)
!689 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 264, type: !9, scopeLine: 264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!690 = distinct !DILocation(line: 286, column: 31, scope: !682)
!691 = !DILocation(line: 288, column: 1, scope: !682)
!692 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 291, type: !9, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!693 = !DILocation(line: 262, column: 93, scope: !694, inlinedAt: !695)
!694 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!695 = distinct !DILocation(line: 292, column: 22, scope: !692)
!696 = !DILocation(line: 293, column: 1, scope: !692)
!697 = distinct !DISubprogram(name: "destroy", scope: !41, file: !41, line: 296, type: !9, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!698 = !DILocation(line: 298, column: 1, scope: !697)
!699 = distinct !DISubprogram(name: "destroy_deallocate", scope: !41, file: !41, line: 301, type: !9, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!700 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !701)
!701 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !702)
!702 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !703)
!703 = distinct !DILocation(line: 139, column: 7, scope: !704, inlinedAt: !705)
!704 = distinct !DISubprogram(name: "deallocate", scope: !129, file: !129, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!705 = distinct !DILocation(line: 306, column: 7, scope: !699)
!706 = !DILocation(line: 307, column: 1, scope: !699)
!707 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 310, type: !9, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!708 = !DILocation(line: 311, column: 10, scope: !707)
!709 = !DILocation(line: 18, column: 37, scope: !710, inlinedAt: !711)
!710 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!711 = distinct !DILocation(line: 344, column: 25, scope: !712, inlinedAt: !713)
!712 = distinct !DISubprogram(name: "__invoke<(lambda at s17_function_bind.cpp:18:16) &, int>", scope: !330, file: !330, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!713 = distinct !DILocation(line: 411, column: 12, scope: !714, inlinedAt: !715)
!714 = distinct !DISubprogram(name: "__call<(lambda at s17_function_bind.cpp:18:16) &, int>", scope: !330, file: !330, line: 410, type: !9, scopeLine: 410, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!715 = distinct !DILocation(line: 169, column: 12, scope: !716, inlinedAt: !717)
!716 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!717 = distinct !DILocation(line: 311, column: 10, scope: !707)
!718 = !DILocation(line: 311, column: 3, scope: !707)
!719 = distinct !DISubprogram(name: "target", scope: !41, file: !41, line: 317, type: !9, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!720 = !DILocation(line: 308, column: 25, scope: !721, inlinedAt: !723)
!721 = distinct !DISubprogram(name: "operator==", scope: !722, file: !722, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!722 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/typeinfo", directory: "")
!723 = distinct !DILocation(line: 318, column: 12, scope: !719)
!724 = !{!725, !20, i64 8}
!725 = !{!"_ZTSSt9type_info", !20, i64 8}
!726 = !DILocation(line: 204, column: 20, scope: !727, inlinedAt: !728)
!727 = distinct !DISubprogram(name: "__eq", scope: !722, file: !722, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!728 = distinct !DILocation(line: 308, column: 12, scope: !721, inlinedAt: !723)
!729 = !DILocation(line: 318, column: 7, scope: !719)
!730 = !DILocation(line: 321, column: 1, scope: !719)
!731 = distinct !DISubprogram(name: "target_type", scope: !41, file: !41, line: 324, type: !9, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!732 = !DILocation(line: 325, column: 3, scope: !731)
!733 = distinct !DISubprogram(name: "~__func", scope: !41, file: !41, line: 253, type: !9, scopeLine: 253, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!734 = !DILocation(line: 253, column: 7, scope: !733)
!735 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 280, type: !9, scopeLine: 280, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!736 = !DILocation(line: 283, column: 11, scope: !735)
!737 = !DILocation(line: 271, column: 10, scope: !557, inlinedAt: !738)
!738 = distinct !DILocation(line: 295, column: 10, scope: !559, inlinedAt: !739)
!739 = distinct !DILocation(line: 125, column: 32, scope: !740, inlinedAt: !741)
!740 = distinct !DISubprogram(name: "allocate", scope: !129, file: !129, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!741 = distinct !DILocation(line: 285, column: 38, scope: !735)
!742 = !DILocation(line: 264, column: 99, scope: !743, inlinedAt: !744)
!743 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 264, type: !9, scopeLine: 264, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!744 = distinct !DILocation(line: 286, column: 31, scope: !735)
!745 = !DILocation(line: 264, column: 73, scope: !743, inlinedAt: !744)
!746 = !DILocation(line: 60, column: 9, scope: !747, inlinedAt: !748)
!747 = distinct !DISubprogram(name: "__compressed_pair_elem<const std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &, 0UL>", scope: !112, file: !112, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!748 = distinct !DILocation(line: 125, column: 9, scope: !749, inlinedAt: !750)
!749 = distinct !DISubprogram(name: "__compressed_pair<const std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &, std::__1::allocator<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> > &&>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!750 = distinct !DILocation(line: 162, column: 9, scope: !751, inlinedAt: !752)
!751 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 161, type: !9, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!752 = distinct !DILocation(line: 264, column: 73, scope: !743, inlinedAt: !744)
!753 = !DILocation(line: 288, column: 1, scope: !735)
!754 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 291, type: !9, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!755 = !DILocation(line: 292, column: 29, scope: !754)
!756 = !DILocation(line: 262, column: 93, scope: !757, inlinedAt: !758)
!757 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!758 = distinct !DILocation(line: 292, column: 22, scope: !754)
!759 = !DILocation(line: 262, column: 78, scope: !757, inlinedAt: !758)
!760 = !DILocation(line: 60, column: 9, scope: !747, inlinedAt: !761)
!761 = distinct !DILocation(line: 125, column: 9, scope: !762, inlinedAt: !763)
!762 = distinct !DISubprogram(name: "__compressed_pair<const std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &, const std::__1::allocator<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> > &>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!763 = distinct !DILocation(line: 159, column: 9, scope: !764, inlinedAt: !765)
!764 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 158, type: !9, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!765 = distinct !DILocation(line: 262, column: 78, scope: !757, inlinedAt: !758)
!766 = !DILocation(line: 293, column: 1, scope: !754)
!767 = distinct !DISubprogram(name: "destroy", scope: !41, file: !41, line: 296, type: !9, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!768 = !DILocation(line: 298, column: 1, scope: !767)
!769 = distinct !DISubprogram(name: "destroy_deallocate", scope: !41, file: !41, line: 301, type: !9, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!770 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !771)
!771 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !772)
!772 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !773)
!773 = distinct !DILocation(line: 139, column: 7, scope: !774, inlinedAt: !775)
!774 = distinct !DISubprogram(name: "deallocate", scope: !129, file: !129, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!775 = distinct !DILocation(line: 306, column: 7, scope: !769)
!776 = !DILocation(line: 307, column: 1, scope: !769)
!777 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 310, type: !9, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!778 = !DILocation(line: 311, column: 10, scope: !777)
!779 = !DILocation(line: 222, column: 39, scope: !780, inlinedAt: !782)
!780 = distinct !DISubprogram(name: "operator()<int>", scope: !781, file: !781, line: 221, type: !9, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!781 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__functional/bind.h", directory: "")
!782 = distinct !DILocation(line: 344, column: 25, scope: !783, inlinedAt: !784)
!783 = distinct !DISubprogram(name: "__invoke<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &, int>", scope: !330, file: !330, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!784 = distinct !DILocation(line: 411, column: 12, scope: !785, inlinedAt: !786)
!785 = distinct !DISubprogram(name: "__call<std::__1::__bind<int (&)(int, int), const std::__1::placeholders::__ph<1> &, int> &, int>", scope: !330, file: !330, line: 410, type: !9, scopeLine: 410, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!786 = distinct !DILocation(line: 169, column: 12, scope: !787, inlinedAt: !788)
!787 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!788 = distinct !DILocation(line: 311, column: 10, scope: !777)
!789 = !DILocation(line: 344, column: 44, scope: !790, inlinedAt: !791)
!790 = distinct !DISubprogram(name: "__invoke<int (*&)(int, int), int, int &>", scope: !330, file: !330, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!791 = distinct !DILocation(line: 195, column: 10, scope: !792, inlinedAt: !793)
!792 = distinct !DISubprogram(name: "__apply_functor<int (*)(int, int), std::__1::tuple<std::__1::placeholders::__ph<1>, int>, 0UL, 1UL, std::__1::tuple<int &&> >", scope: !781, file: !781, line: 194, type: !9, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!793 = distinct !DILocation(line: 222, column: 12, scope: !780, inlinedAt: !782)
!794 = !DILocation(line: 344, column: 70, scope: !790, inlinedAt: !791)
!795 = !DILocation(line: 344, column: 25, scope: !790, inlinedAt: !791)
!796 = !DILocation(line: 311, column: 3, scope: !777)
!797 = distinct !DISubprogram(name: "target", scope: !41, file: !41, line: 317, type: !9, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!798 = !DILocation(line: 308, column: 25, scope: !721, inlinedAt: !799)
!799 = distinct !DILocation(line: 318, column: 12, scope: !797)
!800 = !DILocation(line: 204, column: 20, scope: !727, inlinedAt: !801)
!801 = distinct !DILocation(line: 308, column: 12, scope: !721, inlinedAt: !799)
!802 = !DILocation(line: 318, column: 7, scope: !797)
!803 = !DILocation(line: 321, column: 1, scope: !797)
!804 = distinct !DISubprogram(name: "target_type", scope: !41, file: !41, line: 324, type: !9, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!805 = !DILocation(line: 325, column: 3, scope: !804)
!806 = distinct !DISubprogram(name: "~__func", scope: !41, file: !41, line: 253, type: !9, scopeLine: 253, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!807 = !DILocation(line: 253, column: 7, scope: !806)
!808 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 280, type: !9, scopeLine: 280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!809 = !DILocation(line: 283, column: 11, scope: !808)
!810 = !DILocation(line: 271, column: 10, scope: !557, inlinedAt: !811)
!811 = distinct !DILocation(line: 295, column: 10, scope: !559, inlinedAt: !812)
!812 = distinct !DILocation(line: 125, column: 32, scope: !813, inlinedAt: !814)
!813 = distinct !DISubprogram(name: "allocate", scope: !129, file: !129, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!814 = distinct !DILocation(line: 285, column: 38, scope: !808)
!815 = !DILocation(line: 286, column: 31, scope: !808)
!816 = !DILocation(line: 264, column: 99, scope: !817, inlinedAt: !818)
!817 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 264, type: !9, scopeLine: 264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!818 = distinct !DILocation(line: 286, column: 31, scope: !808)
!819 = !DILocation(line: 264, column: 73, scope: !817, inlinedAt: !818)
!820 = !DILocation(line: 60, column: 9, scope: !821, inlinedAt: !822)
!821 = distinct !DISubprogram(name: "__compressed_pair_elem<const (lambda at s17_function_bind.cpp:20:16) &, 0UL>", scope: !112, file: !112, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!822 = distinct !DILocation(line: 125, column: 9, scope: !823, inlinedAt: !824)
!823 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at s17_function_bind.cpp:20:16) &, std::__1::allocator<(lambda at s17_function_bind.cpp:20:16)> &&>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!824 = distinct !DILocation(line: 162, column: 9, scope: !825, inlinedAt: !826)
!825 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 161, type: !9, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!826 = distinct !DILocation(line: 264, column: 73, scope: !817, inlinedAt: !818)
!827 = !DILocation(line: 288, column: 1, scope: !808)
!828 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 291, type: !9, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!829 = !DILocation(line: 292, column: 29, scope: !828)
!830 = !DILocation(line: 292, column: 22, scope: !828)
!831 = !DILocation(line: 262, column: 93, scope: !832, inlinedAt: !833)
!832 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!833 = distinct !DILocation(line: 292, column: 22, scope: !828)
!834 = !DILocation(line: 262, column: 78, scope: !832, inlinedAt: !833)
!835 = !DILocation(line: 60, column: 9, scope: !821, inlinedAt: !836)
!836 = distinct !DILocation(line: 125, column: 9, scope: !837, inlinedAt: !838)
!837 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at s17_function_bind.cpp:20:16) &, const std::__1::allocator<(lambda at s17_function_bind.cpp:20:16)> &>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!838 = distinct !DILocation(line: 159, column: 9, scope: !839, inlinedAt: !840)
!839 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 158, type: !9, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!840 = distinct !DILocation(line: 262, column: 78, scope: !832, inlinedAt: !833)
!841 = !DILocation(line: 293, column: 1, scope: !828)
!842 = distinct !DISubprogram(name: "destroy", scope: !41, file: !41, line: 296, type: !9, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!843 = !DILocation(line: 298, column: 1, scope: !842)
!844 = distinct !DISubprogram(name: "destroy_deallocate", scope: !41, file: !41, line: 301, type: !9, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!845 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !846)
!846 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !847)
!847 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !848)
!848 = distinct !DILocation(line: 139, column: 7, scope: !849, inlinedAt: !850)
!849 = distinct !DISubprogram(name: "deallocate", scope: !129, file: !129, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!850 = distinct !DILocation(line: 306, column: 7, scope: !844)
!851 = !DILocation(line: 307, column: 1, scope: !844)
!852 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 310, type: !9, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!853 = !DILocation(line: 311, column: 10, scope: !852)
!854 = !{!855, !38, i64 0}
!855 = !{!"_ZTSZ11fn_pipelineiE3$_1", !38, i64 0}
!856 = !DILocation(line: 20, column: 42, scope: !857, inlinedAt: !858)
!857 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!858 = distinct !DILocation(line: 344, column: 25, scope: !859, inlinedAt: !860)
!859 = distinct !DISubprogram(name: "__invoke<(lambda at s17_function_bind.cpp:20:16) &, int>", scope: !330, file: !330, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!860 = distinct !DILocation(line: 411, column: 12, scope: !861, inlinedAt: !862)
!861 = distinct !DISubprogram(name: "__call<(lambda at s17_function_bind.cpp:20:16) &, int>", scope: !330, file: !330, line: 410, type: !9, scopeLine: 410, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!862 = distinct !DILocation(line: 169, column: 12, scope: !863, inlinedAt: !864)
!863 = distinct !DISubprogram(name: "operator()", scope: !41, file: !41, line: 167, type: !9, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!864 = distinct !DILocation(line: 311, column: 10, scope: !852)
!865 = !DILocation(line: 311, column: 3, scope: !852)
!866 = distinct !DISubprogram(name: "target", scope: !41, file: !41, line: 317, type: !9, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!867 = !DILocation(line: 308, column: 25, scope: !721, inlinedAt: !868)
!868 = distinct !DILocation(line: 318, column: 12, scope: !866)
!869 = !DILocation(line: 204, column: 20, scope: !727, inlinedAt: !870)
!870 = distinct !DILocation(line: 308, column: 12, scope: !721, inlinedAt: !868)
!871 = !DILocation(line: 318, column: 7, scope: !866)
!872 = !DILocation(line: 321, column: 1, scope: !866)
!873 = distinct !DISubprogram(name: "target_type", scope: !41, file: !41, line: 324, type: !9, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!874 = !DILocation(line: 325, column: 3, scope: !873)
!875 = distinct !DISubprogram(name: "~__base", scope: !41, file: !41, line: 238, type: !9, scopeLine: 238, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!876 = !DILocation(line: 238, column: 52, scope: !875)
!877 = distinct !DISubprogram(name: "~__func", scope: !41, file: !41, line: 253, type: !9, scopeLine: 253, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!878 = !DILocation(line: 253, column: 7, scope: !877)
!879 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 280, type: !9, scopeLine: 280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!880 = !DILocation(line: 283, column: 11, scope: !879)
!881 = !DILocation(line: 271, column: 10, scope: !557, inlinedAt: !882)
!882 = distinct !DILocation(line: 295, column: 10, scope: !559, inlinedAt: !883)
!883 = distinct !DILocation(line: 125, column: 32, scope: !884, inlinedAt: !885)
!884 = distinct !DISubprogram(name: "allocate", scope: !129, file: !129, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!885 = distinct !DILocation(line: 285, column: 38, scope: !879)
!886 = !DILocation(line: 286, column: 31, scope: !879)
!887 = !DILocation(line: 264, column: 99, scope: !888, inlinedAt: !889)
!888 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 264, type: !9, scopeLine: 264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!889 = distinct !DILocation(line: 286, column: 31, scope: !879)
!890 = !DILocation(line: 264, column: 73, scope: !888, inlinedAt: !889)
!891 = !DILocation(line: 60, column: 9, scope: !892, inlinedAt: !893)
!892 = distinct !DISubprogram(name: "__compressed_pair_elem<const (lambda at s17_function_bind.cpp:40:33) &, 0UL>", scope: !112, file: !112, line: 58, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!893 = distinct !DILocation(line: 125, column: 9, scope: !894, inlinedAt: !895)
!894 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at s17_function_bind.cpp:40:33) &, std::__1::allocator<(lambda at s17_function_bind.cpp:40:33)> &&>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!895 = distinct !DILocation(line: 162, column: 9, scope: !896, inlinedAt: !897)
!896 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 161, type: !9, scopeLine: 162, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!897 = distinct !DILocation(line: 264, column: 73, scope: !888, inlinedAt: !889)
!898 = !DILocation(line: 288, column: 1, scope: !879)
!899 = distinct !DISubprogram(name: "__clone", scope: !41, file: !41, line: 291, type: !9, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!900 = !DILocation(line: 292, column: 29, scope: !899)
!901 = !DILocation(line: 292, column: 22, scope: !899)
!902 = !DILocation(line: 262, column: 93, scope: !903, inlinedAt: !904)
!903 = distinct !DISubprogram(name: "__func", scope: !41, file: !41, line: 262, type: !9, scopeLine: 262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!904 = distinct !DILocation(line: 292, column: 22, scope: !899)
!905 = !DILocation(line: 262, column: 78, scope: !903, inlinedAt: !904)
!906 = !DILocation(line: 60, column: 9, scope: !892, inlinedAt: !907)
!907 = distinct !DILocation(line: 125, column: 9, scope: !908, inlinedAt: !909)
!908 = distinct !DISubprogram(name: "__compressed_pair<const (lambda at s17_function_bind.cpp:40:33) &, const std::__1::allocator<(lambda at s17_function_bind.cpp:40:33)> &>", scope: !112, file: !112, line: 123, type: !9, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!909 = distinct !DILocation(line: 159, column: 9, scope: !910, inlinedAt: !911)
!910 = distinct !DISubprogram(name: "__alloc_func", scope: !41, file: !41, line: 158, type: !9, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!911 = distinct !DILocation(line: 262, column: 78, scope: !903, inlinedAt: !904)
!912 = !DILocation(line: 293, column: 1, scope: !899)
!913 = distinct !DISubprogram(name: "destroy", scope: !41, file: !41, line: 296, type: !9, scopeLine: 296, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!914 = !DILocation(line: 298, column: 1, scope: !913)
!915 = distinct !DISubprogram(name: "destroy_deallocate", scope: !41, file: !41, line: 301, type: !9, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!916 = !DILocation(line: 280, column: 3, scope: !254, inlinedAt: !917)
!917 = distinct !DILocation(line: 302, column: 10, scope: !257, inlinedAt: !918)
!918 = distinct !DILocation(line: 317, column: 12, scope: !259, inlinedAt: !919)
!919 = distinct !DILocation(line: 139, column: 7, scope: !920, inlinedAt: !921)
!920 = distinct !DISubprogram(name: "deallocate", scope: !129, file: !129, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!921 = distinct !DILocation(line: 306, column: 7, scope: !915)
!922 = !DILocation(line: 307, column: 1, scope: !915)
!923 = !DILocation(line: 311, column: 10, scope: !377)
!924 = !DILocation(line: 40, column: 58, scope: !369, inlinedAt: !925)
!925 = distinct !DILocation(line: 344, column: 25, scope: !371, inlinedAt: !926)
!926 = distinct !DILocation(line: 411, column: 12, scope: !373, inlinedAt: !927)
!927 = distinct !DILocation(line: 169, column: 12, scope: !375, inlinedAt: !928)
!928 = distinct !DILocation(line: 311, column: 10, scope: !377)
!929 = !DILocation(line: 40, column: 56, scope: !369, inlinedAt: !925)
!930 = !DILocation(line: 40, column: 68, scope: !369, inlinedAt: !925)
!931 = !DILocation(line: 40, column: 74, scope: !369, inlinedAt: !925)
!932 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !933)
!933 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !934)
!934 = distinct !DILocation(line: 40, column: 68, scope: !369, inlinedAt: !925)
!935 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !933)
!936 = !DILocation(line: 427, column: 7, scope: !40, inlinedAt: !933)
!937 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !933)
!938 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !934)
!939 = !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !925)
!940 = !DILocation(line: 40, column: 87, scope: !369, inlinedAt: !925)
!941 = !DILocation(line: 426, column: 9, scope: !40, inlinedAt: !942)
!942 = distinct !DILocation(line: 981, column: 10, scope: !43, inlinedAt: !943)
!943 = distinct !DILocation(line: 40, column: 81, scope: !369, inlinedAt: !925)
!944 = !DILocation(line: 426, column: 14, scope: !40, inlinedAt: !942)
!945 = !DILocation(line: 427, column: 7, scope: !40, inlinedAt: !942)
!946 = !DILocation(line: 428, column: 12, scope: !40, inlinedAt: !942)
!947 = !DILocation(line: 981, column: 3, scope: !43, inlinedAt: !943)
!948 = !DILocation(line: 40, column: 79, scope: !369, inlinedAt: !925)
!949 = !DILocation(line: 311, column: 3, scope: !377)
!950 = distinct !DISubprogram(name: "target", scope: !41, file: !41, line: 317, type: !9, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!951 = !DILocation(line: 308, column: 25, scope: !721, inlinedAt: !952)
!952 = distinct !DILocation(line: 318, column: 12, scope: !950)
!953 = !DILocation(line: 204, column: 20, scope: !727, inlinedAt: !954)
!954 = distinct !DILocation(line: 308, column: 12, scope: !721, inlinedAt: !952)
!955 = !DILocation(line: 318, column: 7, scope: !950)
!956 = !DILocation(line: 321, column: 1, scope: !950)
!957 = distinct !DISubprogram(name: "target_type", scope: !41, file: !41, line: 324, type: !9, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!958 = !DILocation(line: 325, column: 3, scope: !957)
