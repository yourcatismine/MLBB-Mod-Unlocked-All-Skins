.class final Lcom/bytedance/crash/anr/k$2;
.super Landroid/os/FileObserver;
.source "AnrManagerNew.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/k;->startAnrObserver(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/io/File;)V
    .locals 0

    iput-object p3, p0, Lcom/bytedance/crash/anr/k$2;->a:Ljava/io/File;

    invoke-direct {p0, p1, p2}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .locals 3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_1

    const-string p1, "anr_info_"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object p1

    new-instance v0, Lcom/bytedance/crash/anr/k$2$1;

    invoke-direct {v0, p0, p2}, Lcom/bytedance/crash/anr/k$2$1;-><init>(Lcom/bytedance/crash/anr/k$2;Ljava/lang/String;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
