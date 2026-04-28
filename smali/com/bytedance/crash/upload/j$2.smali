.class Lcom/bytedance/crash/upload/j$2;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/upload/j;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/j;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/j$2;->a:Lcom/bytedance/crash/upload/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/upload/j;->a()V

    iget-object v0, p0, Lcom/bytedance/crash/upload/j$2;->a:Lcom/bytedance/crash/upload/j;

    invoke-static {v0}, Lcom/bytedance/crash/upload/j;->a(Lcom/bytedance/crash/upload/j;)V

    iget-object v0, p0, Lcom/bytedance/crash/upload/j$2;->a:Lcom/bytedance/crash/upload/j;

    invoke-static {v0}, Lcom/bytedance/crash/upload/j;->c(Lcom/bytedance/crash/upload/j;)Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/j$2;->a:Lcom/bytedance/crash/upload/j;

    invoke-static {v1}, Lcom/bytedance/crash/upload/j;->b(Lcom/bytedance/crash/upload/j;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
