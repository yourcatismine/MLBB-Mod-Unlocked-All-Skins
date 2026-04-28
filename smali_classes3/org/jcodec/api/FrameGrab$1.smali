.class synthetic Lorg/jcodec/api/FrameGrab$1;
.super Ljava/lang/Object;
.source "FrameGrab.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/FrameGrab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$jcodec$common$Codec:[I

.field static final synthetic $SwitchMap$org$jcodec$common$Format:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lorg/jcodec/common/Codec;->values()[Lorg/jcodec/common/Codec;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/jcodec/api/FrameGrab$1;->$SwitchMap$org$jcodec$common$Codec:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-virtual {v2}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lorg/jcodec/common/Format;->values()[Lorg/jcodec/common/Format;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/jcodec/api/FrameGrab$1;->$SwitchMap$org$jcodec$common$Format:[I

    :try_start_1
    sget-object v2, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    invoke-virtual {v2}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lorg/jcodec/api/FrameGrab$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lorg/jcodec/api/FrameGrab$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
