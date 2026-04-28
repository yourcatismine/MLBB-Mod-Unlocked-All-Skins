.class Lcom/bytedance/crash/upload/j$6;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"

# interfaces
.implements Lcom/bytedance/crash/entity/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/j;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/bytedance/crash/upload/j;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/j;I)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/j$6;->b:Lcom/bytedance/crash/upload/j;

    iput p2, p0, Lcom/bytedance/crash/upload/j$6;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public upload(Lorg/json/JSONObject;)Z
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/crash/upload/j$6;->a:I

    const-string v2, "header"

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getEventUploadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getExceptionUploadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/upload/f;->uploadEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return v3
.end method
