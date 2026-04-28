.class Lcom/bytedance/apm6/disk/e$a;
.super Ljava/lang/Object;
.source "DiskStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/disk/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# static fields
.field public static final TYPE_CUSTOM:Ljava/lang/String; = "custom"

.field public static final TYPE_NORMAL:Ljava/lang/String; = "normal"


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/disk/e;

.field public isFolder:Z

.field public nextDisk:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/disk/e$a;",
            ">;"
        }
    .end annotation
.end field

.field public path:Ljava/lang/String;

.field public reportType:Ljava/lang/String;

.field public size:J

.field public sizeRate:F


# direct methods
.method private constructor <init>(Lcom/bytedance/apm6/disk/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$a;->a:Lcom/bytedance/apm6/disk/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "normal"

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$a;->reportType:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/disk/e$a;->nextDisk:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/disk/e;Lcom/bytedance/apm6/disk/e$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/disk/e$a;-><init>(Lcom/bytedance/apm6/disk/e;)V

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/disk/e$a;->path:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$a;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$a;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->a(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "internal"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$a;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$a;->a:Lcom/bytedance/apm6/disk/e;

    invoke-static {v1}, Lcom/bytedance/apm6/disk/e;->b(Lcom/bytedance/apm6/disk/e;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "external"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "path"

    invoke-direct {p0}, Lcom/bytedance/apm6/disk/e$a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "size"

    iget-wide v2, p0, Lcom/bytedance/apm6/disk/e$a;->size:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "size_rate"

    iget v2, p0, Lcom/bytedance/apm6/disk/e$a;->sizeRate:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "is_folder"

    iget-boolean v2, p0, Lcom/bytedance/apm6/disk/e$a;->isFolder:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "report_type"

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e$a;->reportType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/e$a;->nextDisk:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm6/disk/e$a;->nextDisk:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/disk/e$a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/disk/e$a;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    const-string v2, "next_disk"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_1
    return-object v0
.end method
