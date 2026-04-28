.class Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;
.super Ljava/lang/Object;
.source "GameRTCEngineImpl.java"

# interfaces
.implements Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/GameRTCEngineImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GameRTCNativeLibraryLoader"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final mGameRTCNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;->mGameRTCNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    iput-object p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public load(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "GameRTCEngineImpl"

    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;->mGameRTCNativeLibraryLoader:Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-interface {v1, p1}, Lcom/ss/bytertc/engine/loader/RTCNativeLibraryLoader;->load(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception v1

    const/4 v2, 0x0

    :try_start_1
    iget-object v3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$GameRTCNativeLibraryLoader;->context:Landroid/content/Context;

    invoke-static {p1, v3}, Lcom/bytedance/librarian/Librarian;->loadLibraryForModule(Ljava/lang/String;Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to load native library: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2

    :catchall_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "load so error:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method
