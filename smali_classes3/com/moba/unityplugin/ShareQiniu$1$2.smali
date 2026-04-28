.class Lcom/moba/unityplugin/ShareQiniu$1$2;
.super Ljava/lang/Object;
.source "ShareQiniu.java"

# interfaces
.implements Lcom/qiniu/android/storage/UpProgressHandler;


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

    iput-object p1, p0, Lcom/moba/unityplugin/ShareQiniu$1$2;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public progress(Ljava/lang/String;D)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "upload, key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", percent: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShareQiniu"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/ShareQiniu$1$2;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    iget-object p1, p1, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    const-string v0, "progress"

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$mSendMessage(Lcom/moba/unityplugin/ShareQiniu;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
