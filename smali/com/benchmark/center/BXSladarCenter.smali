.class public Lcom/benchmark/center/BXSladarCenter;
.super Ljava/lang/Object;
.source "BXSladarCenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteBench SladarCenter"

.field private static mListener:Lcom/benchmark/tools/BTCListener$BTCSlardarListener;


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

.method public static onException(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onException: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ByteBench SladarCenter"

    invoke-static {v1, v0}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/benchmark/center/BXSladarCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCSlardarListener;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/benchmark/tools/BTCListener$BTCSlardarListener;->onException(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    const-string p0, "mListener is null"

    invoke-static {v1, p0}, Lcom/benchmark/tools/BXLogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static onException(Ljava/lang/Throwable;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onException: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ByteBench SladarCenter"

    invoke-static {v1, v0}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/benchmark/center/BXSladarCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCSlardarListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/benchmark/tools/BTCListener$BTCSlardarListener;->onException(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    const-string p0, "mListener is null"

    invoke-static {v1, p0}, Lcom/benchmark/tools/BXLogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static declared-synchronized setListener(Lcom/benchmark/tools/BTCListener$BTCSlardarListener;)V
    .locals 1

    const-class v0, Lcom/benchmark/center/BXSladarCenter;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/benchmark/center/BXSladarCenter;->mListener:Lcom/benchmark/tools/BTCListener$BTCSlardarListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
