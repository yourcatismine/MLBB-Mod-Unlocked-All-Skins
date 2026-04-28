.class public Lorg/jcodec/containers/dpx/DPXMetadata;
.super Ljava/lang/Object;
.source "DPXMetadata.java"


# static fields
.field public static final V1:Ljava/lang/String; = "V1.0"

.field public static final V2:Ljava/lang/String; = "V2.0"


# instance fields
.field public file:Lorg/jcodec/containers/dpx/FileHeader;

.field public film:Lorg/jcodec/containers/dpx/FilmHeader;

.field public image:Lorg/jcodec/containers/dpx/ImageHeader;

.field public imageSource:Lorg/jcodec/containers/dpx/ImageSourceHeader;

.field public television:Lorg/jcodec/containers/dpx/TelevisionHeader;

.field public userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static smpteTC(IZ)Ljava/lang/String;
    .locals 10

    and-int/lit8 v0, p0, 0x3f

    invoke-static {v0}, Lorg/jcodec/containers/dpx/DPXReader;->bcd2uint(I)I

    move-result v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit8 v1, v1, 0x7f

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->bcd2uint(I)I

    move-result v1

    shr-int/lit8 v2, p0, 0x10

    and-int/lit8 v2, v2, 0x7f

    invoke-static {v2}, Lorg/jcodec/containers/dpx/DPXReader;->bcd2uint(I)I

    move-result v2

    shr-int/lit8 v3, p0, 0x18

    and-int/lit8 v3, v3, 0x3f

    invoke-static {v3}, Lorg/jcodec/containers/dpx/DPXReader;->bcd2uint(I)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    and-int/2addr p0, v4

    int-to-long v4, p0

    const-wide/16 v6, 0x0

    const/4 p0, 0x1

    const/4 v8, 0x0

    cmp-long v9, v4, v6

    if-lez v9, :cond_0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, p0

    const/4 p0, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, p0

    if-eqz p1, :cond_1

    const/16 p0, 0x3b

    goto :goto_1

    :cond_1
    const/16 p0, 0x3a

    :goto_1
    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    const/4 p1, 0x3

    aput-object p0, v4, p1

    const/4 p0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, p0

    const-string p0, "%02d:%02d:%02d%c%02d"

    invoke-static {p0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getTimecodeString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/dpx/DPXMetadata;->television:Lorg/jcodec/containers/dpx/TelevisionHeader;

    iget v0, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->timecode:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/jcodec/containers/dpx/DPXMetadata;->smpteTC(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
