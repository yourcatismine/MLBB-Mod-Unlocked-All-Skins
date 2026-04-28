.class public Lcom/bytedance/apm/logging/e;
.super Ljava/lang/Object;
.source "Logger.java"


# static fields
.field private static a:Lcom/bytedance/apm/logging/d;

.field private static b:Lcom/bytedance/apm/logging/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/logging/e$1;

    invoke-direct {v0}, Lcom/bytedance/apm/logging/e$1;-><init>()V

    sput-object v0, Lcom/bytedance/apm/logging/e;->a:Lcom/bytedance/apm/logging/d;

    sput-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a([Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/bytedance/apm/logging/e;->b([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs b([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x190

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs d(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/d;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static varargs e(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/d;->e(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static getImpl()Lcom/bytedance/apm/logging/d;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    return-object v0
.end method

.method public static varargs i(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/d;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static varargs iJson(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    array-length v1, p1

    rem-int/lit8 v2, v1, 0x2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    :try_start_0
    aget-object v4, p1, v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    aget-object v5, p1, v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x2

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    sget-object p1, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-interface {p1, p0, v1}, Lcom/bytedance/apm/logging/d;->i(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_2
    :goto_1
    return-void
.end method

.method public static varargs printErrStackTrace(Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/apm/logging/d;->printErrStackTrace(Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static seApmLogImp(Lcom/bytedance/apm/logging/d;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    return-void
.end method

.method public static varargs v(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/d;->v(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static varargs w(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/logging/e;->b:Lcom/bytedance/apm/logging/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/bytedance/apm/logging/d;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method
