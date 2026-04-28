.class final Lcom/bytedance/crash/anr/f$1;
.super Landroid/os/FileObserver;
.source "ANRUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/f;->registerObserverAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/IFileContentGetter;

.field final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILcom/bytedance/crash/IFileContentGetter;Ljava/lang/String;)V
    .locals 0

    iput-object p3, p0, Lcom/bytedance/crash/anr/f$1;->a:Lcom/bytedance/crash/IFileContentGetter;

    iput-object p4, p0, Lcom/bytedance/crash/anr/f$1;->b:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .locals 1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/crash/anr/f$1;->a:Lcom/bytedance/crash/IFileContentGetter;

    iget-object v0, p0, Lcom/bytedance/crash/anr/f$1;->b:Ljava/lang/String;

    invoke-interface {p1, v0, p2}, Lcom/bytedance/crash/IFileContentGetter;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/anr/f;->a(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p2

    const-string v0, "NPTH_CATCH"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
