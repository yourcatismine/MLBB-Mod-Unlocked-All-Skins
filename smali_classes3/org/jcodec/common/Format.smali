.class public final enum Lorg/jcodec/common/Format;
.super Ljava/lang/Enum;
.source "Format.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/jcodec/common/Format;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/jcodec/common/Format;

.field public static final enum AVI:Lorg/jcodec/common/Format;

.field public static final enum FLV:Lorg/jcodec/common/Format;

.field public static final enum H264:Lorg/jcodec/common/Format;

.field public static final enum IMG:Lorg/jcodec/common/Format;

.field public static final enum IVF:Lorg/jcodec/common/Format;

.field public static final enum MJPEG:Lorg/jcodec/common/Format;

.field public static final enum MKV:Lorg/jcodec/common/Format;

.field public static final enum MOV:Lorg/jcodec/common/Format;

.field public static final enum MPEG_AUDIO:Lorg/jcodec/common/Format;

.field public static final enum MPEG_PS:Lorg/jcodec/common/Format;

.field public static final enum MPEG_TS:Lorg/jcodec/common/Format;

.field public static final enum RAW:Lorg/jcodec/common/Format;

.field public static final enum WAV:Lorg/jcodec/common/Format;

.field public static final enum WEBP:Lorg/jcodec/common/Format;

.field public static final enum Y4M:Lorg/jcodec/common/Format;


# instance fields
.field private audio:Z

.field private video:Z


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v0, Lorg/jcodec/common/Format;

    const-string v1, "MOV"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v0, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    new-instance v1, Lorg/jcodec/common/Format;

    const-string v4, "MPEG_PS"

    invoke-direct {v1, v4, v3, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v1, Lorg/jcodec/common/Format;->MPEG_PS:Lorg/jcodec/common/Format;

    new-instance v4, Lorg/jcodec/common/Format;

    const-string v5, "MPEG_TS"

    const/4 v6, 0x2

    invoke-direct {v4, v5, v6, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v4, Lorg/jcodec/common/Format;->MPEG_TS:Lorg/jcodec/common/Format;

    new-instance v5, Lorg/jcodec/common/Format;

    const-string v7, "MKV"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v5, Lorg/jcodec/common/Format;->MKV:Lorg/jcodec/common/Format;

    new-instance v7, Lorg/jcodec/common/Format;

    const-string v9, "H264"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v3, v2}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v7, Lorg/jcodec/common/Format;->H264:Lorg/jcodec/common/Format;

    new-instance v9, Lorg/jcodec/common/Format;

    const-string v11, "RAW"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v9, Lorg/jcodec/common/Format;->RAW:Lorg/jcodec/common/Format;

    new-instance v11, Lorg/jcodec/common/Format;

    const-string v13, "FLV"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v11, Lorg/jcodec/common/Format;->FLV:Lorg/jcodec/common/Format;

    new-instance v13, Lorg/jcodec/common/Format;

    const-string v15, "AVI"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v3, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v13, Lorg/jcodec/common/Format;->AVI:Lorg/jcodec/common/Format;

    new-instance v15, Lorg/jcodec/common/Format;

    const-string v14, "IMG"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12, v3, v2}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v15, Lorg/jcodec/common/Format;->IMG:Lorg/jcodec/common/Format;

    new-instance v14, Lorg/jcodec/common/Format;

    const-string v12, "IVF"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10, v3, v2}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v14, Lorg/jcodec/common/Format;->IVF:Lorg/jcodec/common/Format;

    new-instance v12, Lorg/jcodec/common/Format;

    const-string v10, "MJPEG"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8, v3, v2}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v12, Lorg/jcodec/common/Format;->MJPEG:Lorg/jcodec/common/Format;

    new-instance v10, Lorg/jcodec/common/Format;

    const-string v8, "Y4M"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6, v3, v2}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v10, Lorg/jcodec/common/Format;->Y4M:Lorg/jcodec/common/Format;

    new-instance v8, Lorg/jcodec/common/Format;

    const-string v6, "WAV"

    move-object/from16 v16, v10

    const/16 v10, 0xc

    invoke-direct {v8, v6, v10, v2, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v8, Lorg/jcodec/common/Format;->WAV:Lorg/jcodec/common/Format;

    new-instance v6, Lorg/jcodec/common/Format;

    const-string v10, "WEBP"

    move-object/from16 v17, v8

    const/16 v8, 0xd

    invoke-direct {v6, v10, v8, v3, v2}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v6, Lorg/jcodec/common/Format;->WEBP:Lorg/jcodec/common/Format;

    new-instance v10, Lorg/jcodec/common/Format;

    const-string v8, "MPEG_AUDIO"

    move-object/from16 v18, v6

    const/16 v6, 0xe

    invoke-direct {v10, v8, v6, v2, v3}, Lorg/jcodec/common/Format;-><init>(Ljava/lang/String;IZZ)V

    sput-object v10, Lorg/jcodec/common/Format;->MPEG_AUDIO:Lorg/jcodec/common/Format;

    const/16 v8, 0xf

    new-array v8, v8, [Lorg/jcodec/common/Format;

    aput-object v0, v8, v2

    aput-object v1, v8, v3

    const/4 v0, 0x2

    aput-object v4, v8, v0

    const/4 v0, 0x3

    aput-object v5, v8, v0

    const/4 v0, 0x4

    aput-object v7, v8, v0

    const/4 v0, 0x5

    aput-object v9, v8, v0

    const/4 v0, 0x6

    aput-object v11, v8, v0

    const/4 v0, 0x7

    aput-object v13, v8, v0

    const/16 v0, 0x8

    aput-object v15, v8, v0

    const/16 v0, 0x9

    aput-object v14, v8, v0

    const/16 v0, 0xa

    aput-object v12, v8, v0

    const/16 v0, 0xb

    aput-object v16, v8, v0

    const/16 v0, 0xc

    aput-object v17, v8, v0

    const/16 v0, 0xd

    aput-object v18, v8, v0

    aput-object v10, v8, v6

    sput-object v8, Lorg/jcodec/common/Format;->$VALUES:[Lorg/jcodec/common/Format;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-boolean p3, p0, Lorg/jcodec/common/Format;->video:Z

    iput-boolean p4, p0, Lorg/jcodec/common/Format;->audio:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/jcodec/common/Format;
    .locals 1

    const-class v0, Lorg/jcodec/common/Format;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/jcodec/common/Format;

    return-object p0
.end method

.method public static values()[Lorg/jcodec/common/Format;
    .locals 1

    sget-object v0, Lorg/jcodec/common/Format;->$VALUES:[Lorg/jcodec/common/Format;

    invoke-virtual {v0}, [Lorg/jcodec/common/Format;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/common/Format;

    return-object v0
.end method


# virtual methods
.method public isAudio()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/Format;->audio:Z

    return v0
.end method

.method public isVideo()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/Format;->video:Z

    return v0
.end method
