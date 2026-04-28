.class public Lorg/jcodec/common/model/TapeTimecode;
.super Ljava/lang/Object;
.source "TapeTimecode.java"


# static fields
.field public static final ZERO_TAPE_TIMECODE:Lorg/jcodec/common/model/TapeTimecode;


# instance fields
.field private final dropFrame:Z

.field private final frame:B

.field private final hour:S

.field private final minute:B

.field private final second:B

.field private final tapeFps:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v7, Lorg/jcodec/common/model/TapeTimecode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/common/model/TapeTimecode;-><init>(SBBBZI)V

    sput-object v7, Lorg/jcodec/common/model/TapeTimecode;->ZERO_TAPE_TIMECODE:Lorg/jcodec/common/model/TapeTimecode;

    return-void
.end method

.method public constructor <init>(SBBBZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-short p1, p0, Lorg/jcodec/common/model/TapeTimecode;->hour:S

    iput-byte p2, p0, Lorg/jcodec/common/model/TapeTimecode;->minute:B

    iput-byte p3, p0, Lorg/jcodec/common/model/TapeTimecode;->second:B

    iput-byte p4, p0, Lorg/jcodec/common/model/TapeTimecode;->frame:B

    iput-boolean p5, p0, Lorg/jcodec/common/model/TapeTimecode;->dropFrame:Z

    iput p6, p0, Lorg/jcodec/common/model/TapeTimecode;->tapeFps:I

    return-void
.end method

.method public static tapeTimecode(JZI)Lorg/jcodec/common/model/TapeTimecode;
    .locals 12

    if-eqz p2, :cond_0

    const-wide/16 v0, 0x463e

    div-long v2, p0, v0

    rem-long v0, p0, v0

    const-wide/16 v4, 0x12

    mul-long v2, v2, v4

    const-wide/16 v4, 0x2

    sub-long/2addr v0, v4

    const-wide/16 v6, 0x706

    div-long/2addr v0, v6

    mul-long v0, v0, v4

    add-long/2addr v2, v0

    add-long/2addr p0, v2

    :cond_0
    int-to-long v0, p3

    div-long v2, p0, v0

    new-instance v11, Lorg/jcodec/common/model/TapeTimecode;

    const-wide/16 v4, 0xe10

    div-long v4, v2, v4

    long-to-int v5, v4

    int-to-short v5, v5

    const-wide/16 v6, 0x3c

    div-long v8, v2, v6

    rem-long/2addr v8, v6

    long-to-int v4, v8

    int-to-byte v8, v4

    rem-long/2addr v2, v6

    long-to-int v3, v2

    int-to-byte v7, v3

    rem-long/2addr p0, v0

    long-to-int p1, p0

    int-to-byte p0, p1

    move-object v4, v11

    move v6, v8

    move v8, p0

    move v9, p2

    move v10, p3

    invoke-direct/range {v4 .. v10}, Lorg/jcodec/common/model/TapeTimecode;-><init>(SBBBZI)V

    return-object v11
.end method


# virtual methods
.method public getFrame()B
    .locals 1

    iget-byte v0, p0, Lorg/jcodec/common/model/TapeTimecode;->frame:B

    return v0
.end method

.method public getHour()S
    .locals 1

    iget-short v0, p0, Lorg/jcodec/common/model/TapeTimecode;->hour:S

    return v0
.end method

.method public getMinute()B
    .locals 1

    iget-byte v0, p0, Lorg/jcodec/common/model/TapeTimecode;->minute:B

    return v0
.end method

.method public getSecond()B
    .locals 1

    iget-byte v0, p0, Lorg/jcodec/common/model/TapeTimecode;->second:B

    return v0
.end method

.method public getTapeFps()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/TapeTimecode;->tapeFps:I

    return v0
.end method

.method public isDropFrame()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/model/TapeTimecode;->dropFrame:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lorg/jcodec/common/model/TapeTimecode;->dropFrame:Z

    if-eqz v0, :cond_0

    const-string v0, "%02d:%02d:%02d;%02d"

    goto :goto_0

    :cond_0
    const-string v0, "%02d:%02d:%02d:%02d"

    :goto_0
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    iget-short v2, p0, Lorg/jcodec/common/model/TapeTimecode;->hour:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-byte v2, p0, Lorg/jcodec/common/model/TapeTimecode;->minute:B

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-byte v2, p0, Lorg/jcodec/common/model/TapeTimecode;->second:B

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-byte v2, p0, Lorg/jcodec/common/model/TapeTimecode;->frame:B

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
