.class final Lcom/bytedance/crash/anr/k$6;
.super Ljava/lang/Object;
.source "AnrManagerNew.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/k;->doSignalDumpTrace()V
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
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->getResendSigquit()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/anr/k;->j()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_0
    return-void
.end method
