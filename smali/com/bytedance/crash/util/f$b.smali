.class Lcom/bytedance/crash/util/f$b;
.super Lcom/bytedance/crash/util/f$a;
.source "DebugMemInfoCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/util/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/crash/util/f$a;-><init>(Lcom/bytedance/crash/util/f$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/crash/util/f$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/util/f$b;-><init>()V

    return-void
.end method


# virtual methods
.method public getTotalPrivateClean(Landroid/os/Debug$MemoryInfo;)I
    .locals 0

    invoke-virtual {p1}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateClean()I

    move-result p1

    return p1
.end method

.method public getTotalSharedClean(Landroid/os/Debug$MemoryInfo;)I
    .locals 0

    invoke-virtual {p1}, Landroid/os/Debug$MemoryInfo;->getTotalSharedClean()I

    move-result p1

    return p1
.end method

.method public getTotalSwappablePss(Landroid/os/Debug$MemoryInfo;)I
    .locals 0

    invoke-virtual {p1}, Landroid/os/Debug$MemoryInfo;->getTotalSwappablePss()I

    move-result p1

    return p1
.end method
