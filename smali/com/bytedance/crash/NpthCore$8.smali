.class final Lcom/bytedance/crash/NpthCore$8;
.super Lcom/bytedance/crash/mira/c$b;
.source "NpthCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthCore;->c(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/mira/c$b;-><init>()V

    return-void
.end method


# virtual methods
.method public onPluginInstallResult(Ljava/lang/String;Z)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/bytedance/crash/mira/c$b;->onPluginInstallResult(Ljava/lang/String;Z)V

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-void
.end method

.method public onPluginLoaded(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/crash/mira/c$b;->onPluginLoaded(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->updateWhenChange()V

    return-void
.end method
