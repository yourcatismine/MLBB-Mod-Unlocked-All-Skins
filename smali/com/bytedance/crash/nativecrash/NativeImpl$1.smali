.class final Lcom/bytedance/crash/nativecrash/NativeImpl$1;
.super Ljava/lang/Object;
.source "NativeImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/nativecrash/NativeImpl;->doStartReRegisterNative()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x3ff6666666666666L    # 1.4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-long v0, v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a(J)J

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->delayCheck()V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
