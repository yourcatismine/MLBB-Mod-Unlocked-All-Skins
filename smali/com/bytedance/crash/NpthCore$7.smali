.class final Lcom/bytedance/crash/NpthCore$7;
.super Ljava/lang/Object;
.source "NpthCore.java"

# interfaces
.implements Lcom/bytedance/crash/NpthApi$RetraceDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthCore;->c(Z)V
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
.method public getData()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lcom/bytedance/crash/entity/b;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/b;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/util/ac;->getReleaseBuild()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x10

    if-le v2, v3, :cond_0

    const-string v2, "release_build"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getCommonParams()Lcom/bytedance/crash/ICommonParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/entity/b;->setPluginInfo(Lcom/bytedance/crash/ICommonParams;)Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
