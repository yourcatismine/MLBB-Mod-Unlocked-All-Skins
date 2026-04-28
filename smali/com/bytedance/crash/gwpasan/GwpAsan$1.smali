.class Lcom/bytedance/crash/gwpasan/GwpAsan$1;
.super Ljava/lang/Thread;
.source "GwpAsan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/gwpasan/GwpAsan;->gwpAsanExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/gwpasan/GwpAsan;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/gwpasan/GwpAsan;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/gwpasan/GwpAsan$1;->a:Lcom/bytedance/crash/gwpasan/GwpAsan;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "XAsanTracker Init Failed code "

    const-string v1, "cannot create "

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/crash/gwpasan/GwpAsan$1;->a:Lcom/bytedance/crash/gwpasan/GwpAsan;

    invoke-static {v2}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Lcom/bytedance/crash/gwpasan/GwpAsan;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "XAsanTracker Init Failed load Lib Fail"

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a()Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "XASAN"

    if-nez v2, :cond_1

    :try_start_1
    const-string v0, "mLogDirectory is null"

    invoke-static {v3, v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->b()Z

    move-result v1

    invoke-static {v1}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Z)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "init params failed"

    invoke-static {v3, v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2f

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    aput-object v2, v1, v4

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    aput-object v2, v1, v5

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->d()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/gwpasan/GwpAsan;->getNativeLibDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x7

    aput-object v2, v1, v6

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/bytedance/crash/gwpasan/GwpAsan;->b(Z)Z

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v5

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v6

    if-eqz v2, :cond_4

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c()[Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(I[Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_4
    const/4 v2, -0x1

    :goto_0
    if-eq v1, v2, :cond_5

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V

    return-void

    :cond_5
    const-string v0, "init end"

    invoke-static {v3, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method
