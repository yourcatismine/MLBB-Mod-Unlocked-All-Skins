.class final Lcom/bytedance/crash/upload/j$7;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"

# interfaces
.implements Lcom/bytedance/crash/entity/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/j;->uploadOne(Lcom/bytedance/crash/entity/d;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public upload(Lorg/json/JSONObject;)Z
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getExceptionUploadUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "header"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/upload/f;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 p1, 0x1

    return p1
.end method
