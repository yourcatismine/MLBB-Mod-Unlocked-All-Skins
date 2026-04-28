.class synthetic Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;
.super Ljava/lang/Object;
.source "PLUploadSetting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->values()[Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;->a:[I

    :try_start_0
    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONE0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;->a:[I

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONE1:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;->a:[I

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONE2:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;->a:[I

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONENA0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$a;->a:[I

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONEAS0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    return-void
.end method
