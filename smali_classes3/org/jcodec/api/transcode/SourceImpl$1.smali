.class synthetic Lorg/jcodec/api/transcode/SourceImpl$1;
.super Ljava/lang/Object;
.source "SourceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/api/transcode/SourceImpl;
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
    .locals 12

    invoke-static {}, Lorg/jcodec/common/Codec;->values()[Lorg/jcodec/common/Codec;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    invoke-virtual {v2}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v3, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    invoke-virtual {v3}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-virtual {v4}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v5, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    invoke-virtual {v5}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    const/4 v4, 0x5

    :try_start_4
    sget-object v5, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v6, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-virtual {v6}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    const/4 v5, 0x6

    :try_start_5
    sget-object v6, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v7, Lorg/jcodec/common/Codec;->PRORES:Lorg/jcodec/common/Codec;

    invoke-virtual {v7}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    const/4 v6, 0x7

    :try_start_6
    sget-object v7, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v8, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    invoke-virtual {v8}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v8

    aput v6, v7, v8
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    const/16 v7, 0x8

    :try_start_7
    sget-object v8, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v9, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    invoke-virtual {v9}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v9

    aput v7, v8, v9
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    const/16 v8, 0x9

    :try_start_8
    sget-object v9, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v10, Lorg/jcodec/common/Codec;->MPEG4:Lorg/jcodec/common/Codec;

    invoke-virtual {v10}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v10

    aput v8, v9, v10
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    const/16 v9, 0xa

    :try_start_9
    sget-object v10, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v11, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    invoke-virtual {v11}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v11

    aput v9, v10, v11
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    invoke-static {}, Lorg/jcodec/common/Format;->values()[Lorg/jcodec/common/Format;

    move-result-object v10

    array-length v10, v10

    new-array v10, v10, [I

    sput-object v10, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    :try_start_a
    sget-object v11, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    invoke-virtual {v11}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v11

    aput v1, v10, v11
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v1, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v10, Lorg/jcodec/common/Format;->MKV:Lorg/jcodec/common/Format;

    invoke-virtual {v10}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v10

    aput v0, v1, v10
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->WEBP:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    :try_start_e
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v4, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->Y4M:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v5, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    :try_start_10
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->H264:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v6, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    :try_start_11
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->WAV:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v7, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    :try_start_12
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_AUDIO:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v8, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    :catch_12
    :try_start_13
    sget-object v0, Lorg/jcodec/api/transcode/SourceImpl$1;->$SwitchMap$org$jcodec$common$Format:[I

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    invoke-virtual {v1}, Lorg/jcodec/common/Format;->ordinal()I

    move-result v1

    aput v9, v0, v1
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    return-void
.end method
