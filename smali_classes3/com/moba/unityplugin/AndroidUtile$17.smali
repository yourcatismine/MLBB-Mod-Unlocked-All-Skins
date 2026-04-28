.class Lcom/moba/unityplugin/AndroidUtile$17;
.super Ljava/lang/Object;
.source "AndroidUtile.java"

# interfaces
.implements Lcom/moba/unityplugin/MyAppSetIdInterface$TaskListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AndroidUtile;->GetAppSetID(Landroid/app/Activity;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$17;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/moba/unityplugin/AndroidUtile$17;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GetAppSetID, onFail: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MobaGame-AndroidUtile"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$17;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/moba/unityplugin/AndroidUtile;->-$$Nest$sfputappSetID(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$17;->val$activity:Landroid/app/Activity;

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->-$$Nest$sfgetappSetID()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "muf_appsetid"

    invoke-static {p1, v2, v0, v1}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const-string p1, "MobaGame-AndroidUtile"

    const-string v0, "GetAppSetID, onSuccess, id is null or empty"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iget-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$17;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
