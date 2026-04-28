.class Lcom/moba/unityplugin/ShareQiniu$1$3;
.super Ljava/lang/Object;
.source "ShareQiniu.java"

# interfaces
.implements Lcom/qiniu/android/storage/UpCancellationSignal;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareQiniu$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/ShareQiniu$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareQiniu$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareQiniu$1$3;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isCancelled()Z
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ShareQiniu$1$3;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    iget-object v0, v0, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$fgetisCancelled(Lcom/moba/unityplugin/ShareQiniu;)Z

    move-result v0

    return v0
.end method
