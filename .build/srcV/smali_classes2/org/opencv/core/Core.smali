.class public Lorg/opencv/core/Core;
.super Ljava/lang/Object;
.source "Core.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/opencv/core/Core$MinMaxLocResult;
    }
.end annotation


# static fields
.field public static final ALGO_HINT_ACCURATE:I = 0x1

.field public static final ALGO_HINT_APPROX:I = 0x2

.field public static final ALGO_HINT_DEFAULT:I = 0x0

.field public static final BORDER_CONSTANT:I = 0x0

.field public static final BORDER_DEFAULT:I = 0x4

.field public static final BORDER_ISOLATED:I = 0x10

.field public static final BORDER_REFLECT:I = 0x2

.field public static final BORDER_REFLECT101:I = 0x4

.field public static final BORDER_REFLECT_101:I = 0x4

.field public static final BORDER_REPLICATE:I = 0x1

.field public static final BORDER_TRANSPARENT:I = 0x5

.field public static final BORDER_WRAP:I = 0x3

.field public static final BadAlign:I = -0x15

.field public static final BadAlphaChannel:I = -0x12

.field public static final BadCOI:I = -0x18

.field public static final BadCallBack:I = -0x16

.field public static final BadDataPtr:I = -0xc

.field public static final BadDepth:I = -0x11

.field public static final BadImageSize:I = -0xa

.field public static final BadModelOrChSeq:I = -0xe

.field public static final BadNumChannel1U:I = -0x10

.field public static final BadNumChannels:I = -0xf

.field public static final BadOffset:I = -0xb

.field public static final BadOrder:I = -0x13

.field public static final BadOrigin:I = -0x14

.field public static final BadROISize:I = -0x19

.field public static final BadStep:I = -0xd

.field public static final BadTileSize:I = -0x17

.field public static final CMP_EQ:I = 0x0

.field public static final CMP_GE:I = 0x2

.field public static final CMP_GT:I = 0x1

.field public static final CMP_LE:I = 0x4

.field public static final CMP_LT:I = 0x3

.field public static final CMP_NE:I = 0x5

.field public static final COVAR_COLS:I = 0x10

.field public static final COVAR_NORMAL:I = 0x1

.field public static final COVAR_ROWS:I = 0x8

.field public static final COVAR_SCALE:I = 0x4

.field public static final COVAR_SCRAMBLED:I = 0x0

.field public static final COVAR_USE_AVG:I = 0x2

.field private static final CV_16S:I = 0x3

.field private static final CV_16U:I = 0x2

.field private static final CV_32F:I = 0x5

.field private static final CV_32S:I = 0x4

.field private static final CV_64F:I = 0x6

.field private static final CV_8S:I = 0x1

.field private static final CV_8U:I = 0x0

.field private static final CV_USRTYPE1:I = 0x7

.field public static final DCT_INVERSE:I = 0x1

.field public static final DCT_ROWS:I = 0x4

.field public static final DECOMP_CHOLESKY:I = 0x3

.field public static final DECOMP_EIG:I = 0x2

.field public static final DECOMP_LU:I = 0x0

.field public static final DECOMP_NORMAL:I = 0x10

.field public static final DECOMP_QR:I = 0x4

.field public static final DECOMP_SVD:I = 0x1

.field public static final DFT_COMPLEX_INPUT:I = 0x40

.field public static final DFT_COMPLEX_OUTPUT:I = 0x10

.field public static final DFT_INVERSE:I = 0x1

.field public static final DFT_REAL_OUTPUT:I = 0x20

.field public static final DFT_ROWS:I = 0x4

.field public static final DFT_SCALE:I = 0x2

.field public static final FILLED:I = -0x1

.field public static final Formatter_FMT_C:I = 0x5

.field public static final Formatter_FMT_CSV:I = 0x2

.field public static final Formatter_FMT_DEFAULT:I = 0x0

.field public static final Formatter_FMT_MATLAB:I = 0x1

.field public static final Formatter_FMT_NUMPY:I = 0x4

.field public static final Formatter_FMT_PYTHON:I = 0x3

.field public static final GEMM_1_T:I = 0x1

.field public static final GEMM_2_T:I = 0x2

.field public static final GEMM_3_T:I = 0x4

.field public static final GpuApiCallError:I = -0xd9

.field public static final GpuNotSupported:I = -0xd8

.field public static final HeaderIsNull:I = -0x9

.field public static final KMEANS_PP_CENTERS:I = 0x2

.field public static final KMEANS_RANDOM_CENTERS:I = 0x0

.field public static final KMEANS_USE_INITIAL_LABELS:I = 0x1

.field public static final MaskIsTiled:I = -0x1a

.field public static final NATIVE_LIBRARY_NAME:Ljava/lang/String;

.field public static final NORM_HAMMING:I = 0x6

.field public static final NORM_HAMMING2:I = 0x7

.field public static final NORM_INF:I = 0x1

.field public static final NORM_L1:I = 0x2

.field public static final NORM_L2:I = 0x4

.field public static final NORM_L2SQR:I = 0x5

.field public static final NORM_MINMAX:I = 0x20

.field public static final NORM_RELATIVE:I = 0x8

.field public static final NORM_TYPE_MASK:I = 0x7

.field public static final OpenCLApiCallError:I = -0xdc

.field public static final OpenCLDoubleNotSupported:I = -0xdd

.field public static final OpenCLInitError:I = -0xde

.field public static final OpenCLNoAMDBlasFft:I = -0xdf

.field public static final OpenGlApiCallError:I = -0xdb

.field public static final OpenGlNotSupported:I = -0xda

.field public static final PCA_DATA_AS_COL:I = 0x1

.field public static final PCA_DATA_AS_ROW:I = 0x0

.field public static final PCA_USE_AVG:I = 0x2

.field public static final Param_ALGORITHM:I = 0x6

.field public static final Param_BOOLEAN:I = 0x1

.field public static final Param_FLOAT:I = 0x7

.field public static final Param_INT:I = 0x0

.field public static final Param_MAT:I = 0x4

.field public static final Param_MAT_VECTOR:I = 0x5

.field public static final Param_REAL:I = 0x2

.field public static final Param_SCALAR:I = 0xc

.field public static final Param_STRING:I = 0x3

.field public static final Param_UCHAR:I = 0xb

.field public static final Param_UINT64:I = 0x9

.field public static final Param_UNSIGNED_INT:I = 0x8

.field public static final REDUCE_AVG:I = 0x1

.field public static final REDUCE_MAX:I = 0x2

.field public static final REDUCE_MIN:I = 0x3

.field public static final REDUCE_SUM:I = 0x0

.field public static final REDUCE_SUM2:I = 0x4

.field public static final RNG_NORMAL:I = 0x1

.field public static final RNG_UNIFORM:I = 0x0

.field public static final ROTATE_180:I = 0x1

.field public static final ROTATE_90_CLOCKWISE:I = 0x0

.field public static final ROTATE_90_COUNTERCLOCKWISE:I = 0x2

.field public static final SORT_ASCENDING:I = 0x0

.field public static final SORT_DESCENDING:I = 0x10

.field public static final SORT_EVERY_COLUMN:I = 0x1

.field public static final SORT_EVERY_ROW:I = 0x0

.field public static final SVD_FULL_UV:I = 0x4

.field public static final SVD_MODIFY_A:I = 0x1

.field public static final SVD_NO_UV:I = 0x2

.field public static final StsAssert:I = -0xd7

.field public static final StsAutoTrace:I = -0x8

.field public static final StsBackTrace:I = -0x1

.field public static final StsBadArg:I = -0x5

.field public static final StsBadFlag:I = -0xce

.field public static final StsBadFunc:I = -0x6

.field public static final StsBadMask:I = -0xd0

.field public static final StsBadMemBlock:I = -0xd6

.field public static final StsBadPoint:I = -0xcf

.field public static final StsBadSize:I = -0xc9

.field public static final StsDivByZero:I = -0xca

.field public static final StsError:I = -0x2

.field public static final StsFilterOffsetErr:I = -0x1f

.field public static final StsFilterStructContentErr:I = -0x1d

.field public static final StsInplaceNotSupported:I = -0xcb

.field public static final StsInternal:I = -0x3

.field public static final StsKernelStructContentErr:I = -0x1e

.field public static final StsNoConv:I = -0x7

.field public static final StsNoMem:I = -0x4

.field public static final StsNotImplemented:I = -0xd5

.field public static final StsNullPtr:I = -0x1b

.field public static final StsObjectNotFound:I = -0xcc

.field public static final StsOk:I = 0x0

.field public static final StsOutOfRange:I = -0xd3

.field public static final StsParseError:I = -0xd4

.field public static final StsUnmatchedFormats:I = -0xcd

.field public static final StsUnmatchedSizes:I = -0xd1

.field public static final StsUnsupportedFormat:I = -0xd2

.field public static final StsVecLengthErr:I = -0x1c

.field public static final VERSION:Ljava/lang/String;

.field public static final VERSION_MAJOR:I

.field public static final VERSION_MINOR:I

.field public static final VERSION_REVISION:I

.field public static final VERSION_STATUS:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    invoke-static {}, Lorg/opencv/core/Core;->getVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/opencv/core/Core;->VERSION:Ljava/lang/String;

    .line 27
    invoke-static {}, Lorg/opencv/core/Core;->getNativeLibraryName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/opencv/core/Core;->NATIVE_LIBRARY_NAME:Ljava/lang/String;

    .line 28
    invoke-static {}, Lorg/opencv/core/Core;->getVersionMajorJ()I

    move-result v0

    sput v0, Lorg/opencv/core/Core;->VERSION_MAJOR:I

    .line 29
    invoke-static {}, Lorg/opencv/core/Core;->getVersionMinorJ()I

    move-result v0

    sput v0, Lorg/opencv/core/Core;->VERSION_MINOR:I

    .line 30
    invoke-static {}, Lorg/opencv/core/Core;->getVersionRevisionJ()I

    move-result v0

    sput v0, Lorg/opencv/core/Core;->VERSION_REVISION:I

    .line 31
    invoke-static {}, Lorg/opencv/core/Core;->getVersionStatusJ()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/opencv/core/Core;->VERSION_STATUS:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static LUT(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 1225
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->LUT_0(JJJ)V

    return-void
.end method

.method private static native LUT_0(JJJ)V
.end method

.method public static Mahalanobis(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)D
    .locals 6

    .line 4346
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->Mahalanobis_0(JJJ)D

    move-result-wide p0

    return-wide p0
.end method

.method private static native Mahalanobis_0(JJJ)D
.end method

.method public static PCABackProject(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 4280
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->PCABackProject_0(JJJJ)V

    return-void
.end method

.method private static native PCABackProject_0(JJJJ)V
.end method

.method public static PCACompute(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 4187
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->PCACompute_1(JJJ)V

    return-void
.end method

.method public static PCACompute(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)V
    .locals 8

    .line 4231
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v6, p3

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->PCACompute_2(JJJD)V

    return-void
.end method

.method public static PCACompute(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 7

    .line 4177
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->PCACompute_0(JJJI)V

    return-void
.end method

.method public static PCACompute2(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 4215
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->PCACompute2_1(JJJJ)V

    return-void
.end method

.method public static PCACompute2(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)V
    .locals 10

    .line 4248
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v8, p4

    invoke-static/range {v0 .. v9}, Lorg/opencv/core/Core;->PCACompute2_2(JJJJD)V

    return-void
.end method

.method public static PCACompute2(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 9

    .line 4204
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v8, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->PCACompute2_0(JJJJI)V

    return-void
.end method

.method private static native PCACompute2_0(JJJJI)V
.end method

.method private static native PCACompute2_1(JJJJ)V
.end method

.method private static native PCACompute2_2(JJJJD)V
.end method

.method private static native PCACompute_0(JJJI)V
.end method

.method private static native PCACompute_1(JJJ)V
.end method

.method private static native PCACompute_2(JJJD)V
.end method

.method public static PCAProject(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 4264
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->PCAProject_0(JJJJ)V

    return-void
.end method

.method private static native PCAProject_0(JJJJ)V
.end method

.method public static PSNR(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)D
    .locals 2

    .line 1691
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->PSNR_1(JJ)D

    move-result-wide p0

    return-wide p0
.end method

.method public static PSNR(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)D
    .locals 6

    .line 1668
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->PSNR_0(JJD)D

    move-result-wide p0

    return-wide p0
.end method

.method private static native PSNR_0(JJD)D
.end method

.method private static native PSNR_1(JJ)D
.end method

.method public static SVBackSubst(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 10

    .line 4325
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v8, p4, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v9}, Lorg/opencv/core/Core;->SVBackSubst_0(JJJJJ)V

    return-void
.end method

.method private static native SVBackSubst_0(JJJJJ)V
.end method

.method public static SVDecomp(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 4308
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->SVDecomp_1(JJJJ)V

    return-void
.end method

.method public static SVDecomp(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 9

    .line 4297
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v8, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->SVDecomp_0(JJJJI)V

    return-void
.end method

.method private static native SVDecomp_0(JJJJI)V
.end method

.method private static native SVDecomp_1(JJJJ)V
.end method

.method public static absdiff(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2848
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->absdiff_0(JJJ)V

    return-void
.end method

.method public static absdiff(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5972
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->absdiff_1(JDDDDJ)V

    return-void
.end method

.method private static native absdiff_0(JJJ)V
.end method

.method private static native absdiff_1(JDDDDJ)V
.end method

.method public static add(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 630
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->add_2(JJJ)V

    return-void
.end method

.method public static add(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 580
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->add_1(JJJJ)V

    return-void
.end method

.method public static add(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 9

    .line 529
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v8, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->add_0(JJJJI)V

    return-void
.end method

.method public static add(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5912
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->add_5(JDDDDJ)V

    return-void
.end method

.method public static add(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 16

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 5908
    iget-wide v1, v1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x0

    aget-wide v4, v3, v4

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x1

    aget-wide v6, v3, v6

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v8, 0x2

    aget-wide v8, v3, v8

    iget-object v0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v3, 0x3

    aget-wide v10, v0, v3

    move-object/from16 v0, p2

    iget-wide v12, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 v0, p3

    iget-wide v14, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v0, v1

    move-wide v2, v4

    move-wide v4, v6

    move-wide v6, v8

    move-wide v8, v10

    move-wide v10, v12

    move-wide v12, v14

    invoke-static/range {v0 .. v13}, Lorg/opencv/core/Core;->add_4(JDDDDJJ)V

    return-void
.end method

.method public static add(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 16

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 5904
    iget-wide v1, v1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x0

    aget-wide v4, v3, v4

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x1

    aget-wide v6, v3, v6

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v8, 0x2

    aget-wide v8, v3, v8

    iget-object v0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v3, 0x3

    aget-wide v10, v0, v3

    move-object/from16 v0, p2

    iget-wide v12, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 v0, p3

    iget-wide v14, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v0, v1

    move-wide v2, v4

    move-wide v4, v6

    move-wide v6, v8

    move-wide v8, v10

    move-wide v10, v12

    move-wide v12, v14

    move/from16 v14, p4

    invoke-static/range {v0 .. v14}, Lorg/opencv/core/Core;->add_3(JDDDDJJI)V

    return-void
.end method

.method public static addSamplesDataSearchPath(Ljava/lang/String;)V
    .locals 0

    .line 5869
    invoke-static {p0}, Lorg/opencv/core/Core;->addSamplesDataSearchPath_0(Ljava/lang/String;)V

    return-void
.end method

.method private static native addSamplesDataSearchPath_0(Ljava/lang/String;)V
.end method

.method public static addSamplesDataSearchSubDirectory(Ljava/lang/String;)V
    .locals 0

    .line 5886
    invoke-static {p0}, Lorg/opencv/core/Core;->addSamplesDataSearchSubDirectory_0(Ljava/lang/String;)V

    return-void
.end method

.method private static native addSamplesDataSearchSubDirectory_0(Ljava/lang/String;)V
.end method

.method public static addWeighted(Lorg/opencv/core/Mat;DLorg/opencv/core/Mat;DDLorg/opencv/core/Mat;)V
    .locals 12

    .line 1086
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p8

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v2, p1

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->addWeighted_1(JDJDDJ)V

    return-void
.end method

.method public static addWeighted(Lorg/opencv/core/Mat;DLorg/opencv/core/Mat;DDLorg/opencv/core/Mat;I)V
    .locals 13

    .line 1060
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p3

    iget-wide v4, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p8

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v2, p1

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    move/from16 v12, p9

    invoke-static/range {v0 .. v12}, Lorg/opencv/core/Core;->addWeighted_0(JDJDDJI)V

    return-void
.end method

.method private static native addWeighted_0(JDJDDJI)V
.end method

.method private static native addWeighted_1(JDJDDJ)V
.end method

.method private static native add_0(JJJJI)V
.end method

.method private static native add_1(JJJJ)V
.end method

.method private static native add_2(JJJ)V
.end method

.method private static native add_3(JDDDDJJI)V
.end method

.method private static native add_4(JDDDDJJ)V
.end method

.method private static native add_5(JDDDDJ)V
.end method

.method public static batchDistance(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;)V
    .locals 9

    .line 1801
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v7, p4, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->batchDistance_5(JJJIJ)V

    return-void
.end method

.method public static batchDistance(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;I)V
    .locals 10

    .line 1786
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v7, p4, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    move v9, p5

    invoke-static/range {v0 .. v9}, Lorg/opencv/core/Core;->batchDistance_4(JJJIJI)V

    return-void
.end method

.method public static batchDistance(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;II)V
    .locals 11

    .line 1770
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v7, p4, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-static/range {v0 .. v10}, Lorg/opencv/core/Core;->batchDistance_3(JJJIJII)V

    return-void
.end method

.method public static batchDistance(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;IILorg/opencv/core/Mat;)V
    .locals 13

    .line 1753
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p4

    iget-wide v7, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p7

    iget-wide v11, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v6, p3

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-static/range {v0 .. v12}, Lorg/opencv/core/Core;->batchDistance_2(JJJIJIIJ)V

    return-void
.end method

.method public static batchDistance(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;IILorg/opencv/core/Mat;I)V
    .locals 14

    .line 1735
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p2

    iget-wide v4, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p4

    iget-wide v7, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p7

    iget-wide v11, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v6, p3

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v13, p8

    invoke-static/range {v0 .. v13}, Lorg/opencv/core/Core;->batchDistance_1(JJJIJIIJI)V

    return-void
.end method

.method public static batchDistance(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;IILorg/opencv/core/Mat;IZ)V
    .locals 15

    .line 1716
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p1

    iget-wide v2, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p2

    iget-wide v4, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p4

    iget-wide v7, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p7

    iget-wide v11, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v6, p3

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v13, p8

    move/from16 v14, p9

    invoke-static/range {v0 .. v14}, Lorg/opencv/core/Core;->batchDistance_0(JJJIJIIJIZ)V

    return-void
.end method

.method private static native batchDistance_0(JJJIJIIJIZ)V
.end method

.method private static native batchDistance_1(JJJIJIIJI)V
.end method

.method private static native batchDistance_2(JJJIJIIJ)V
.end method

.method private static native batchDistance_3(JJJIJII)V
.end method

.method private static native batchDistance_4(JJJIJI)V
.end method

.method private static native batchDistance_5(JJJIJ)V
.end method

.method public static bitwise_and(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2644
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->bitwise_and_1(JJJ)V

    return-void
.end method

.method public static bitwise_and(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 2615
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->bitwise_and_0(JJJJ)V

    return-void
.end method

.method private static native bitwise_and_0(JJJJ)V
.end method

.method private static native bitwise_and_1(JJJ)V
.end method

.method public static bitwise_not(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 2812
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->bitwise_not_1(JJ)V

    return-void
.end method

.method public static bitwise_not(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2794
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->bitwise_not_0(JJJ)V

    return-void
.end method

.method private static native bitwise_not_0(JJJ)V
.end method

.method private static native bitwise_not_1(JJ)V
.end method

.method public static bitwise_or(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2706
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->bitwise_or_1(JJJ)V

    return-void
.end method

.method public static bitwise_or(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 2678
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->bitwise_or_0(JJJJ)V

    return-void
.end method

.method private static native bitwise_or_0(JJJJ)V
.end method

.method private static native bitwise_or_1(JJJ)V
.end method

.method public static bitwise_xor(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2770
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->bitwise_xor_1(JJJ)V

    return-void
.end method

.method public static bitwise_xor(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 2741
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->bitwise_xor_0(JJJJ)V

    return-void
.end method

.method private static native bitwise_xor_0(JJJJ)V
.end method

.method private static native bitwise_xor_1(JJJ)V
.end method

.method public static borderInterpolate(III)I
    .locals 0

    .line 372
    invoke-static {p0, p1, p2}, Lorg/opencv/core/Core;->borderInterpolate_0(III)I

    move-result p0

    return p0
.end method

.method private static native borderInterpolate_0(III)I
.end method

.method public static broadcast(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2479
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->broadcast_0(JJJ)V

    return-void
.end method

.method private static native broadcast_0(JJJ)V
.end method

.method public static calcCovarMatrix(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 7

    .line 4161
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->calcCovarMatrix_1(JJJI)V

    return-void
.end method

.method public static calcCovarMatrix(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;II)V
    .locals 8

    .line 4149
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    move v7, p4

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->calcCovarMatrix_0(JJJII)V

    return-void
.end method

.method private static native calcCovarMatrix_0(JJJII)V
.end method

.method private static native calcCovarMatrix_1(JJJI)V
.end method

.method public static cartToPolar(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 3183
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->cartToPolar_1(JJJJ)V

    return-void
.end method

.method public static cartToPolar(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Z)V
    .locals 9

    .line 3161
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v8, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->cartToPolar_0(JJJJZ)V

    return-void
.end method

.method private static native cartToPolar_0(JJJJZ)V
.end method

.method private static native cartToPolar_1(JJJJ)V
.end method

.method public static checkHardwareSupport(I)Z
    .locals 0

    .line 5648
    invoke-static {p0}, Lorg/opencv/core/Core;->checkHardwareSupport_0(I)Z

    move-result p0

    return p0
.end method

.method private static native checkHardwareSupport_0(I)Z
.end method

.method public static checkRange(Lorg/opencv/core/Mat;)Z
    .locals 2

    .line 3345
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->checkRange_4(J)Z

    move-result p0

    return p0
.end method

.method public static checkRange(Lorg/opencv/core/Mat;Z)Z
    .locals 2

    .line 3324
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1}, Lorg/opencv/core/Core;->checkRange_2(JZ)Z

    move-result p0

    return p0
.end method

.method public static checkRange(Lorg/opencv/core/Mat;ZD)Z
    .locals 2

    .line 3302
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1, p2, p3}, Lorg/opencv/core/Core;->checkRange_1(JZD)Z

    move-result p0

    return p0
.end method

.method public static checkRange(Lorg/opencv/core/Mat;ZDD)Z
    .locals 7

    .line 3279
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->checkRange_0(JZDD)Z

    move-result p0

    return p0
.end method

.method private static native checkRange_0(JZDD)Z
.end method

.method private static native checkRange_1(JZD)Z
.end method

.method private static native checkRange_2(JZ)Z
.end method

.method private static native checkRange_4(J)Z
.end method

.method public static compare(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 7

    .line 2940
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->compare_0(JJJI)V

    return-void
.end method

.method public static compare(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;I)V
    .locals 13

    .line 5981
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v12, p3

    invoke-static/range {v0 .. v12}, Lorg/opencv/core/Core;->compare_1(JDDDDJI)V

    return-void
.end method

.method private static native compare_0(JJJI)V
.end method

.method private static native compare_1(JDDDDJI)V
.end method

.method public static completeSymm(Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3729
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->completeSymm_1(J)V

    return-void
.end method

.method public static completeSymm(Lorg/opencv/core/Mat;Z)V
    .locals 2

    .line 3705
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1}, Lorg/opencv/core/Core;->completeSymm_0(JZ)V

    return-void
.end method

.method private static native completeSymm_0(JZ)V
.end method

.method private static native completeSymm_1(J)V
.end method

.method public static convertFp16(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1201
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->convertFp16_0(JJ)V

    return-void
.end method

.method private static native convertFp16_0(JJ)V
.end method

.method public static convertScaleAbs(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 1178
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->convertScaleAbs_2(JJ)V

    return-void
.end method

.method public static convertScaleAbs(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)V
    .locals 6

    .line 1150
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->convertScaleAbs_1(JJD)V

    return-void
.end method

.method public static convertScaleAbs(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DD)V
    .locals 8

    .line 1121
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide v6, p4

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->convertScaleAbs_0(JJDD)V

    return-void
.end method

.method private static native convertScaleAbs_0(JJDD)V
.end method

.method private static native convertScaleAbs_1(JJD)V
.end method

.method private static native convertScaleAbs_2(JJ)V
.end method

.method public static copyMakeBorder(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;IIIII)V
    .locals 9

    .line 472
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->copyMakeBorder_1(JJIIIII)V

    return-void
.end method

.method public static copyMakeBorder(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;IIIIILorg/opencv/core/Scalar;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p7

    .line 425
    iget-wide v2, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 v0, p1

    iget-wide v4, v0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x0

    aget-wide v9, v0, v6

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x1

    aget-wide v11, v0, v6

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v13, v0, v6

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v1, 0x3

    aget-wide v15, v0, v1

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-wide v0, v2

    move-wide v2, v4

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v0 .. v16}, Lorg/opencv/core/Core;->copyMakeBorder_0(JJIIIIIDDDD)V

    return-void
.end method

.method private static native copyMakeBorder_0(JJIIIIIDDDD)V
.end method

.method private static native copyMakeBorder_1(JJIIIII)V
.end method

.method public static copyTo(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2867
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->copyTo_0(JJJ)V

    return-void
.end method

.method private static native copyTo_0(JJJ)V
.end method

.method public static countNonZero(Lorg/opencv/core/Mat;)I
    .locals 2

    .line 1310
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->countNonZero_0(J)I

    move-result p0

    return p0
.end method

.method private static native countNonZero_0(J)I
.end method

.method public static cubeRoot(F)F
    .locals 0

    .line 273
    invoke-static {p0}, Lorg/opencv/core/Core;->cubeRoot_0(F)F

    move-result p0

    return p0
.end method

.method private static native cubeRoot_0(F)F
.end method

.method public static dct(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 5067
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->dct_1(JJ)V

    return-void
.end method

.method public static dct(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 5004
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->dct_0(JJI)V

    return-void
.end method

.method private static native dct_0(JJI)V
.end method

.method private static native dct_1(JJ)V
.end method

.method public static determinant(Lorg/opencv/core/Mat;)D
    .locals 2

    .line 3797
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->determinant_0(J)D

    move-result-wide v0

    return-wide v0
.end method

.method private static native determinant_0(J)D
.end method

.method public static dft(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 4882
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->dft_2(JJ)V

    return-void
.end method

.method public static dft(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 4706
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->dft_1(JJI)V

    return-void
.end method

.method public static dft(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;II)V
    .locals 6

    .line 4529
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->dft_0(JJII)V

    return-void
.end method

.method private static native dft_0(JJII)V
.end method

.method private static native dft_1(JJI)V
.end method

.method private static native dft_2(JJ)V
.end method

.method public static divide(DLorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 1000
    iget-wide v2, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v0, p0

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->divide_4(DJJ)V

    return-void
.end method

.method public static divide(DLorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 7

    .line 996
    iget-wide v2, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v0, p0

    move v6, p4

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->divide_3(DJJI)V

    return-void
.end method

.method public static divide(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 987
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->divide_2(JJJ)V

    return-void
.end method

.method public static divide(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)V
    .locals 8

    .line 956
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v6, p3

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->divide_1(JJJD)V

    return-void
.end method

.method public static divide(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DI)V
    .locals 9

    .line 924
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v6, p3

    move v8, p5

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->divide_0(JJJDI)V

    return-void
.end method

.method public static divide(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5963
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->divide_7(JDDDDJ)V

    return-void
.end method

.method public static divide(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;D)V
    .locals 14

    .line 5959
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    move-object/from16 p0, p2

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide/from16 v12, p3

    invoke-static/range {v0 .. v13}, Lorg/opencv/core/Core;->divide_6(JDDDDJD)V

    return-void
.end method

.method public static divide(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;DI)V
    .locals 15

    move-object/from16 v0, p1

    .line 5955
    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v3, 0x0

    aget-wide v3, p0, v3

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v5, 0x1

    aget-wide v5, p0, v5

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v7, 0x2

    aget-wide v7, p0, v7

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v0, 0x3

    aget-wide v9, p0, v0

    move-object/from16 p0, p2

    iget-wide v11, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v14, p5

    move-wide v0, v1

    move-wide v2, v3

    move-wide v4, v5

    move-wide v6, v7

    move-wide v8, v9

    move-wide v10, v11

    move-wide/from16 v12, p3

    invoke-static/range {v0 .. v14}, Lorg/opencv/core/Core;->divide_5(JDDDDJDI)V

    return-void
.end method

.method private static native divide_0(JJJDI)V
.end method

.method private static native divide_1(JJJD)V
.end method

.method private static native divide_2(JJJ)V
.end method

.method private static native divide_3(DJJI)V
.end method

.method private static native divide_4(DJJ)V
.end method

.method private static native divide_5(JDDDDJDI)V
.end method

.method private static native divide_6(JDDDDJD)V
.end method

.method private static native divide_7(JDDDDJ)V
.end method

.method public static eigen(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)Z
    .locals 2

    .line 4107
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->eigen_1(JJ)Z

    move-result p0

    return p0
.end method

.method public static eigen(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)Z
    .locals 6

    .line 4083
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->eigen_0(JJJ)Z

    move-result p0

    return p0
.end method

.method public static eigenNonSymmetric(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 4131
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->eigenNonSymmetric_0(JJJ)V

    return-void
.end method

.method private static native eigenNonSymmetric_0(JJJ)V
.end method

.method private static native eigen_0(JJJ)Z
.end method

.method private static native eigen_1(JJ)Z
.end method

.method public static exp(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3058
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->exp_0(JJ)V

    return-void
.end method

.method private static native exp_0(JJ)V
.end method

.method public static extractChannel(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2391
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->extractChannel_0(JJI)V

    return-void
.end method

.method private static native extractChannel_0(JJI)V
.end method

.method public static fastAtan2(FF)F
    .locals 0

    .line 291
    invoke-static {p0, p1}, Lorg/opencv/core/Core;->fastAtan2_0(FF)F

    move-result p0

    return p0
.end method

.method private static native fastAtan2_0(FF)F
.end method

.method public static findFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 5839
    invoke-static {p0}, Lorg/opencv/core/Core;->findFile_2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static findFile(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    .line 5813
    invoke-static {p0, p1}, Lorg/opencv/core/Core;->findFile_1(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static findFile(Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 0

    .line 5786
    invoke-static {p0, p1, p2}, Lorg/opencv/core/Core;->findFile_0(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static findFileOrKeep(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 5852
    invoke-static {p0}, Lorg/opencv/core/Core;->findFileOrKeep_1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static findFileOrKeep(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    .line 5848
    invoke-static {p0, p1}, Lorg/opencv/core/Core;->findFileOrKeep_0(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static native findFileOrKeep_0(Ljava/lang/String;Z)Ljava/lang/String;
.end method

.method private static native findFileOrKeep_1(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native findFile_0(Ljava/lang/String;ZZ)Ljava/lang/String;
.end method

.method private static native findFile_1(Ljava/lang/String;Z)Ljava/lang/String;
.end method

.method private static native findFile_2(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static findNonZero(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 1362
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->findNonZero_0(JJ)V

    return-void
.end method

.method private static native findNonZero_0(JJ)V
.end method

.method public static flip(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2449
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->flip_0(JJI)V

    return-void
.end method

.method public static flipND(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2464
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->flipND_0(JJI)V

    return-void
.end method

.method private static native flipND_0(JJI)V
.end method

.method private static native flip_0(JJI)V
.end method

.method public static gemm(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DLorg/opencv/core/Mat;DLorg/opencv/core/Mat;)V
    .locals 12

    .line 3437
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p4

    iget-wide v6, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p7

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide/from16 v8, p5

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->gemm_1(JJDJDJ)V

    return-void
.end method

.method public static gemm(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DLorg/opencv/core/Mat;DLorg/opencv/core/Mat;I)V
    .locals 13

    .line 3405
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p4

    iget-wide v6, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p7

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide/from16 v8, p5

    move/from16 v12, p8

    invoke-static/range {v0 .. v12}, Lorg/opencv/core/Core;->gemm_0(JJDJDJI)V

    return-void
.end method

.method private static native gemm_0(JJDJDJI)V
.end method

.method private static native gemm_1(JJDJDJ)V
.end method

.method public static getBuildInformation()Ljava/lang/String;
    .locals 1

    .line 5510
    invoke-static {}, Lorg/opencv/core/Core;->getBuildInformation_0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native getBuildInformation_0()Ljava/lang/String;
.end method

.method public static getCPUFeaturesLine()Ljava/lang/String;
    .locals 1

    .line 5693
    invoke-static {}, Lorg/opencv/core/Core;->getCPUFeaturesLine_0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native getCPUFeaturesLine_0()Ljava/lang/String;
.end method

.method public static getCPUTickCount()J
    .locals 2

    .line 5629
    invoke-static {}, Lorg/opencv/core/Core;->getCPUTickCount_0()J

    move-result-wide v0

    return-wide v0
.end method

.method private static native getCPUTickCount_0()J
.end method

.method public static getDefaultAlgorithmHint()I
    .locals 1

    .line 5715
    invoke-static {}, Lorg/opencv/core/Core;->getDefaultAlgorithmHint_0()I

    move-result v0

    return v0
.end method

.method private static native getDefaultAlgorithmHint_0()I
.end method

.method public static getHardwareFeatureName(I)Ljava/lang/String;
    .locals 0

    .line 5664
    invoke-static {p0}, Lorg/opencv/core/Core;->getHardwareFeatureName_0(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static native getHardwareFeatureName_0(I)Ljava/lang/String;
.end method

.method public static getIppVersion()Ljava/lang/String;
    .locals 1

    .line 322
    invoke-static {}, Lorg/opencv/core/Core;->getIppVersion_0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native getIppVersion_0()Ljava/lang/String;
.end method

.method private static getNativeLibraryName()Ljava/lang/String;
    .locals 1

    .line 20
    const-string v0, "opencv_java4110"

    return-object v0
.end method

.method public static getNumThreads()I
    .locals 1

    .line 5455
    invoke-static {}, Lorg/opencv/core/Core;->getNumThreads_0()I

    move-result v0

    return v0
.end method

.method private static native getNumThreads_0()I
.end method

.method public static getNumberOfCPUs()I
    .locals 1

    .line 5706
    invoke-static {}, Lorg/opencv/core/Core;->getNumberOfCPUs_0()I

    move-result v0

    return v0
.end method

.method private static native getNumberOfCPUs_0()I
.end method

.method public static getOptimalDFTSize(I)I
    .locals 0

    .line 5177
    invoke-static {p0}, Lorg/opencv/core/Core;->getOptimalDFTSize_0(I)I

    move-result p0

    return p0
.end method

.method private static native getOptimalDFTSize_0(I)I
.end method

.method public static getThreadNum()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5493
    invoke-static {}, Lorg/opencv/core/Core;->getThreadNum_0()I

    move-result v0

    return v0
.end method

.method private static native getThreadNum_0()I
.end method

.method public static getTickCount()J
    .locals 2

    .line 5584
    invoke-static {}, Lorg/opencv/core/Core;->getTickCount_0()J

    move-result-wide v0

    return-wide v0
.end method

.method private static native getTickCount_0()J
.end method

.method public static getTickFrequency()D
    .locals 2

    .line 5606
    invoke-static {}, Lorg/opencv/core/Core;->getTickFrequency_0()D

    move-result-wide v0

    return-wide v0
.end method

.method private static native getTickFrequency_0()D
.end method

.method private static getVersion()Ljava/lang/String;
    .locals 1

    .line 19
    const-string v0, "4.11.0"

    return-object v0
.end method

.method public static getVersionMajor()I
    .locals 1

    .line 5540
    invoke-static {}, Lorg/opencv/core/Core;->getVersionMajor_0()I

    move-result v0

    return v0
.end method

.method private static getVersionMajorJ()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method private static native getVersionMajor_0()I
.end method

.method public static getVersionMinor()I
    .locals 1

    .line 5553
    invoke-static {}, Lorg/opencv/core/Core;->getVersionMinor_0()I

    move-result v0

    return v0
.end method

.method private static getVersionMinorJ()I
    .locals 1

    const/16 v0, 0xb

    return v0
.end method

.method private static native getVersionMinor_0()I
.end method

.method public static getVersionRevision()I
    .locals 1

    .line 5566
    invoke-static {}, Lorg/opencv/core/Core;->getVersionRevision_0()I

    move-result v0

    return v0
.end method

.method private static getVersionRevisionJ()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private static native getVersionRevision_0()I
.end method

.method private static getVersionStatusJ()Ljava/lang/String;
    .locals 1

    .line 24
    const-string v0, ""

    return-object v0
.end method

.method public static getVersionString()Ljava/lang/String;
    .locals 1

    .line 5527
    invoke-static {}, Lorg/opencv/core/Core;->getVersionString_0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native getVersionString_0()Ljava/lang/String;
.end method

.method public static hasNonZero(Lorg/opencv/core/Mat;)Z
    .locals 2

    .line 1276
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->hasNonZero_0(J)Z

    move-result p0

    return p0
.end method

.method private static native hasNonZero_0(J)Z
.end method

.method public static hconcat(Ljava/util/List;Lorg/opencv/core/Mat;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;",
            "Lorg/opencv/core/Mat;",
            ")V"
        }
    .end annotation

    .line 2551
    invoke-static {p0}, Lorg/opencv/utils/Converters;->vector_Mat_to_Mat(Ljava/util/List;)Lorg/opencv/core/Mat;

    move-result-object p0

    .line 2552
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->hconcat_0(JJ)V

    return-void
.end method

.method private static native hconcat_0(JJ)V
.end method

.method public static idct(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 5097
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->idct_1(JJ)V

    return-void
.end method

.method public static idct(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 5085
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->idct_0(JJI)V

    return-void
.end method

.method private static native idct_0(JJI)V
.end method

.method private static native idct_1(JJ)V
.end method

.method public static idft(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 4935
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->idft_2(JJ)V

    return-void
.end method

.method public static idft(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 4920
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->idft_1(JJI)V

    return-void
.end method

.method public static idft(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;II)V
    .locals 6

    .line 4904
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->idft_0(JJII)V

    return-void
.end method

.method private static native idft_0(JJII)V
.end method

.method private static native idft_1(JJI)V
.end method

.method private static native idft_2(JJ)V
.end method

.method public static inRange(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 24

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p0

    .line 2904
    iget-wide v2, v2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object v4, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v5, 0x0

    aget-wide v6, v4, v5

    iget-object v4, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v8, 0x1

    aget-wide v9, v4, v8

    iget-object v4, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v11, 0x2

    aget-wide v12, v4, v11

    iget-object v0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x3

    aget-wide v14, v0, v4

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    aget-wide v16, v0, v5

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    aget-wide v18, v0, v8

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    aget-wide v20, v0, v11

    iget-object v0, v1, Lorg/opencv/core/Scalar;->val:[D

    aget-wide v4, v0, v4

    move-object/from16 v0, p3

    iget-wide v0, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide/from16 v22, v18

    move-wide/from16 v18, v0

    move-wide v0, v2

    move-wide v2, v6

    move-wide v6, v12

    move-wide/from16 v12, v22

    move-wide/from16 v22, v16

    move-wide/from16 v16, v4

    move-wide v4, v9

    move-wide/from16 v10, v22

    move-wide v8, v14

    move-wide/from16 v14, v20

    invoke-static/range {v0 .. v19}, Lorg/opencv/core/Core;->inRange_0(JDDDDDDDDJ)V

    return-void
.end method

.method private static native inRange_0(JDDDDDDDDJ)V
.end method

.method public static insertChannel(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2407
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->insertChannel_0(JJI)V

    return-void
.end method

.method private static native insertChannel_0(JJI)V
.end method

.method public static invert(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)D
    .locals 2

    .line 3881
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->invert_1(JJ)D

    move-result-wide p0

    return-wide p0
.end method

.method public static invert(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)D
    .locals 2

    .line 3851
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->invert_0(JJI)D

    move-result-wide p0

    return-wide p0
.end method

.method private static native invert_0(JJI)D
.end method

.method private static native invert_1(JJ)D
.end method

.method public static kmeans(Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;Lorg/opencv/core/TermCriteria;II)D
    .locals 11

    .line 5376
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v3, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget v5, p3, Lorg/opencv/core/TermCriteria;->type:I

    iget v6, p3, Lorg/opencv/core/TermCriteria;->maxCount:I

    iget-wide v7, p3, Lorg/opencv/core/TermCriteria;->epsilon:D

    move v2, p1

    move v9, p4

    move/from16 v10, p5

    invoke-static/range {v0 .. v10}, Lorg/opencv/core/Core;->kmeans_1(JIJIIDII)D

    move-result-wide p0

    return-wide p0
.end method

.method public static kmeans(Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;Lorg/opencv/core/TermCriteria;IILorg/opencv/core/Mat;)D
    .locals 13

    move-object/from16 v0, p3

    .line 5325
    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v3, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget v5, v0, Lorg/opencv/core/TermCriteria;->type:I

    iget v6, v0, Lorg/opencv/core/TermCriteria;->maxCount:I

    iget-wide v7, v0, Lorg/opencv/core/TermCriteria;->epsilon:D

    move-object/from16 p0, p6

    iget-wide v11, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v9, p4

    move/from16 v10, p5

    move-wide v0, v1

    move v2, p1

    invoke-static/range {v0 .. v12}, Lorg/opencv/core/Core;->kmeans_0(JIJIIDIIJ)D

    move-result-wide p0

    return-wide p0
.end method

.method private static native kmeans_0(JIJIIDIIJ)D
.end method

.method private static native kmeans_1(JIJIIDII)D
.end method

.method public static log(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3079
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->log_0(JJ)V

    return-void
.end method

.method private static native log_0(JJ)V
.end method

.method public static magnitude(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 3250
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->magnitude_0(JJJ)V

    return-void
.end method

.method private static native magnitude_0(JJJ)V
.end method

.method public static max(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2982
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->max_0(JJJ)V

    return-void
.end method

.method public static max(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5999
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->max_1(JDDDDJ)V

    return-void
.end method

.method private static native max_0(JJJ)V
.end method

.method private static native max_1(JDDDDJ)V
.end method

.method public static mean(Lorg/opencv/core/Mat;)Lorg/opencv/core/Scalar;
    .locals 3

    .line 1400
    new-instance v0, Lorg/opencv/core/Scalar;

    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v1, v2}, Lorg/opencv/core/Core;->mean_1(J)[D

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/opencv/core/Scalar;-><init>([D)V

    return-object v0
.end method

.method public static mean(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)Lorg/opencv/core/Scalar;
    .locals 3

    .line 1384
    new-instance v0, Lorg/opencv/core/Scalar;

    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v1, v2, p0, p1}, Lorg/opencv/core/Core;->mean_0(JJ)[D

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/opencv/core/Scalar;-><init>([D)V

    return-object v0
.end method

.method public static meanStdDev(Lorg/opencv/core/Mat;Lorg/opencv/core/MatOfDouble;Lorg/opencv/core/MatOfDouble;)V
    .locals 6

    .line 1458
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->meanStdDev_1(JJJ)V

    return-void
.end method

.method public static meanStdDev(Lorg/opencv/core/Mat;Lorg/opencv/core/MatOfDouble;Lorg/opencv/core/MatOfDouble;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 1432
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->meanStdDev_0(JJJJ)V

    return-void
.end method

.method private static native meanStdDev_0(JJJJ)V
.end method

.method private static native meanStdDev_1(JJJ)V
.end method

.method private static native mean_0(JJ)[D
.end method

.method private static native mean_1(J)[D
.end method

.method public static merge(Ljava/util/List;Lorg/opencv/core/Mat;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;",
            "Lorg/opencv/core/Mat;",
            ")V"
        }
    .end annotation

    .line 2331
    invoke-static {p0}, Lorg/opencv/utils/Converters;->vector_Mat_to_Mat(Ljava/util/List;)Lorg/opencv/core/Mat;

    move-result-object p0

    .line 2332
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->merge_0(JJ)V

    return-void
.end method

.method private static native merge_0(JJ)V
.end method

.method public static min(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 2961
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->min_0(JJJ)V

    return-void
.end method

.method public static min(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5990
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->min_1(JDDDDJ)V

    return-void
.end method

.method public static minMaxLoc(Lorg/opencv/core/Mat;)Lorg/opencv/core/Core$MinMaxLocResult;
    .locals 1

    const/4 v0, 0x0

    .line 6041
    invoke-static {p0, v0}, Lorg/opencv/core/Core;->minMaxLoc(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)Lorg/opencv/core/Core$MinMaxLocResult;

    move-result-object p0

    return-object p0
.end method

.method public static minMaxLoc(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)Lorg/opencv/core/Core$MinMaxLocResult;
    .locals 3

    .line 6023
    new-instance v0, Lorg/opencv/core/Core$MinMaxLocResult;

    invoke-direct {v0}, Lorg/opencv/core/Core$MinMaxLocResult;-><init>()V

    if-eqz p1, :cond_0

    .line 6026
    iget-wide v1, p1, Lorg/opencv/core/Mat;->nativeObj:J

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    .line 6028
    :goto_0
    iget-wide p0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {p0, p1, v1, v2}, Lorg/opencv/core/Core;->n_minMaxLocManual(JJ)[D

    move-result-object p0

    const/4 p1, 0x0

    .line 6029
    aget-wide v1, p0, p1

    iput-wide v1, v0, Lorg/opencv/core/Core$MinMaxLocResult;->minVal:D

    const/4 p1, 0x1

    .line 6030
    aget-wide v1, p0, p1

    iput-wide v1, v0, Lorg/opencv/core/Core$MinMaxLocResult;->maxVal:D

    .line 6031
    iget-object p1, v0, Lorg/opencv/core/Core$MinMaxLocResult;->minLoc:Lorg/opencv/core/Point;

    const/4 v1, 0x2

    aget-wide v1, p0, v1

    iput-wide v1, p1, Lorg/opencv/core/Point;->x:D

    .line 6032
    iget-object p1, v0, Lorg/opencv/core/Core$MinMaxLocResult;->minLoc:Lorg/opencv/core/Point;

    const/4 v1, 0x3

    aget-wide v1, p0, v1

    iput-wide v1, p1, Lorg/opencv/core/Point;->y:D

    .line 6033
    iget-object p1, v0, Lorg/opencv/core/Core$MinMaxLocResult;->maxLoc:Lorg/opencv/core/Point;

    const/4 v1, 0x4

    aget-wide v1, p0, v1

    iput-wide v1, p1, Lorg/opencv/core/Point;->x:D

    .line 6034
    iget-object p1, v0, Lorg/opencv/core/Core$MinMaxLocResult;->maxLoc:Lorg/opencv/core/Point;

    const/4 v1, 0x5

    aget-wide v1, p0, v1

    iput-wide v1, p1, Lorg/opencv/core/Point;->y:D

    return-object v0
.end method

.method private static native min_0(JJJ)V
.end method

.method private static native min_1(JDDDDJ)V
.end method

.method public static mixChannels(Ljava/util/List;Ljava/util/List;Lorg/opencv/core/MatOfInt;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;",
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;",
            "Lorg/opencv/core/MatOfInt;",
            ")V"
        }
    .end annotation

    .line 2372
    invoke-static {p0}, Lorg/opencv/utils/Converters;->vector_Mat_to_Mat(Ljava/util/List;)Lorg/opencv/core/Mat;

    move-result-object p0

    .line 2373
    invoke-static {p1}, Lorg/opencv/utils/Converters;->vector_Mat_to_Mat(Ljava/util/List;)Lorg/opencv/core/Mat;

    move-result-object p1

    .line 2375
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->mixChannels_0(JJJ)V

    return-void
.end method

.method private static native mixChannels_0(JJJ)V
.end method

.method public static mulSpectrums(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 7

    .line 5145
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->mulSpectrums_1(JJJI)V

    return-void
.end method

.method public static mulSpectrums(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;IZ)V
    .locals 8

    .line 5124
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    move v7, p4

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->mulSpectrums_0(JJJIZ)V

    return-void
.end method

.method private static native mulSpectrums_0(JJJIZ)V
.end method

.method private static native mulSpectrums_1(JJJI)V
.end method

.method public static mulTransposed(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Z)V
    .locals 2

    .line 3568
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->mulTransposed_3(JJZ)V

    return-void
.end method

.method public static mulTransposed(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ZLorg/opencv/core/Mat;)V
    .locals 7

    .line 3538
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v5, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->mulTransposed_2(JJZJ)V

    return-void
.end method

.method public static mulTransposed(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ZLorg/opencv/core/Mat;D)V
    .locals 9

    .line 3507
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v5, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move-wide v7, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->mulTransposed_1(JJZJD)V

    return-void
.end method

.method public static mulTransposed(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ZLorg/opencv/core/Mat;DI)V
    .locals 10

    .line 3475
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v5, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move-wide v7, p4

    move/from16 v9, p6

    invoke-static/range {v0 .. v9}, Lorg/opencv/core/Core;->mulTransposed_0(JJZJDI)V

    return-void
.end method

.method private static native mulTransposed_0(JJZJDI)V
.end method

.method private static native mulTransposed_1(JJZJD)V
.end method

.method private static native mulTransposed_2(JJZJ)V
.end method

.method private static native mulTransposed_3(JJZ)V
.end method

.method public static multiply(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 886
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->multiply_2(JJJ)V

    return-void
.end method

.method public static multiply(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)V
    .locals 8

    .line 859
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v6, p3

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->multiply_1(JJJD)V

    return-void
.end method

.method public static multiply(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DI)V
    .locals 9

    .line 831
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v6, p3

    move v8, p5

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->multiply_0(JJJDI)V

    return-void
.end method

.method public static multiply(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5946
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->multiply_5(JDDDDJ)V

    return-void
.end method

.method public static multiply(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;D)V
    .locals 14

    .line 5942
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    move-object/from16 p0, p2

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide/from16 v12, p3

    invoke-static/range {v0 .. v13}, Lorg/opencv/core/Core;->multiply_4(JDDDDJD)V

    return-void
.end method

.method public static multiply(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;DI)V
    .locals 15

    move-object/from16 v0, p1

    .line 5938
    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v3, 0x0

    aget-wide v3, p0, v3

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v5, 0x1

    aget-wide v5, p0, v5

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v7, 0x2

    aget-wide v7, p0, v7

    iget-object p0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v0, 0x3

    aget-wide v9, p0, v0

    move-object/from16 p0, p2

    iget-wide v11, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move/from16 v14, p5

    move-wide v0, v1

    move-wide v2, v3

    move-wide v4, v5

    move-wide v6, v7

    move-wide v8, v9

    move-wide v10, v11

    move-wide/from16 v12, p3

    invoke-static/range {v0 .. v14}, Lorg/opencv/core/Core;->multiply_3(JDDDDJDI)V

    return-void
.end method

.method private static native multiply_0(JJJDI)V
.end method

.method private static native multiply_1(JJJD)V
.end method

.method private static native multiply_2(JJJ)V
.end method

.method private static native multiply_3(JDDDDJDI)V
.end method

.method private static native multiply_4(JDDDDJD)V
.end method

.method private static native multiply_5(JDDDDJ)V
.end method

.method private static native n_minMaxLocManual(JJ)[D
.end method

.method public static norm(Lorg/opencv/core/Mat;)D
    .locals 2

    .line 1586
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->norm_2(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public static norm(Lorg/opencv/core/Mat;I)D
    .locals 2

    .line 1546
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1}, Lorg/opencv/core/Core;->norm_1(JI)D

    move-result-wide p0

    return-wide p0
.end method

.method public static norm(Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;)D
    .locals 4

    .line 1505
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1, v2, v3}, Lorg/opencv/core/Core;->norm_0(JIJ)D

    move-result-wide p0

    return-wide p0
.end method

.method public static norm(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)D
    .locals 2

    .line 1639
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->norm_5(JJ)D

    move-result-wide p0

    return-wide p0
.end method

.method public static norm(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)D
    .locals 2

    .line 1624
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->norm_4(JJI)D

    move-result-wide p0

    return-wide p0
.end method

.method public static norm(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;ILorg/opencv/core/Mat;)D
    .locals 7

    .line 1608
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v5, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->norm_3(JJIJ)D

    move-result-wide p0

    return-wide p0
.end method

.method private static native norm_0(JIJ)D
.end method

.method private static native norm_1(JI)D
.end method

.method private static native norm_2(J)D
.end method

.method private static native norm_3(JJIJ)D
.end method

.method private static native norm_4(JJI)D
.end method

.method private static native norm_5(JJ)D
.end method

.method public static normalize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 2169
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->normalize_5(JJ)V

    return-void
.end method

.method public static normalize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;D)V
    .locals 6

    .line 2111
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->normalize_4(JJD)V

    return-void
.end method

.method public static normalize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DD)V
    .locals 8

    .line 2052
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide v6, p4

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->normalize_3(JJDD)V

    return-void
.end method

.method public static normalize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DDI)V
    .locals 9

    .line 1992
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide v6, p4

    move v8, p6

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->normalize_2(JJDDI)V

    return-void
.end method

.method public static normalize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DDII)V
    .locals 10

    .line 1931
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide v6, p4

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v0 .. v9}, Lorg/opencv/core/Core;->normalize_1(JJDDII)V

    return-void
.end method

.method public static normalize(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;DDIILorg/opencv/core/Mat;)V
    .locals 12

    .line 1869
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 p0, p8

    iget-wide v10, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v4, p2

    move-wide/from16 v6, p4

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->normalize_0(JJDDIIJ)V

    return-void
.end method

.method private static native normalize_0(JJDDIIJ)V
.end method

.method private static native normalize_1(JJDDII)V
.end method

.method private static native normalize_2(JJDDI)V
.end method

.method private static native normalize_3(JJDD)V
.end method

.method private static native normalize_4(JJD)V
.end method

.method private static native normalize_5(JJ)V
.end method

.method public static patchNaNs(Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3367
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->patchNaNs_1(J)V

    return-void
.end method

.method public static patchNaNs(Lorg/opencv/core/Mat;D)V
    .locals 2

    .line 3359
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1, p2}, Lorg/opencv/core/Core;->patchNaNs_0(JD)V

    return-void
.end method

.method private static native patchNaNs_0(JD)V
.end method

.method private static native patchNaNs_1(J)V
.end method

.method public static perspectiveTransform(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 3675
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->perspectiveTransform_0(JJJ)V

    return-void
.end method

.method private static native perspectiveTransform_0(JJJ)V
.end method

.method public static phase(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 3229
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->phase_1(JJJ)V

    return-void
.end method

.method public static phase(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Z)V
    .locals 7

    .line 3209
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->phase_0(JJJZ)V

    return-void
.end method

.method private static native phase_0(JJJZ)V
.end method

.method private static native phase_1(JJJ)V
.end method

.method public static polarToCart(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 3133
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->polarToCart_1(JJJJ)V

    return-void
.end method

.method public static polarToCart(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Z)V
    .locals 9

    .line 3109
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v8, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->polarToCart_0(JJJJZ)V

    return-void
.end method

.method private static native polarToCart_0(JJJJZ)V
.end method

.method private static native polarToCart_1(JJJJ)V
.end method

.method public static pow(Lorg/opencv/core/Mat;DLorg/opencv/core/Mat;)V
    .locals 6

    .line 3034
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->pow_0(JDJ)V

    return-void
.end method

.method private static native pow_0(JDJ)V
.end method

.method public static randShuffle(Lorg/opencv/core/Mat;)V
    .locals 2

    .line 5268
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->randShuffle_2(J)V

    return-void
.end method

.method public static randShuffle(Lorg/opencv/core/Mat;D)V
    .locals 2

    .line 5254
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p1, p2}, Lorg/opencv/core/Core;->randShuffle_0(JD)V

    return-void
.end method

.method private static native randShuffle_0(JD)V
.end method

.method private static native randShuffle_2(J)V
.end method

.method public static randn(Lorg/opencv/core/Mat;DD)V
    .locals 6

    .line 5234
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->randn_0(JDD)V

    return-void
.end method

.method private static native randn_0(JDD)V
.end method

.method public static randu(Lorg/opencv/core/Mat;DD)V
    .locals 6

    .line 5213
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->randu_0(JDD)V

    return-void
.end method

.method private static native randu_0(JDD)V
.end method

.method public static reduce(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;II)V
    .locals 6

    .line 2315
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->reduce_1(JJII)V

    return-void
.end method

.method public static reduce(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;III)V
    .locals 7

    .line 2287
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->reduce_0(JJIII)V

    return-void
.end method

.method public static reduceArgMax(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2253
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->reduceArgMax_1(JJI)V

    return-void
.end method

.method public static reduceArgMax(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;IZ)V
    .locals 6

    .line 2235
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->reduceArgMax_0(JJIZ)V

    return-void
.end method

.method private static native reduceArgMax_0(JJIZ)V
.end method

.method private static native reduceArgMax_1(JJI)V
.end method

.method public static reduceArgMin(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2211
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->reduceArgMin_1(JJI)V

    return-void
.end method

.method public static reduceArgMin(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;IZ)V
    .locals 6

    .line 2193
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->reduceArgMin_0(JJIZ)V

    return-void
.end method

.method private static native reduceArgMin_0(JJIZ)V
.end method

.method private static native reduceArgMin_1(JJI)V
.end method

.method private static native reduce_0(JJIII)V
.end method

.method private static native reduce_1(JJII)V
.end method

.method public static repeat(Lorg/opencv/core/Mat;IILorg/opencv/core/Mat;)V
    .locals 6

    .line 2523
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v2, p1

    move v3, p2

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->repeat_0(JIIJ)V

    return-void
.end method

.method private static native repeat_0(JIIJ)V
.end method

.method public static rotate(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 2500
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->rotate_0(JJI)V

    return-void
.end method

.method private static native rotate_0(JJI)V
.end method

.method public static scaleAdd(Lorg/opencv/core/Mat;DLorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 1028
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p3, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p4, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v2, p1

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->scaleAdd_0(JDJJ)V

    return-void
.end method

.method private static native scaleAdd_0(JDJJ)V
.end method

.method public static setErrorVerbosity(Z)V
    .locals 0

    .line 5895
    invoke-static {p0}, Lorg/opencv/core/Core;->setErrorVerbosity_0(Z)V

    return-void
.end method

.method private static native setErrorVerbosity_0(Z)V
.end method

.method public static setIdentity(Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3773
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1}, Lorg/opencv/core/Core;->setIdentity_1(J)V

    return-void
.end method

.method public static setIdentity(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;)V
    .locals 10

    .line 3754
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    invoke-static/range {v0 .. v9}, Lorg/opencv/core/Core;->setIdentity_0(JDDDD)V

    return-void
.end method

.method private static native setIdentity_0(JDDDD)V
.end method

.method private static native setIdentity_1(J)V
.end method

.method public static setNumThreads(I)V
    .locals 0

    .line 5416
    invoke-static {p0}, Lorg/opencv/core/Core;->setNumThreads_0(I)V

    return-void
.end method

.method private static native setNumThreads_0(I)V
.end method

.method public static setRNGSeed(I)V
    .locals 0

    .line 5193
    invoke-static {p0}, Lorg/opencv/core/Core;->setRNGSeed_0(I)V

    return-void
.end method

.method private static native setRNGSeed_0(I)V
.end method

.method public static setUseIPP(Z)V
    .locals 0

    .line 313
    invoke-static {p0}, Lorg/opencv/core/Core;->setUseIPP_0(Z)V

    return-void
.end method

.method private static native setUseIPP_0(Z)V
.end method

.method public static setUseIPP_NotExact(Z)V
    .locals 0

    .line 340
    invoke-static {p0}, Lorg/opencv/core/Core;->setUseIPP_NotExact_0(Z)V

    return-void
.end method

.method private static native setUseIPP_NotExact_0(Z)V
.end method

.method public static setUseOptimized(Z)V
    .locals 0

    .line 5738
    invoke-static {p0}, Lorg/opencv/core/Core;->setUseOptimized_0(Z)V

    return-void
.end method

.method private static native setUseOptimized_0(Z)V
.end method

.method public static solve(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)Z
    .locals 6

    .line 3941
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->solve_1(JJJ)Z

    move-result p0

    return p0
.end method

.method public static solve(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)Z
    .locals 7

    .line 3914
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    move v6, p3

    invoke-static/range {v0 .. v6}, Lorg/opencv/core/Core;->solve_0(JJJI)Z

    move-result p0

    return p0
.end method

.method public static solveCubic(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)I
    .locals 2

    .line 4021
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->solveCubic_0(JJ)I

    move-result p0

    return p0
.end method

.method private static native solveCubic_0(JJ)I
.end method

.method public static solvePoly(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)D
    .locals 2

    .line 4053
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->solvePoly_1(JJ)D

    move-result-wide p0

    return-wide p0
.end method

.method public static solvePoly(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)D
    .locals 2

    .line 4040
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->solvePoly_0(JJI)D

    move-result-wide p0

    return-wide p0
.end method

.method private static native solvePoly_0(JJI)D
.end method

.method private static native solvePoly_1(JJ)D
.end method

.method private static native solve_0(JJJI)Z
.end method

.method private static native solve_1(JJJ)Z
.end method

.method public static sort(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 3964
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->sort_0(JJI)V

    return-void
.end method

.method public static sortIdx(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 2

    .line 3992
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1, p2}, Lorg/opencv/core/Core;->sortIdx_0(JJI)V

    return-void
.end method

.method private static native sortIdx_0(JJI)V
.end method

.method private static native sort_0(JJI)V
.end method

.method public static split(Lorg/opencv/core/Mat;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/opencv/core/Mat;",
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;)V"
        }
    .end annotation

    .line 2346
    new-instance v0, Lorg/opencv/core/Mat;

    invoke-direct {v0}, Lorg/opencv/core/Mat;-><init>()V

    .line 2347
    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v3, v0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v1, v2, v3, v4}, Lorg/opencv/core/Core;->split_0(JJ)V

    .line 2348
    invoke-static {v0, p1}, Lorg/opencv/utils/Converters;->Mat_to_vector_Mat(Lorg/opencv/core/Mat;Ljava/util/List;)V

    .line 2349
    invoke-virtual {v0}, Lorg/opencv/core/Mat;->release()V

    return-void
.end method

.method private static native split_0(JJ)V
.end method

.method public static sqrt(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3001
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->sqrt_0(JJ)V

    return-void
.end method

.method private static native sqrt_0(JJ)V
.end method

.method public static subtract(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 797
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->subtract_2(JJJ)V

    return-void
.end method

.method public static subtract(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 8

    .line 744
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v7}, Lorg/opencv/core/Core;->subtract_1(JJJJ)V

    return-void
.end method

.method public static subtract(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 9

    .line 690
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v6, p3, Lorg/opencv/core/Mat;->nativeObj:J

    move v8, p4

    invoke-static/range {v0 .. v8}, Lorg/opencv/core/Core;->subtract_0(JJJJI)V

    return-void
.end method

.method public static subtract(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;)V
    .locals 12

    .line 5929
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v2, 0x0

    aget-wide v2, p0, v2

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x2

    aget-wide v6, p0, v6

    iget-object p0, p1, Lorg/opencv/core/Scalar;->val:[D

    const/4 p1, 0x3

    aget-wide v8, p0, p1

    iget-wide v10, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v11}, Lorg/opencv/core/Core;->subtract_5(JDDDDJ)V

    return-void
.end method

.method public static subtract(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 16

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 5925
    iget-wide v1, v1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x0

    aget-wide v4, v3, v4

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x1

    aget-wide v6, v3, v6

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v8, 0x2

    aget-wide v8, v3, v8

    iget-object v0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v3, 0x3

    aget-wide v10, v0, v3

    move-object/from16 v0, p2

    iget-wide v12, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 v0, p3

    iget-wide v14, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v0, v1

    move-wide v2, v4

    move-wide v4, v6

    move-wide v6, v8

    move-wide v8, v10

    move-wide v10, v12

    move-wide v12, v14

    invoke-static/range {v0 .. v13}, Lorg/opencv/core/Core;->subtract_4(JDDDDJJ)V

    return-void
.end method

.method public static subtract(Lorg/opencv/core/Mat;Lorg/opencv/core/Scalar;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;I)V
    .locals 16

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 5921
    iget-wide v1, v1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v4, 0x0

    aget-wide v4, v3, v4

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v6, 0x1

    aget-wide v6, v3, v6

    iget-object v3, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v8, 0x2

    aget-wide v8, v3, v8

    iget-object v0, v0, Lorg/opencv/core/Scalar;->val:[D

    const/4 v3, 0x3

    aget-wide v10, v0, v3

    move-object/from16 v0, p2

    iget-wide v12, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-object/from16 v0, p3

    iget-wide v14, v0, Lorg/opencv/core/Mat;->nativeObj:J

    move-wide v0, v1

    move-wide v2, v4

    move-wide v4, v6

    move-wide v6, v8

    move-wide v8, v10

    move-wide v10, v12

    move-wide v12, v14

    move/from16 v14, p4

    invoke-static/range {v0 .. v14}, Lorg/opencv/core/Core;->subtract_3(JDDDDJJI)V

    return-void
.end method

.method private static native subtract_0(JJJJI)V
.end method

.method private static native subtract_1(JJJJ)V
.end method

.method private static native subtract_2(JJJ)V
.end method

.method private static native subtract_3(JDDDDJJI)V
.end method

.method private static native subtract_4(JDDDDJJ)V
.end method

.method private static native subtract_5(JDDDDJ)V
.end method

.method public static sumElems(Lorg/opencv/core/Mat;)Lorg/opencv/core/Scalar;
    .locals 3

    .line 1243
    new-instance v0, Lorg/opencv/core/Scalar;

    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v1, v2}, Lorg/opencv/core/Core;->sumElems_0(J)[D

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/opencv/core/Scalar;-><init>([D)V

    return-object v0
.end method

.method private static native sumElems_0(J)[D
.end method

.method public static trace(Lorg/opencv/core/Mat;)Lorg/opencv/core/Scalar;
    .locals 3

    .line 3815
    new-instance v0, Lorg/opencv/core/Scalar;

    iget-wide v1, p0, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v1, v2}, Lorg/opencv/core/Core;->trace_0(J)[D

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/opencv/core/Scalar;-><init>([D)V

    return-object v0
.end method

.method private static native trace_0(J)[D
.end method

.method public static transform(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 3640
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->transform_0(JJJ)V

    return-void
.end method

.method private static native transform_0(JJJ)V
.end method

.method public static transpose(Lorg/opencv/core/Mat;Lorg/opencv/core/Mat;)V
    .locals 2

    .line 3587
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->transpose_0(JJ)V

    return-void
.end method

.method public static transposeND(Lorg/opencv/core/Mat;Lorg/opencv/core/MatOfInt;Lorg/opencv/core/Mat;)V
    .locals 6

    .line 3606
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v2, p1, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide v4, p2, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static/range {v0 .. v5}, Lorg/opencv/core/Core;->transposeND_0(JJJ)V

    return-void
.end method

.method private static native transposeND_0(JJJ)V
.end method

.method private static native transpose_0(JJ)V
.end method

.method public static useIPP()Z
    .locals 1

    .line 304
    invoke-static {}, Lorg/opencv/core/Core;->useIPP_0()Z

    move-result v0

    return v0
.end method

.method private static native useIPP_0()Z
.end method

.method public static useIPP_NotExact()Z
    .locals 1

    .line 331
    invoke-static {}, Lorg/opencv/core/Core;->useIPP_NotExact_0()Z

    move-result v0

    return v0
.end method

.method private static native useIPP_NotExact_0()Z
.end method

.method public static useOptimized()Z
    .locals 1

    .line 5753
    invoke-static {}, Lorg/opencv/core/Core;->useOptimized_0()Z

    move-result v0

    return v0
.end method

.method private static native useOptimized_0()Z
.end method

.method public static vconcat(Ljava/util/List;Lorg/opencv/core/Mat;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/opencv/core/Mat;",
            ">;",
            "Lorg/opencv/core/Mat;",
            ")V"
        }
    .end annotation

    .line 2579
    invoke-static {p0}, Lorg/opencv/utils/Converters;->vector_Mat_to_Mat(Ljava/util/List;)Lorg/opencv/core/Mat;

    move-result-object p0

    .line 2580
    iget-wide v0, p0, Lorg/opencv/core/Mat;->nativeObj:J

    iget-wide p0, p1, Lorg/opencv/core/Mat;->nativeObj:J

    invoke-static {v0, v1, p0, p1}, Lorg/opencv/core/Core;->vconcat_0(JJ)V

    return-void
.end method

.method private static native vconcat_0(JJ)V
.end method
