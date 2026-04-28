.class Lcom/bytedance/crash/upload/t$1;
.super Landroid/os/FileObserver;
.source "NetworkDisasterManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/t;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/upload/t;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/t;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/t$1;->a:Lcom/bytedance/crash/upload/t;

    invoke-direct {p0, p2, p3}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .locals 2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "disaster: FileObserver event="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    and-int/lit8 p2, p1, 0x8

    if-nez p2, :cond_0

    and-int/lit16 p1, p1, 0x400

    if-eqz p1, :cond_2

    :cond_0
    iget-object p1, p0, Lcom/bytedance/crash/upload/t$1;->a:Lcom/bytedance/crash/upload/t;

    invoke-static {p1}, Lcom/bytedance/crash/upload/t;->a(Lcom/bytedance/crash/upload/t;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "disaster: current process updating file"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/bytedance/crash/upload/t$1;->a:Lcom/bytedance/crash/upload/t;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/bytedance/crash/upload/t;->a(Lcom/bytedance/crash/upload/t;Z)Z

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object p1

    new-instance p2, Lcom/bytedance/crash/upload/t$1$1;

    invoke-direct {p2, p0}, Lcom/bytedance/crash/upload/t$1$1;-><init>(Lcom/bytedance/crash/upload/t$1;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
