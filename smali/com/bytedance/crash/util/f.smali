.class public Lcom/bytedance/crash/util/f;
.super Ljava/lang/Object;
.source "DebugMemInfoCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/util/f$b;,
        Lcom/bytedance/crash/util/f$a;
    }
.end annotation


# static fields
.field private static final a:Lcom/bytedance/crash/util/f$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/crash/util/f$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/crash/util/f$b;-><init>(Lcom/bytedance/crash/util/f$1;)V

    sput-object v0, Lcom/bytedance/crash/util/f;->a:Lcom/bytedance/crash/util/f$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTotalPrivateClean(Landroid/os/Debug$MemoryInfo;)I
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/f;->a:Lcom/bytedance/crash/util/f$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/f$a;->getTotalPrivateClean(Landroid/os/Debug$MemoryInfo;)I

    move-result p0

    return p0
.end method

.method public static getTotalSharedClean(Landroid/os/Debug$MemoryInfo;)I
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/f;->a:Lcom/bytedance/crash/util/f$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/f$a;->getTotalSharedClean(Landroid/os/Debug$MemoryInfo;)I

    move-result p0

    return p0
.end method

.method public static getTotalSwappablePss(Landroid/os/Debug$MemoryInfo;)I
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/f;->a:Lcom/bytedance/crash/util/f$a;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/f$a;->getTotalSwappablePss(Landroid/os/Debug$MemoryInfo;)I

    move-result p0

    return p0
.end method
