.class Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;
.super Landroid/os/Handler;
.source "MobaGameUnityActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LogicCopyHandler"
.end annotation


# static fields
.field private static final MSG_SETUP:I = 0x0

.field private static final MSG_UPDATE:I = 0x1


# instance fields
.field private mTarget:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/moba/unityplugin/MobaGameUnityActivity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;


# direct methods
.method public constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->mTarget:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "MobaGameUnityActivity"

    if-eqz v0, :cond_1

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "LogicCopyHandler, msg.what: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " != (MSG_SETUP || MSG_UPDATE)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->mTarget:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-nez v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$sfgetmStaticActivity()Lcom/moba/unityplugin/MobaGameUnityActivity;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    :try_start_0
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/moba/unityplugin/CopySOResult;

    invoke-static {v0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputcpSo2AppLib(Lcom/moba/unityplugin/MobaGameUnityActivity;Lcom/moba/unityplugin/CopySOResult;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LogicCopyHandler, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    iget p1, p1, Landroid/os/Message;->what:I

    invoke-static {v0, p1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$monLogicCopyFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    goto :goto_2

    :cond_3
    const-string p1, "LogicCopyHandler, activity is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method
