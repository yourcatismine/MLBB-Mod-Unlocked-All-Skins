.class Lcom/muf/sdk/qiniushortvideo/RecordScreenService$1;
.super Ljava/lang/Object;
.source "RecordScreenService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/qiniushortvideo/RecordScreenService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/qiniushortvideo/RecordScreenService;


# direct methods
.method constructor <init>(Lcom/muf/sdk/qiniushortvideo/RecordScreenService;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/qiniushortvideo/RecordScreenService$1;->this$0:Lcom/muf/sdk/qiniushortvideo/RecordScreenService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/qiniushortvideo/RecordScreenService$1;->this$0:Lcom/muf/sdk/qiniushortvideo/RecordScreenService;

    invoke-virtual {v0}, Lcom/muf/sdk/qiniushortvideo/RecordScreenService;->stopSelf()V

    return-void
.end method
