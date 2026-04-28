.class public Lcom/transsion/tms/sdk/TMSManager$a;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/transsion/tms/sdk/TMSManager;->initHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/transsion/tms/sdk/TMSManager;


# direct methods
.method public constructor <init>(Lcom/transsion/tms/sdk/TMSManager;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$a;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tran_TMSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p1, Landroid/os/Message;->what:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager$a;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {v0}, Lcom/transsion/tms/sdk/TMSManager;->access$300(Lcom/transsion/tms/sdk/TMSManager;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0, v1, p1}, Lcom/transsion/tms/sdk/TMSManager;->access$400(Lcom/transsion/tms/sdk/TMSManager;Ljava/lang/String;Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$a;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$200(Lcom/transsion/tms/sdk/TMSManager;)V

    :goto_0
    return-void
.end method
