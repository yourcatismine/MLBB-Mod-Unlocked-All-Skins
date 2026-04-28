.class public Lcom/bytedance/crash/NpthApi;
.super Ljava/lang/Object;
.source "NpthApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/NpthApi$RetraceDataCallback;,
        Lcom/bytedance/crash/NpthApi$CustomDataCallback;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/crash/NpthApi;

.field private static b:Lcom/bytedance/crash/NpthApi$RetraceDataCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-object p0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    return-void
.end method

.method public static addCustomData(Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/NpthApi;->a(Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V

    :cond_0
    return-void
.end method

.method public static addTags(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/NpthApi;->a(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public static checkInnerSoFile(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0}, Lcom/bytedance/crash/NpthApi;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static checkInnerSoFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/NpthApi;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getByTraceID()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/crash/NpthApi;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getRetraceParams()Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->b:Lcom/bytedance/crash/NpthApi$RetraceDataCallback;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/crash/NpthApi$RetraceDataCallback;->getData()Lorg/json/JSONObject;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static registerSDKVersion(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/NpthApi;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setRetraceData(Lcom/bytedance/crash/NpthApi$RetraceDataCallback;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthApi;->b:Lcom/bytedance/crash/NpthApi$RetraceDataCallback;

    return-void
.end method

.method public static startMonitor()V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/crash/NpthApi;->a()V

    :cond_0
    return-void
.end method

.method public static uploadKilledHistory()V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthApi;->a:Lcom/bytedance/crash/NpthApi;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/crash/NpthApi;->c()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected a()V
    .locals 0

    return-void
.end method

.method protected a(Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V
    .locals 0

    return-void
.end method

.method protected a(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected a(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method protected b()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method protected b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected c()V
    .locals 0

    return-void
.end method
