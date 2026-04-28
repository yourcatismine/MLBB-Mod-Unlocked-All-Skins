.class public Lcom/bytedance/apm/block/h;
.super Ljava/lang/Object;
.source "FluencySceneManager.java"


# static fields
.field private static a:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Ljava/lang/String;

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/bytedance/apm/block/h;->a:Ljava/util/HashSet;

    const-string v0, ""

    sput-object v0, Lcom/bytedance/apm/block/h;->b:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/block/h;->c:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addScene(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/block/h;->c:Z

    sget-object v0, Lcom/bytedance/apm/block/h;->a:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static getInjectScene()Ljava/lang/String;
    .locals 2

    sget-boolean v0, Lcom/bytedance/apm/block/h;->c:Z

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/bytedance/apm/block/h;->a:Ljava/util/HashSet;

    const-string v1, ","

    invoke-static {v0, v1}, Lcom/bytedance/apm/util/m;->listToString(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/block/h;->b:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/block/h;->c:Z
    :try_end_0
    .catch Ljava/util/ConcurrentModificationException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    sget-object v0, Lcom/bytedance/apm/block/h;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static removeScene(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/block/h;->c:Z

    sget-object v0, Lcom/bytedance/apm/block/h;->a:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method
