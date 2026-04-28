.class public final enum Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;
.super Ljava/lang/Enum;
.source "PLUploadSetting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PLUploadZone"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

.field public static final enum ZONE0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

.field public static final enum ZONE1:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

.field public static final enum ZONE2:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

.field public static final enum ZONEAS0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

.field public static final enum ZONENA0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    const-string v1, "ZONE0"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONE0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    const-string v3, "ZONE1"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONE1:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    const-string v5, "ZONE2"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONE2:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    new-instance v5, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    const-string v7, "ZONENA0"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONENA0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    new-instance v7, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    const-string v9, "ZONEAS0"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->ZONEAS0:Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/PLUploadSetting$PLUploadZone;

    return-object v0
.end method
