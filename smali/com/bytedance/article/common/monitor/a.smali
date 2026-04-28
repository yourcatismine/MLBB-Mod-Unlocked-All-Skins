.class public Lcom/bytedance/article/common/monitor/a;
.super Ljava/lang/Object;
.source "ImageMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/article/common/monitor/a$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/article/common/monitor/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/article/common/monitor/a;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/article/common/monitor/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/article/common/monitor/a$a;->a()Lcom/bytedance/article/common/monitor/a;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public monitorImageSample(Ljava/lang/String;ILjava/lang/String;JLorg/json/JSONObject;)V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "ImageMonitor has not worked, please use ByteFresco or ByteGlide"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
