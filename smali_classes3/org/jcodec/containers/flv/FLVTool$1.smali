.class synthetic Lorg/jcodec/containers/flv/FLVTool$1;
.super Ljava/lang/Object;
.source "FLVTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$jcodec$common$Codec:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lorg/jcodec/common/Codec;->values()[Lorg/jcodec/common/Codec;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$1;->$SwitchMap$org$jcodec$common$Codec:[I

    :try_start_0
    sget-object v1, Lorg/jcodec/common/Codec;->AAC:Lorg/jcodec/common/Codec;

    invoke-virtual {v1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lorg/jcodec/containers/flv/FLVTool$1;->$SwitchMap$org$jcodec$common$Codec:[I

    sget-object v1, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    invoke-virtual {v1}, Lorg/jcodec/common/Codec;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
