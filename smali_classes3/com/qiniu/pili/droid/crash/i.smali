.class public Lcom/qiniu/pili/droid/crash/i;
.super Ljava/lang/Object;
.source "ReportBuilder.java"


# instance fields
.field private a:Ljava/lang/Throwable;

.field private b:Ljava/lang/Thread;

.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->c:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->d:Ljava/util/Map;

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/i;->e:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method a(Lcom/qiniu/pili/droid/crash/ReportField;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->d:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->c:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method a(Ljava/lang/Thread;)Lcom/qiniu/pili/droid/crash/i;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/i;->b:Ljava/lang/Thread;

    return-object p0
.end method

.method public a(Ljava/lang/Throwable;)Lcom/qiniu/pili/droid/crash/i;
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/i;->a:Ljava/lang/Throwable;

    return-object p0
.end method

.method a(Ljava/util/Map;)Lcom/qiniu/pili/droid/crash/i;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/qiniu/pili/droid/crash/i;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object p0
.end method

.method a(Lcom/qiniu/pili/droid/crash/ReportField;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->d:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public a()V
    .locals 4

    new-instance v0, Lcom/qiniu/pili/droid/crash/d;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/i;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/crash/d;-><init>(Landroid/content/Context;)V

    :try_start_0
    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/crash/d;->a(Lcom/qiniu/pili/droid/crash/i;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/crash/d;->b(Lcom/qiniu/pili/droid/crash/i;)V

    invoke-static {}, Lcom/qiniu/pili/droid/crash/f;->f()Lcom/qiniu/pili/droid/crash/f;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/crash/f;->c()Ljava/io/File;

    move-result-object v2

    sget-object v3, Lcom/qiniu/pili/droid/crash/ReportField;->crash_time:Lcom/qiniu/pili/droid/crash/ReportField;

    invoke-virtual {p0, v3}, Lcom/qiniu/pili/droid/crash/i;->a(Lcom/qiniu/pili/droid/crash/ReportField;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1, p0}, Lcom/qiniu/pili/droid/crash/f;->a(Ljava/io/File;Lcom/qiniu/pili/droid/crash/i;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public b()Ljava/lang/Throwable;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->a:Ljava/lang/Throwable;

    return-object v0
.end method

.method public c()Ljava/lang/Thread;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/i;->b:Ljava/lang/Thread;

    return-object v0
.end method

.method d()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/qiniu/pili/droid/crash/i;->d:Ljava/util/Map;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v2, "__logs__"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method
