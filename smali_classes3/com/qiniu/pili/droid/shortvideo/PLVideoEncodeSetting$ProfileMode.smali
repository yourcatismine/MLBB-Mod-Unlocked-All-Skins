.class public final enum Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;
.super Ljava/lang/Enum;
.source "PLVideoEncodeSetting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ProfileMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

.field public static final enum BASELINE:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

.field public static final enum HIGH:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

.field public static final enum MAIN:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    const-string v1, "BASELINE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->BASELINE:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    const-string v3, "MAIN"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->MAIN:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    const-string v5, "HIGH"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->HIGH:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    return-object v0
.end method
