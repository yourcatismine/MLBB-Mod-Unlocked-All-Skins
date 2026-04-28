.class public Lcom/benchmark/center/BXNetTagCenter;
.super Ljava/lang/Object;
.source "BXNetTagCenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteBench NetTagCenter"

.field private static mListener:Lcom/benchmark/tools/BTCListener$BTCNetTagListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHeaderTag(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "getNetTag"

    const-string v1, "ByteBench NetTagCenter"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/benchmark/center/BXNetTagCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCNetTagListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/benchmark/tools/BTCListener$BTCNetTagListener;->getHeaderTag()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {p0, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_1

    :cond_1
    const-string p0, "getNetTag is null"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public static declared-synchronized setListener(Lcom/benchmark/tools/BTCListener$BTCNetTagListener;)V
    .locals 1

    const-class v0, Lcom/benchmark/center/BXNetTagCenter;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/benchmark/center/BXNetTagCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCNetTagListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
