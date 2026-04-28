.class Lcom/muf/sdk/gsdk/crash/GPM$2;
.super Lcom/bytedance/crash/upload/CrashUploadHandler;
.source "GPM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/gsdk/crash/GPM;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/CrashUploadHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public afterUploadOne(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;)V
    .locals 3

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$0()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/bytedance/crash/CrashType;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "crashUploadHandler, afterUploadOne type:%s\tinfo:%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "GPM"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;->getDataJson()Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/muf/sdk/gsdk/crash/GPM;->access$3(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V

    :cond_2
    :goto_0
    return-void
.end method
