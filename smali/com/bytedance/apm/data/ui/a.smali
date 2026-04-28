.class public Lcom/bytedance/apm/data/ui/a;
.super Ljava/lang/Object;
.source "ActionRecord.java"


# static fields
.field private static volatile a:Lcom/bytedance/apm/data/ui/a;


# instance fields
.field private b:Lcom/bytedance/apm/structure/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/structure/b<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm/structure/b;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lcom/bytedance/apm/structure/b;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/apm/data/ui/a;->b:Lcom/bytedance/apm/structure/b;

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/data/ui/a;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/data/ui/a;->a:Lcom/bytedance/apm/data/ui/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/data/ui/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/data/ui/a;->a:Lcom/bytedance/apm/data/ui/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/data/ui/a;

    invoke-direct {v1}, Lcom/bytedance/apm/data/ui/a;-><init>()V

    sput-object v1, Lcom/bytedance/apm/data/ui/a;->a:Lcom/bytedance/apm/data/ui/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm/data/ui/a;->a:Lcom/bytedance/apm/data/ui/a;

    return-object v0
.end method


# virtual methods
.method public addRecord(Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/ui/a;->b:Lcom/bytedance/apm/structure/b;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/structure/b;->enqueue(Ljava/lang/Object;)V

    return-void
.end method

.method public getRecords()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/data/ui/a;->b:Lcom/bytedance/apm/structure/b;

    invoke-virtual {v0}, Lcom/bytedance/apm/structure/b;->toList()Ljava/util/LinkedList;

    move-result-object v0

    return-object v0
.end method
