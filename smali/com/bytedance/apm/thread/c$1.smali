.class Lcom/bytedance/apm/thread/c$1;
.super Ljava/lang/Object;
.source "LogBypassStoreEventManager.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/thread/c;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/thread/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/thread/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/thread/c$1;->a:Lcom/bytedance/apm/thread/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    const-string v1, "Apm_Log_Bypass_Store"

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method
