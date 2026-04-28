.class final Lcom/bytedance/crash/upload/CrashUploadHandler$1;
.super Ljava/lang/Object;
.source "CrashUploadHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/CrashUploadHandler;->set(Lcom/bytedance/crash/upload/CrashUploadHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$handler:Lcom/bytedance/crash/upload/CrashUploadHandler;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/upload/CrashUploadHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/CrashUploadHandler$1;->val$handler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/upload/CrashUploadHandler;->access$000()Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;

    iget-object v2, p0, Lcom/bytedance/crash/upload/CrashUploadHandler$1;->val$handler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    invoke-static {v1}, Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;->access$100(Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;)Lcom/bytedance/crash/CrashType;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadOne(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/upload/CrashUploadHandler$CrashInfo;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/CrashUploadHandler$1;->val$handler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/CrashUploadHandler;->uploadEnd()V

    return-void
.end method
