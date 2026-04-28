.class public Lcom/bytedance/crash/NpthAlogApi;
.super Ljava/lang/Object;
.source "NpthAlogApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;,
        Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;
    }
.end annotation


# static fields
.field private static a:Ljava/lang/Runnable;

.field private static b:Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;

.field private static c:Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthAlogApi;->b:Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;

    return-void
.end method

.method static a(Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthAlogApi;->c:Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;

    return-void
.end method

.method static a(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthAlogApi;->a:Ljava/lang/Runnable;

    return-void
.end method

.method public static flushAlogSync()V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthAlogApi;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public static getAlogFiles(JLjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/NpthAlogApi;->b:Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;->getFiles(JLjava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getAlogFilesInit()Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthAlogApi;->b:Lcom/bytedance/crash/NpthAlogApi$AlogGetFilesInterface;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isAlogInit()Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthAlogApi;->c:Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/crash/NpthAlogApi$AlogInitInterface;->isInited()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static sAlogFlushInit()Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthAlogApi;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
