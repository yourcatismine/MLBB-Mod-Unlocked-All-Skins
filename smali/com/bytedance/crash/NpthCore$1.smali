.class final Lcom/bytedance/crash/NpthCore$1;
.super Ljava/lang/Object;
.source "NpthCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthCore;->setAnrInfoFileObserver(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/crash/IFileContentGetter;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/NpthCore$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/NpthCore$1;->b:Lcom/bytedance/crash/IFileContentGetter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/NpthCore$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/crash/NpthCore$1;->b:Lcom/bytedance/crash/IFileContentGetter;

    invoke-static {v0, v1}, Lcom/bytedance/crash/anr/f;->registerObserverAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V

    :cond_0
    return-void
.end method
