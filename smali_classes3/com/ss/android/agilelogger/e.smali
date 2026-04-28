.class Lcom/ss/android/agilelogger/e;
.super Ljava/lang/Object;
.source "LibLoader.java"

# interfaces
.implements Lcom/bytedance/android/alog/b;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadLibrary(Ljava/lang/String;)V
    .locals 1

    const-string p1, "alog"

    :try_start_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->sConfig:Lcom/ss/android/agilelogger/b;

    invoke-virtual {v0}, Lcom/ss/android/agilelogger/b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/librarian/b;->loadLibraryForModule(Ljava/lang/String;Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    invoke-static {p1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
