.class public final Lcom/qiniu/pili/droid/shortvideo/PLFourCC;
.super Ljava/lang/Object;
.source "PLFourCC.java"


# static fields
.field public static final FOURCC_ABGR:I

.field public static final FOURCC_I420:I

.field public static final FOURCC_NV12:I

.field public static final FOURCC_NV21:I

.field public static final FOURCC_UNKNOWN:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x30

    const/16 v1, 0x49

    const/16 v2, 0x34

    const/16 v3, 0x32

    invoke-static {v1, v2, v3, v0}, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->makeFourCC(CCCC)I

    move-result v0

    sput v0, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->FOURCC_I420:I

    const/16 v0, 0x4e

    const/16 v1, 0x56

    const/16 v2, 0x31

    invoke-static {v0, v1, v3, v2}, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->makeFourCC(CCCC)I

    move-result v4

    sput v4, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->FOURCC_NV21:I

    invoke-static {v0, v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->makeFourCC(CCCC)I

    move-result v0

    sput v0, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->FOURCC_NV12:I

    const/16 v0, 0x47

    const/16 v1, 0x52

    const/16 v2, 0x41

    const/16 v3, 0x42

    invoke-static {v2, v3, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->makeFourCC(CCCC)I

    move-result v0

    sput v0, Lcom/qiniu/pili/droid/shortvideo/PLFourCC;->FOURCC_ABGR:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static makeFourCC(CCCC)I
    .locals 0

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x10

    or-int/2addr p0, p1

    shl-int/lit8 p1, p3, 0x18

    or-int/2addr p0, p1

    return p0
.end method
