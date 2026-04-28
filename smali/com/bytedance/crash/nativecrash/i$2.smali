.class final Lcom/bytedance/crash/nativecrash/i$2;
.super Ljava/lang/Object;
.source "TerminateMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/nativecrash/i;->uploadAll(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Ljava/util/LinkedList;


# direct methods
.method constructor <init>(ZLjava/util/LinkedList;)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/nativecrash/i$2;->a:Z

    iput-object p2, p0, Lcom/bytedance/crash/nativecrash/i$2;->b:Ljava/util/LinkedList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->b()V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableKillHistoryErr()Z

    move-result v7

    if-nez v7, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/crash/nativecrash/i$2;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/i$2;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/nativecrash/i$a;

    iget-boolean v1, p0, Lcom/bytedance/crash/nativecrash/i$2;->a:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/bytedance/crash/nativecrash/i$a;->i:Ljava/io/File;

    iget-wide v2, v0, Lcom/bytedance/crash/nativecrash/i$a;->a:J

    const/4 v4, 0x0

    const-string v5, "forceUpload"

    move v6, v7

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/nativecrash/i;->a(Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;JLjava/io/File;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/bytedance/crash/nativecrash/i$a;->i:Ljava/io/File;

    iget-wide v2, v0, Lcom/bytedance/crash/nativecrash/i$a;->a:J

    const/4 v4, 0x0

    const-string v5, "remote"

    move v6, v7

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/nativecrash/i;->a(Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;JLjava/io/File;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_2
    return-void
.end method
