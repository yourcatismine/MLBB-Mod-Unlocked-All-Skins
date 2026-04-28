.class Lcom/moba/unityplugin/SocialShare$3;
.super Ljava/lang/Object;
.source "SocialShare.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialShare;->shareMultipleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/SocialShare;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$intentF:Landroid/content/Intent;

.field final synthetic val$titleF:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SocialShare;Landroid/app/Activity;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/SocialShare$3;->this$0:Lcom/moba/unityplugin/SocialShare;

    iput-object p2, p0, Lcom/moba/unityplugin/SocialShare$3;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/moba/unityplugin/SocialShare$3;->val$intentF:Landroid/content/Intent;

    iput-object p4, p0, Lcom/moba/unityplugin/SocialShare$3;->val$titleF:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialShare$3;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/moba/unityplugin/SocialShare$3;->val$intentF:Landroid/content/Intent;

    iget-object v2, p0, Lcom/moba/unityplugin/SocialShare$3;->val$titleF:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x25

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/SocialShare;->-$$Nest$sfgetmDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "shareMultipleImage, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SocialShare"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method
