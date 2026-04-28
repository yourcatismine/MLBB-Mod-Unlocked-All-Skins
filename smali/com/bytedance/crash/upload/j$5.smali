.class final Lcom/bytedance/crash/upload/j$5;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/j;->d()V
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

    invoke-static {}, Lcom/bytedance/crash/upload/j;->getInstance()Lcom/bytedance/crash/upload/j;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/upload/j;->a(Lcom/bytedance/crash/upload/j;)V

    return-void
.end method
