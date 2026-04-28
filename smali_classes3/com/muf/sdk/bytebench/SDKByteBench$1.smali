.class final Lcom/muf/sdk/bytebench/SDKByteBench$1;
.super Ljava/lang/Object;
.source "SDKByteBench.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/bytebench/SDKByteBench;->getDeviceFeature(Lcom/benchmark/port/IByteBenchStrategy;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$bundle:Landroid/os/Bundle;

.field final synthetic val$features:[Lcom/benchmark/port/BTCFeature;

.field final synthetic val$fs:[Ljava/lang/String;

.field final synthetic val$gameObject:Ljava/lang/String;

.field final synthetic val$strategy:Lcom/benchmark/port/IByteBenchStrategy;


# direct methods
.method constructor <init>(Lcom/benchmark/port/IByteBenchStrategy;[Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$strategy:Lcom/benchmark/port/IByteBenchStrategy;

    iput-object p2, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$features:[Lcom/benchmark/port/BTCFeature;

    iput-object p3, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$bundle:Landroid/os/Bundle;

    iput-object p4, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$fs:[Ljava/lang/String;

    iput-object p5, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$gameObject:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-string v0, "SDKByteBench"

    :try_start_0
    iget-object v1, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$strategy:Lcom/benchmark/port/IByteBenchStrategy;

    iget-object v2, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$features:[Lcom/benchmark/port/BTCFeature;

    iget-object v3, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$bundle:Landroid/os/Bundle;

    invoke-interface {v1, v2, v3}, Lcom/benchmark/port/IByteBenchStrategy;->getDeviceFeature([Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)Ljava/lang/Boolean;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$fs:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    iget-object v6, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$bundle:Landroid/os/Bundle;

    invoke-virtual {v6, v5}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "GetScore, K: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " V: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v6, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$bundle:Landroid/os/Bundle;

    invoke-virtual {v6, v5}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v6

    float-to-double v6, v6

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    sget-boolean v2, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    iget-object v2, p0, Lcom/muf/sdk/bytebench/SDKByteBench$1;->val$gameObject:Ljava/lang/String;

    const-string v3, "OnGetScore"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3, v1}, Lcom/muf/sdk/bytebench/SDKByteBench;->access$000(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    sget-boolean v2, Lcom/muf/sdk/bytebench/SDKByteBench;->sandbox:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDeviceFeature, score to json error. Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method
