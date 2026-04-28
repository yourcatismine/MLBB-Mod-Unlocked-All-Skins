.class public Lcom/bytedance/crash/nativecrash/g$c;
.super Ljava/lang/Object;
.source "NativeFileParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/nativecrash/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public mFdCount:I

.field public mLeakThreadCount:I

.field public mNativeUUID:Ljava/lang/String;

.field public mOOMReason:Ljava/lang/String;

.field public mRSS:I

.field public mThreadsCount:I

.field public mVmsize:I

.field public mmapsSize:Lorg/json/JSONArray;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->mmapsSize:Lorg/json/JSONArray;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->a:Ljava/util/Map;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/nativecrash/g$c;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/nativecrash/g$c;->a:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public filterCrashBody(Lorg/json/JSONObject;)V
    .locals 8

    const-string v0, "has_dump"

    const-string v1, "true"

    const-string v2, "filters"

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->mVmsize:I

    int-to-long v0, v0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->getNativeOOMThreshold()J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    cmp-long v7, v0, v3

    if-lez v7, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "memory_leak"

    invoke-static {p1, v2, v1, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->mFdCount:I

    const/16 v1, 0x3c0

    if-le v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fd_leak"

    invoke-static {p1, v2, v1, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->mThreadsCount:I

    const/16 v1, 0x15e

    if-le v0, v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "threads_leak"

    invoke-static {p1, v2, v1, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->mLeakThreadCount:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "leak_threads_count"

    invoke-static {p1, v2, v1, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_0
    const-string v0, "memory_size"

    iget v1, p0, Lcom/bytedance/crash/nativecrash/g$c;->mVmsize:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "rss"

    iget v1, p0, Lcom/bytedance/crash/nativecrash/g$c;->mRSS:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    nop

    :goto_3
    const-string v0, "native_oom_reason"

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/g$c;->mOOMReason:Ljava/lang/String;

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "maps_size"

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/g$c;->mmapsSize:Lorg/json/JSONArray;

    const-string v3, "custom_long"

    invoke-static {p1, v3, v0, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->mVmsize:I

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v3, -0x80000000

    const-string/jumbo v4, "vmsize_range"

    if-le v0, v1, :cond_3

    if-gt v0, v3, :cond_3

    const-string v0, "1G < VmSize <= 2G"

    invoke-static {p1, v2, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_3
    const/high16 v1, -0x40000000    # -2.0f

    if-le v0, v3, :cond_4

    if-gt v0, v1, :cond_4

    const-string v0, "2G < VmSize <= 3G"

    invoke-static {p1, v2, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_4
    if-le v0, v1, :cond_5

    if-gtz v0, :cond_5

    const-string v0, "3G < VmSize <= 4G"

    invoke-static {p1, v2, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_5
    if-lez v0, :cond_6

    if-gtz v0, :cond_6

    const-string v0, "4G < VmSize <= 8G"

    invoke-static {p1, v2, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_6
    const-string v0, "VmSize > 8G"

    invoke-static {p1, v2, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_4
    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/g$c;->a:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v2, v3, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5

    :cond_7
    return-void
.end method
