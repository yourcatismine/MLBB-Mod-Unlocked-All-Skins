.class public Lcom/bytedance/framwork/core/sdkmonitor/i;
.super Ljava/lang/Object;
.source "MonitorHelper.java"


# static fields
.field private static a:Ljava/lang/String;

.field private static b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getProcessName(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/i;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/framwork/core/sdklib/util/f;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/framwork/core/sdkmonitor/i;->a:Ljava/lang/String;

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdkmonitor/i;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static getShortProcessName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/i;->b:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/framwork/core/sdklib/util/f;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "p"

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ":"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/framwork/core/sdkmonitor/i;->b:Ljava/lang/String;

    const-string v0, "."

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/framwork/core/sdkmonitor/i;->b:Ljava/lang/String;

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdkmonitor/i;->b:Ljava/lang/String;

    return-object p0
.end method
