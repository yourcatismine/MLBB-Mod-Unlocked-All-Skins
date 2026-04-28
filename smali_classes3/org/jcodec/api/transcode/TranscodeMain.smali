.class public Lorg/jcodec/api/transcode/TranscodeMain;
.super Ljava/lang/Object;
.source "TranscodeMain.java"


# static fields
.field private static final ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_AUDIO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_DOWNSCALE:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_DUMPMV:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_DUMPMVJS:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_FORMAT:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_INPUT:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_INTERLACED:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_MAP_AUDIO:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_MAP_VIDEO:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_MAX_FRAMES:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_PROFILE:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_SEEK_FRAMES:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_VIDEO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_VIDEO_FILTER:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static audioCodecsForF:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/Format;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field

.field private static extensionToC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field

.field private static extensionToF:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/common/Format;",
            ">;"
        }
    .end annotation
.end field

.field private static knownFilters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/jcodec/api/transcode/Filter;",
            ">;>;"
        }
    .end annotation
.end field

.field private static supportedDecoders:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field

.field private static videoCodecsForF:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/Format;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 23

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "Designates an input argument"

    sget-object v2, Lorg/jcodec/common/tools/MainUtils$FlagType;->VOID:Lorg/jcodec/common/tools/MainUtils$FlagType;

    const-string v3, "input"

    const-string v4, "i"

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$FlagType;)V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_INPUT:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v1, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v2, "mv"

    const-string v3, "Map a video from a specified input into this output"

    const-string v4, "map:v"

    invoke-direct {v1, v4, v2, v3}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_MAP_VIDEO:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v2, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v3, "ma"

    const-string v4, "Map a audio from a specified input into this output"

    const-string v5, "map:a"

    invoke-direct {v2, v5, v3, v4}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_MAP_AUDIO:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v3, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v4, "seek-frames"

    const-string v5, "Seek frames"

    invoke-direct {v3, v4, v5}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_SEEK_FRAMES:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v4, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v5, "limit"

    const-string v6, "Max frames"

    const-string v7, "max-frames"

    invoke-direct {v4, v7, v5, v6}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_MAX_FRAMES:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v5, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v6, "acodec"

    const-string v7, "Audio codec [default=auto]."

    const-string v8, "codec:audio"

    invoke-direct {v5, v8, v6, v7}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_AUDIO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v6, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v7, "vcodec"

    const-string v8, "Video codec [default=auto]."

    const-string v9, "codec:video"

    invoke-direct {v6, v9, v7, v8}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_VIDEO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v7, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v8, "f"

    const-string v9, "Format [default=auto]."

    const-string v10, "format"

    invoke-direct {v7, v10, v8, v9}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_FORMAT:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v8, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v9, "profile"

    const-string v10, "Profile to use (supported by some encoders)."

    invoke-direct {v8, v9, v10}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_PROFILE:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v9, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v10, "interlaced"

    const-string v11, "Encode output as interlaced (supported by Prores encoder)."

    invoke-direct {v9, v10, v11}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_INTERLACED:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v10, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v11, "dumpMv"

    const-string v12, "Dump motion vectors (supported by h.264 decoder)."

    invoke-direct {v10, v11, v12}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_DUMPMV:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v11, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v12, "dumpMvJs"

    const-string v13, "Dump motion vectors in form of JASON file (supported by h.264 decoder)."

    invoke-direct {v11, v12, v13}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v11, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_DUMPMVJS:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v12, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v13, "downscale"

    const-string v14, "Decode frames in downscale (supported by MPEG, Prores and Jpeg decoders)."

    invoke-direct {v12, v13, v14}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v12, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_DOWNSCALE:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v13, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v14, "vf"

    const-string v15, "Contains a comma separated list of video filters with arguments."

    move-object/from16 v16, v2

    const-string/jumbo v2, "videoFilter"

    invoke-direct {v13, v2, v14, v15}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_VIDEO_FILTER:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/16 v2, 0xe

    new-array v2, v2, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v14, 0x0

    aput-object v0, v2, v14

    const/4 v0, 0x1

    aput-object v7, v2, v0

    const/4 v0, 0x2

    aput-object v6, v2, v0

    const/4 v0, 0x3

    aput-object v5, v2, v0

    const/4 v0, 0x4

    aput-object v3, v2, v0

    const/4 v0, 0x5

    aput-object v4, v2, v0

    const/4 v0, 0x6

    aput-object v8, v2, v0

    const/4 v0, 0x7

    aput-object v9, v2, v0

    const/16 v0, 0x8

    aput-object v10, v2, v0

    const/16 v0, 0x9

    aput-object v11, v2, v0

    const/16 v0, 0xa

    aput-object v12, v2, v0

    const/16 v0, 0xb

    aput-object v1, v2, v0

    const/16 v0, 0xc

    aput-object v16, v2, v0

    const/16 v0, 0xd

    aput-object v13, v2, v0

    sput-object v2, Lorg/jcodec/api/transcode/TranscodeMain;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->audioCodecsForF:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->knownFilters:Ljava/util/Map;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "mp3"

    sget-object v2, Lorg/jcodec/common/Format;->MPEG_AUDIO:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "mp2"

    sget-object v2, Lorg/jcodec/common/Format;->MPEG_AUDIO:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "mp1"

    sget-object v2, Lorg/jcodec/common/Format;->MPEG_AUDIO:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string v2, "mpg"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string v3, "mpeg"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string v4, "m2p"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string v5, "ps"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string/jumbo v6, "vob"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string v7, "evo"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string v8, "mod"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    const-string/jumbo v9, "tod"

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    const-string/jumbo v10, "ts"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    const-string v11, "m2t"

    invoke-interface {v0, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "mp4"

    sget-object v12, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    const-string v12, "m4a"

    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "m4v"

    sget-object v13, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "mov"

    sget-object v13, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "3gp"

    sget-object v13, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MKV:Lorg/jcodec/common/Format;

    const-string v13, "mkv"

    invoke-interface {v0, v13, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MKV:Lorg/jcodec/common/Format;

    const-string/jumbo v14, "webm"

    invoke-interface {v0, v14, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->H264:Lorg/jcodec/common/Format;

    const-string v15, "264"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "jsv"

    move-object/from16 v16, v15

    sget-object v15, Lorg/jcodec/common/Format;->H264:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "h264"

    sget-object v15, Lorg/jcodec/common/Format;->H264:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->RAW:Lorg/jcodec/common/Format;

    const-string v15, "raw"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, ""

    move-object/from16 v17, v15

    sget-object v15, Lorg/jcodec/common/Format;->RAW:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "flv"

    sget-object v15, Lorg/jcodec/common/Format;->FLV:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "avi"

    sget-object v15, Lorg/jcodec/common/Format;->AVI:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    const-string v15, "jpg"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    move-object/from16 v18, v15

    const-string v15, "jpeg"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    move-object/from16 v19, v15

    const-string v15, "png"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MJPEG:Lorg/jcodec/common/Format;

    move-object/from16 v20, v15

    const-string v15, "mjp"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string v1, "ivf"

    move-object/from16 v21, v15

    sget-object v15, Lorg/jcodec/common/Format;->IVF:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->Y4M:Lorg/jcodec/common/Format;

    const-string/jumbo v15, "y4m"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    const-string/jumbo v1, "wav"

    move-object/from16 v22, v15

    sget-object v15, Lorg/jcodec/common/Format;->WAV:Lorg/jcodec/common/Format;

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v13, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v14, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v16

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v17

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v18

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v19

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v20

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v21

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    move-object/from16 v2, v22

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->audioCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->MP2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->audioCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MKV:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->audioCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MKV:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->VORBIS:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->audioCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->WAV:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->H264:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->RAW:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->FLV:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->AVI:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->MPEG4:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->MJPEG:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->IVF:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    sget-object v1, Lorg/jcodec/common/Format;->Y4M:Lorg/jcodec/common/Format;

    sget-object v2, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->JPEG:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->PCM:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->MPEG4:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->PRORES:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->RAW:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->VP8:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->MP2:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    sget-object v1, Lorg/jcodec/common/Codec;->MP1:Lorg/jcodec/common/Codec;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->knownFilters:Ljava/util/Map;

    const-string/jumbo v1, "scale"

    const-class v2, Lorg/jcodec/api/transcode/filters/ScaleFilter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addVideoFilters(Ljava/lang/String;Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;I)V
    .locals 10

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p0, v2

    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v4, v3, v1

    sget-object v5, Lorg/jcodec/api/transcode/TranscodeMain;->knownFilters:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    if-eqz v5, :cond_3

    array-length v6, v3

    const/4 v7, 0x1

    if-le v6, v7, :cond_2

    aget-object v3, v3, v7

    const-string v6, ":"

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    new-array v6, v6, [Ljava/lang/Integer;

    array-length v7, v3

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    :goto_1
    array-length v9, v3

    if-ge v8, v9, :cond_1

    aget-object v9, v3, v8

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v8

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    :try_start_0
    invoke-virtual {v5, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/api/transcode/Filter;

    invoke-virtual {p1, p2, v5}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->addFilter(ILorg/jcodec/api/transcode/Filter;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "The filter "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " doesn\'t take "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, v3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " arguments."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown filter: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-void
.end method

.method public static varargs codecs([Lorg/jcodec/common/Codec;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/jcodec/common/Codec;",
            ")",
            "Ljava/util/Set<",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static detectVideoDecoder(Lorg/jcodec/common/DemuxerTrack;)Lorg/jcodec/common/Codec;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p0}, Lorg/jcodec/common/DemuxerTrack;->getMeta()Lorg/jcodec/common/DemuxerTrackMeta;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/jcodec/common/DemuxerTrackMeta;->getCodec()Lorg/jcodec/common/Codec;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Lorg/jcodec/common/DemuxerTrack;->nextFrame()Lorg/jcodec/common/model/Packet;

    move-result-object p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lorg/jcodec/common/model/Packet;->getData()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/JCodecUtil;->detectDecoder(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/Codec;

    move-result-object p0

    return-object p0
.end method

.method public static varargs formats([Lorg/jcodec/common/Format;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/jcodec/common/Format;",
            ")",
            "Ljava/util/Set<",
            "Lorg/jcodec/common/Format;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static getCodecFromExtension(Ljava/lang/String;)Lorg/jcodec/common/Codec;
    .locals 2

    const-string v0, ".*\\.([^\\.]+$)"

    const-string v1, "$1"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/common/Codec;

    return-object p0
.end method

.method private static getFirstAudioCodecForFormat(Lorg/jcodec/common/Format;)Lorg/jcodec/common/Codec;
    .locals 1

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->audioCodecsForF:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/common/Codec;

    return-object p0
.end method

.method private static getFirstVideoCodecForFormat(Lorg/jcodec/common/Format;)Lorg/jcodec/common/Codec;
    .locals 1

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->videoCodecsForF:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/common/Codec;

    return-object p0
.end method

.method private static getFormatFromExtension(Ljava/lang/String;)Lorg/jcodec/common/Format;
    .locals 2

    const-string v0, ".*\\.([^\\.]+$)"

    const-string v1, "$1"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->extensionToF:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/common/Format;

    return-object p0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/common/logging/OutLogSink;

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Lorg/jcodec/common/logging/OutLogSink$SimpleFormat;

    const-string v3, "#message"

    invoke-direct {v2, v3}, Lorg/jcodec/common/logging/OutLogSink$SimpleFormat;-><init>(Ljava/lang/String;)V

    sget-object v3, Lorg/jcodec/common/logging/LogLevel;->INFO:Lorg/jcodec/common/logging/LogLevel;

    invoke-direct {v0, v1, v2, v3}, Lorg/jcodec/common/logging/OutLogSink;-><init>(Ljava/io/PrintStream;Lorg/jcodec/common/logging/OutLogSink$MessageFormat;Lorg/jcodec/common/logging/LogLevel;)V

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->addSink(Lorg/jcodec/common/logging/LogSink;)V

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object v0

    invoke-static {}, Lorg/jcodec/api/transcode/Transcoder;->newTranscoder()Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->argsLength()I

    move-result v8

    const/4 v10, 0x1

    if-ge v7, v8, :cond_e

    sget-object v8, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_INPUT:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v7, v8}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-nez v8, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {v0, v7}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v8

    sget-object v11, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_FORMAT:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_1

    invoke-static {v8}, Lorg/jcodec/api/transcode/TranscodeMain;->getFormatFromExtension(Ljava/lang/String;)Lorg/jcodec/common/Format;

    move-result-object v11

    sget-object v12, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    if-eq v11, v12, :cond_2

    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v12}, Lorg/jcodec/common/JCodecUtil;->detectFormat(Ljava/io/File;)Lorg/jcodec/common/Format;

    move-result-object v12

    if-eqz v12, :cond_2

    move-object v11, v12

    goto :goto_1

    :cond_1
    invoke-virtual {v11}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lorg/jcodec/common/Format;->valueOf(Ljava/lang/String;)Lorg/jcodec/common/Format;

    move-result-object v11

    :cond_2
    :goto_1
    if-nez v11, :cond_3

    const-string v0, "Input format could not be detected"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 v12, 0x2

    new-array v13, v12, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    aput-object v14, v13, v5

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v13, v10

    const-string v14, "Input stream %d: %s"

    invoke-static {v14, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    sget-object v13, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_VIDEO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v7, v13}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_6

    sget-object v13, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    if-ne v11, v13, :cond_4

    invoke-static {v8}, Lorg/jcodec/api/transcode/TranscodeMain;->getCodecFromExtension(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v13

    invoke-static {v6, v6, v13}, Lorg/jcodec/common/Tuple;->_3(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lorg/jcodec/common/Tuple$_3;

    move-result-object v13

    goto :goto_2

    :cond_4
    invoke-virtual {v11}, Lorg/jcodec/common/Format;->isVideo()Z

    move-result v13

    if-eqz v13, :cond_5

    sget-object v13, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    invoke-static {v8, v11, v13}, Lorg/jcodec/api/transcode/TranscodeMain;->selectSuitableTrack(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/TrackType;)Lorg/jcodec/common/Tuple$_3;

    move-result-object v13

    goto :goto_2

    :cond_5
    const/4 v13, 0x0

    goto :goto_2

    :cond_6
    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lorg/jcodec/common/Codec;->valueOf(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v13

    invoke-static {v6, v6, v13}, Lorg/jcodec/common/Tuple;->_3(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lorg/jcodec/common/Tuple$_3;

    move-result-object v13

    :goto_2
    const/4 v14, 0x3

    if-eqz v13, :cond_8

    sget-object v15, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    if-ne v11, v15, :cond_7

    new-array v15, v14, [Ljava/lang/Object;

    iget-object v9, v13, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v15, v5

    iget-object v9, v13, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    aput-object v9, v15, v10

    iget-object v9, v13, Lorg/jcodec/common/Tuple$_3;->v1:Ljava/lang/Object;

    aput-object v9, v15, v12

    const-string v9, "Video codec: %s[pid=%d,stream=%d]"

    invoke-static {v9, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    new-array v9, v10, [Ljava/lang/Object;

    iget-object v15, v13, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v9, v5

    const-string v15, "Video codec: %s"

    invoke-static {v15, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    :cond_8
    :goto_3
    sget-object v9, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_AUDIO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v7, v9}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_a

    invoke-virtual {v11}, Lorg/jcodec/common/Format;->isAudio()Z

    move-result v9

    if-eqz v9, :cond_9

    sget-object v9, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    invoke-static {v8, v11, v9}, Lorg/jcodec/api/transcode/TranscodeMain;->selectSuitableTrack(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/TrackType;)Lorg/jcodec/common/Tuple$_3;

    move-result-object v9

    goto :goto_4

    :cond_9
    const/4 v9, 0x0

    goto :goto_4

    :cond_a
    invoke-virtual {v9}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lorg/jcodec/common/Codec;->valueOf(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v9

    invoke-static {v6, v6, v9}, Lorg/jcodec/common/Tuple;->_3(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lorg/jcodec/common/Tuple$_3;

    move-result-object v9

    :goto_4
    if-eqz v9, :cond_c

    sget-object v15, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    if-ne v11, v15, :cond_b

    new-array v14, v14, [Ljava/lang/Object;

    iget-object v15, v9, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v5

    iget-object v15, v9, Lorg/jcodec/common/Tuple$_3;->v0:Ljava/lang/Object;

    aput-object v15, v14, v10

    iget-object v15, v9, Lorg/jcodec/common/Tuple$_3;->v1:Ljava/lang/Object;

    aput-object v15, v14, v12

    const-string v12, "Audio codec: %s[pid=%d,stream=%d]"

    invoke-static {v12, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    new-array v12, v10, [Ljava/lang/Object;

    iget-object v14, v9, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v5

    const-string v14, "Audio codec: %s"

    invoke-static {v14, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lorg/jcodec/common/logging/Logger;->info(Ljava/lang/String;)V

    :cond_c
    :goto_5
    new-instance v12, Lorg/jcodec/api/transcode/SourceImpl;

    invoke-direct {v12, v8, v11, v13, v9}, Lorg/jcodec/api/transcode/SourceImpl;-><init>(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/Tuple$_3;Lorg/jcodec/common/Tuple$_3;)V

    sget-object v8, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_DOWNSCALE:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v7, v8, v11}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_d

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-static {v14}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v14

    shl-int v14, v10, v14

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-eq v14, v15, :cond_d

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v14, "Only values [2, 4, 8] are supported for "

    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", the option will have no effect."

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    goto :goto_6

    :cond_d
    sget-object v8, Lorg/jcodec/api/transcode/Options;->DOWNSCALE:Lorg/jcodec/api/transcode/Options;

    invoke-interface {v12, v8, v11}, Lorg/jcodec/api/transcode/Source;->setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V

    :goto_6
    sget-object v8, Lorg/jcodec/api/transcode/Options;->PROFILE:Lorg/jcodec/api/transcode/Options;

    sget-object v11, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_PROFILE:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v7, v11}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v12, v8, v11}, Lorg/jcodec/api/transcode/Source;->setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V

    sget-object v8, Lorg/jcodec/api/transcode/Options;->INTERLACED:Lorg/jcodec/api/transcode/Options;

    sget-object v11, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_INTERLACED:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v0, v7, v11, v14}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v11

    invoke-interface {v12, v8, v11}, Lorg/jcodec/api/transcode/Source;->setOption(Lorg/jcodec/api/transcode/Options;Ljava/lang/Object;)V

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v12}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->addSource(Lorg/jcodec/api/transcode/Source;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v10

    sget-object v9, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_SEEK_FRAMES:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v7, v9, v6}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v1, v8, v9}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->setSeekFrames(II)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    move-result-object v8

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v10

    sget-object v10, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_MAX_FRAMES:Lorg/jcodec/common/tools/MainUtils$Flag;

    const v11, 0x7fffffff

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v7, v10, v11}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {v8, v9, v10}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->setMaxFrames(II)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    :goto_7
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_e
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const-string v8, "output"

    const-string v9, "input"

    if-eqz v7, :cond_f

    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    filled-new-array {v9, v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/common/tools/MainUtils;->printHelpVarArgs([Lorg/jcodec/common/tools/MainUtils$Flag;[Ljava/lang/String;)V

    return-void

    :cond_f
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, 0x0

    :goto_8
    invoke-virtual {v0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->argsLength()I

    move-result v12

    if-ge v11, v12, :cond_23

    sget-object v12, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_INPUT:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v12}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-eqz v12, :cond_10

    move-object v5, v1

    move-object/from16 v21, v6

    move-object/from16 v17, v8

    move-object/from16 v19, v9

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto/16 :goto_15

    :cond_10
    invoke-virtual {v0, v11}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_FORMAT:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v13}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_11

    invoke-static {v12}, Lorg/jcodec/api/transcode/TranscodeMain;->getFormatFromExtension(Ljava/lang/String;)Lorg/jcodec/common/Format;

    move-result-object v13

    goto :goto_9

    :cond_11
    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lorg/jcodec/common/Format;->valueOf(Ljava/lang/String;)Lorg/jcodec/common/Format;

    move-result-object v13

    :goto_9
    sget-object v14, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_VIDEO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v14}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "none"

    const-string v5, "copy"

    if-nez v14, :cond_13

    invoke-static {v12}, Lorg/jcodec/api/transcode/TranscodeMain;->getCodecFromExtension(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v16

    if-nez v16, :cond_12

    invoke-static {v13}, Lorg/jcodec/api/transcode/TranscodeMain;->getFirstVideoCodecForFormat(Lorg/jcodec/common/Format;)Lorg/jcodec/common/Codec;

    move-result-object v16

    :cond_12
    :goto_a
    move-object/from16 v17, v8

    const/4 v10, 0x0

    goto :goto_c

    :cond_13
    invoke-virtual {v5, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_14

    move-object/from16 v17, v8

    :goto_b
    const/16 v16, 0x0

    goto :goto_c

    :cond_14
    invoke-virtual {v15, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_15

    move-object/from16 v17, v8

    const/4 v10, 0x0

    goto :goto_b

    :cond_15
    invoke-virtual {v14}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lorg/jcodec/common/Codec;->valueOf(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v16

    goto :goto_a

    :goto_c
    sget-object v8, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_AUDIO_CODEC:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v8}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_17

    invoke-virtual {v13}, Lorg/jcodec/common/Format;->isAudio()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-static {v13}, Lorg/jcodec/api/transcode/TranscodeMain;->getFirstAudioCodecForFormat(Lorg/jcodec/common/Format;)Lorg/jcodec/common/Codec;

    move-result-object v5

    goto :goto_e

    :cond_16
    :goto_d
    const/4 v5, 0x0

    :goto_e
    const/4 v8, 0x0

    goto :goto_f

    :cond_17
    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_18

    const/4 v5, 0x0

    const/4 v8, 0x1

    goto :goto_f

    :cond_18
    invoke-virtual {v15, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_19

    goto :goto_d

    :cond_19
    invoke-virtual {v8}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/common/Codec;->valueOf(Ljava/lang/String;)Lorg/jcodec/common/Codec;

    move-result-object v5

    goto :goto_e

    :goto_f
    sget-object v14, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_MAP_AUDIO:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v14, v6}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    move-object/from16 v18, v5

    const-string v5, " sources specified."

    move-object/from16 v19, v9

    const-string v9, ", "

    if-le v14, v15, :cond_1a

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v20, v1

    const-string v1, "Can not map audio from source "

    invoke-direct {v15, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    goto :goto_10

    :cond_1a
    move-object/from16 v20, v1

    :goto_10
    sget-object v1, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_MAP_VIDEO:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v1, v6}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    if-le v1, v15, :cond_1b

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v21, v6

    const-string v6, "Can not map video from source "

    invoke-direct {v15, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    goto :goto_11

    :cond_1b
    move-object/from16 v21, v6

    :goto_11
    if-eqz v10, :cond_1d

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jcodec/common/Tuple$_3;

    if-eqz v5, :cond_1c

    iget-object v5, v5, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    check-cast v5, Lorg/jcodec/common/Codec;

    move-object/from16 v16, v5

    goto :goto_12

    :cond_1c
    const/16 v16, 0x0

    :cond_1d
    :goto_12
    move-object/from16 v5, v16

    if-eqz v8, :cond_1f

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jcodec/common/Tuple$_3;

    if-eqz v6, :cond_1e

    iget-object v6, v6, Lorg/jcodec/common/Tuple$_3;->v2:Ljava/lang/Object;

    check-cast v6, Lorg/jcodec/common/Codec;

    goto :goto_13

    :cond_1e
    const/4 v6, 0x0

    goto :goto_13

    :cond_1f
    move-object/from16 v6, v18

    :goto_13
    new-instance v9, Lorg/jcodec/api/transcode/SinkImpl;

    invoke-direct {v9, v12, v13, v5, v6}, Lorg/jcodec/api/transcode/SinkImpl;-><init>(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v20

    invoke-virtual {v5, v9}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->addSink(Lorg/jcodec/api/transcode/Sink;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v6

    const/4 v9, 0x1

    sub-int/2addr v6, v9

    invoke-virtual {v5, v14, v6, v8}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->setAudioMapping(IIZ)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v9

    invoke-virtual {v5, v1, v6, v10}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->setVideoMapping(IIZ)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    sget-object v1, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_DUMPMV:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v9

    new-instance v6, Lorg/jcodec/api/transcode/filters/DumpMvFilter;

    const/4 v8, 0x0

    invoke-direct {v6, v8}, Lorg/jcodec/api/transcode/filters/DumpMvFilter;-><init>(Z)V

    invoke-virtual {v5, v1, v6}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->addFilter(ILorg/jcodec/api/transcode/Filter;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    goto :goto_14

    :cond_20
    const/4 v8, 0x0

    sget-object v1, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_DUMPMVJS:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v9

    new-instance v6, Lorg/jcodec/api/transcode/filters/DumpMvFilter;

    invoke-direct {v6, v9}, Lorg/jcodec/api/transcode/filters/DumpMvFilter;-><init>(Z)V

    invoke-virtual {v5, v1, v6}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->addFilter(ILorg/jcodec/api/transcode/Filter;)Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;

    :cond_21
    :goto_14
    sget-object v1, Lorg/jcodec/api/transcode/TranscodeMain;->FLAG_VIDEO_FILTER:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {v0, v11, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v9

    invoke-static {v1, v5, v6}, Lorg/jcodec/api/transcode/TranscodeMain;->addVideoFilters(Ljava/lang/String;Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;I)V

    :cond_22
    :goto_15
    add-int/lit8 v11, v11, 0x1

    move-object v1, v5

    move-object/from16 v8, v17

    move-object/from16 v9, v19

    move-object/from16 v6, v21

    const/4 v5, 0x0

    const/4 v10, 0x1

    goto/16 :goto_8

    :cond_23
    move-object v5, v1

    move-object/from16 v17, v8

    move-object/from16 v19, v9

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_16

    :cond_24
    invoke-virtual {v5}, Lorg/jcodec/api/transcode/Transcoder$TranscoderBuilder;->create()Lorg/jcodec/api/transcode/Transcoder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/api/transcode/Transcoder;->transcode()V

    return-void

    :cond_25
    :goto_16
    sget-object v0, Lorg/jcodec/api/transcode/TranscodeMain;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    move-object/from16 v1, v17

    move-object/from16 v2, v19

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/common/tools/MainUtils;->printHelpVarArgs([Lorg/jcodec/common/tools/MainUtils$Flag;[Ljava/lang/String;)V

    return-void
.end method

.method private static selectSuitableTrack(Ljava/lang/String;Lorg/jcodec/common/Format;Lorg/jcodec/common/TrackType;)Lorg/jcodec/common/Tuple$_3;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/jcodec/common/Format;",
            "Lorg/jcodec/common/TrackType;",
            ")",
            "Lorg/jcodec/common/Tuple$_3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/common/Codec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lorg/jcodec/common/JCodecUtil;->createM2TSDemuxer(Ljava/io/File;Lorg/jcodec/common/TrackType;)Lorg/jcodec/common/Tuple$_2;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v2}, Lorg/jcodec/common/JCodecUtil;->createDemuxer(Lorg/jcodec/common/Format;Ljava/io/File;)Lorg/jcodec/common/Demuxer;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/jcodec/common/Tuple;->_2(Ljava/lang/Object;Ljava/lang/Object;)Lorg/jcodec/common/Tuple$_2;

    move-result-object p0

    :goto_0
    const/4 p1, 0x0

    if-eqz p0, :cond_4

    iget-object v0, p0, Lorg/jcodec/common/Tuple$_2;->v1:Ljava/lang/Object;

    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    sget-object v0, Lorg/jcodec/common/TrackType;->VIDEO:Lorg/jcodec/common/TrackType;

    if-ne p2, v0, :cond_2

    iget-object p2, p0, Lorg/jcodec/common/Tuple$_2;->v1:Ljava/lang/Object;

    check-cast p2, Lorg/jcodec/common/Demuxer;

    invoke-interface {p2}, Lorg/jcodec/common/Demuxer;->getVideoTracks()Ljava/util/List;

    move-result-object p2

    goto :goto_1

    :cond_2
    iget-object p2, p0, Lorg/jcodec/common/Tuple$_2;->v1:Ljava/lang/Object;

    check-cast p2, Lorg/jcodec/common/Demuxer;

    invoke-interface {p2}, Lorg/jcodec/common/Demuxer;->getAudioTracks()Ljava/util/List;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/common/DemuxerTrack;

    invoke-static {v0}, Lorg/jcodec/api/transcode/TranscodeMain;->detectVideoDecoder(Lorg/jcodec/common/DemuxerTrack;)Lorg/jcodec/common/Codec;

    move-result-object v0

    sget-object v2, Lorg/jcodec/api/transcode/TranscodeMain;->supportedDecoders:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p0, p0, Lorg/jcodec/common/Tuple$_2;->v0:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lorg/jcodec/common/Tuple;->_3(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lorg/jcodec/common/Tuple$_3;

    move-result-object p0

    return-object p0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    return-object p1
.end method
