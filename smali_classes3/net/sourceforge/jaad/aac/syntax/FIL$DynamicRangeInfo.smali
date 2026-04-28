.class public Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;
.super Ljava/lang/Object;
.source "FIL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sourceforge/jaad/aac/syntax/FIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DynamicRangeInfo"
.end annotation


# static fields
.field private static final MAX_NBR_BANDS:I = 0x7


# instance fields
.field private final additionalExcludedChannels:[Z

.field private bandTop:[I

.field private bandsIncrement:I

.field private bandsPresent:Z

.field private dynRngCtl:[I

.field private dynRngSgn:[Z

.field private final excludeMask:[Z

.field private excludedChannelsPresent:Z

.field private interpolationScheme:I

.field private pceInstanceTag:I

.field private pceTagPresent:Z

.field private progRefLevel:I

.field private progRefLevelPresent:Z

.field private progRefLevelReservedBits:I

.field private tagReservedBits:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    new-array v1, v0, [Z

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->excludeMask:[Z

    new-array v0, v0, [Z

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->additionalExcludedChannels:[Z

    return-void
.end method

.method static synthetic access$002(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->pceTagPresent:Z

    return p1
.end method

.method static synthetic access$1002(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->progRefLevelReservedBits:I

    return p1
.end method

.method static synthetic access$102(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->pceInstanceTag:I

    return p1
.end method

.method static synthetic access$1100(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[Z
    .locals 0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->dynRngSgn:[Z

    return-object p0
.end method

.method static synthetic access$1102(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;[Z)[Z
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->dynRngSgn:[Z

    return-object p1
.end method

.method static synthetic access$1200(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[I
    .locals 0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->dynRngCtl:[I

    return-object p0
.end method

.method static synthetic access$1202(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;[I)[I
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->dynRngCtl:[I

    return-object p1
.end method

.method static synthetic access$1300(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[Z
    .locals 0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->excludeMask:[Z

    return-object p0
.end method

.method static synthetic access$202(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->tagReservedBits:I

    return p1
.end method

.method static synthetic access$302(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->excludedChannelsPresent:Z

    return p1
.end method

.method static synthetic access$402(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->bandsPresent:Z

    return p1
.end method

.method static synthetic access$500(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)I
    .locals 0

    iget p0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->bandsIncrement:I

    return p0
.end method

.method static synthetic access$502(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->bandsIncrement:I

    return p1
.end method

.method static synthetic access$602(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->interpolationScheme:I

    return p1
.end method

.method static synthetic access$700(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[I
    .locals 0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->bandTop:[I

    return-object p0
.end method

.method static synthetic access$702(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;[I)[I
    .locals 0

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->bandTop:[I

    return-object p1
.end method

.method static synthetic access$802(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z
    .locals 0

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->progRefLevelPresent:Z

    return p1
.end method

.method static synthetic access$902(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->progRefLevel:I

    return p1
.end method
