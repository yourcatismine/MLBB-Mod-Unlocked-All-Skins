.class public Lcom/adjust/sdk/oaid/AdjustOaid;
.super Ljava/lang/Object;
.source "AdjustOaid.java"


# static fields
.field static isMsaSdkAvailable:Z

.field static isOaidToBeRead:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static doNotReadOaid()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/adjust/sdk/oaid/AdjustOaid;->isOaidToBeRead:Z

    return-void
.end method

.method public static readOaid()V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/adjust/sdk/oaid/AdjustOaid;->isOaidToBeRead:Z

    const-string v1, "com.bun.miitmdid.core.MdidSdkHelper"

    invoke-static {v1}, Lcom/adjust/sdk/Reflection;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/adjust/sdk/oaid/AdjustOaid;->isMsaSdkAvailable:Z

    return-void
.end method

.method public static readOaid(Landroid/content/Context;)V
    .locals 0

    invoke-static {}, Lcom/adjust/sdk/oaid/AdjustOaid;->readOaid()V

    return-void
.end method
