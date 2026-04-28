.class Lcom/moba/unityplugin/PushNotifacationJobService$1$1;
.super Ljava/lang/Object;
.source "PushNotifacationJobService.java"

# interfaces
.implements Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PushNotifacationJobService$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/PushNotifacationJobService$1;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$notificationManager:Landroid/app/NotificationManager;

.field final synthetic val$notificationName:Ljava/lang/String;

.field final synthetic val$packageName:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/PushNotifacationJobService$1;Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->this$1:Lcom/moba/unityplugin/PushNotifacationJobService$1;

    iput-object p2, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$notificationManager:Landroid/app/NotificationManager;

    iput-object p4, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$packageName:Ljava/lang/String;

    iput-object p5, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$notificationName:Ljava/lang/String;

    iput-object p6, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$title:Ljava/lang/String;

    iput-object p7, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnImageResult(Landroid/graphics/Bitmap;)V
    .locals 9

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->this$1:Lcom/moba/unityplugin/PushNotifacationJobService$1;

    iget-object v1, v0, Lcom/moba/unityplugin/PushNotifacationJobService$1;->this$0:Lcom/moba/unityplugin/PushNotifacationJobService;

    iget-object v2, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$notificationManager:Landroid/app/NotificationManager;

    iget-object v4, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$packageName:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$notificationName:Ljava/lang/String;

    iget-object v6, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$title:Ljava/lang/String;

    iget-object v7, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$body:Ljava/lang/String;

    move-object v8, p1

    invoke-static/range {v1 .. v8}, Lcom/moba/unityplugin/PushNotifacationJobService;->-$$Nest$mDoSendNotification(Lcom/moba/unityplugin/PushNotifacationJobService;Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->this$1:Lcom/moba/unityplugin/PushNotifacationJobService$1;

    iget-object v0, p1, Lcom/moba/unityplugin/PushNotifacationJobService$1;->this$0:Lcom/moba/unityplugin/PushNotifacationJobService;

    iget-object v1, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$notificationManager:Landroid/app/NotificationManager;

    iget-object v3, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$notificationName:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$title:Ljava/lang/String;

    iget-object v6, p0, Lcom/moba/unityplugin/PushNotifacationJobService$1$1;->val$body:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Lcom/moba/unityplugin/PushNotifacationJobService;->-$$Nest$mDoSendNotification(Lcom/moba/unityplugin/PushNotifacationJobService;Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method
