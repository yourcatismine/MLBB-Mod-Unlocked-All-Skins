.class Lcom/moba/unityplugin/PushNotifacationAlarmService$1;
.super Ljava/lang/Object;
.source "PushNotifacationAlarmService.java"

# interfaces
.implements Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PushNotifacationAlarmService;->onHandleIntent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/PushNotifacationAlarmService;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$notificationManager:Landroid/app/NotificationManager;

.field final synthetic val$notificationName:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/PushNotifacationAlarmService;Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->this$0:Lcom/moba/unityplugin/PushNotifacationAlarmService;

    iput-object p2, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$notificationManager:Landroid/app/NotificationManager;

    iput-object p4, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$notificationName:Ljava/lang/String;

    iput-object p5, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$title:Ljava/lang/String;

    iput-object p6, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnImageResult(Landroid/graphics/Bitmap;)V
    .locals 13

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->this$0:Lcom/moba/unityplugin/PushNotifacationAlarmService;

    iget-object v1, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$notificationManager:Landroid/app/NotificationManager;

    iget-object v3, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$notificationName:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$title:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$body:Ljava/lang/String;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/moba/unityplugin/PushNotifacationAlarmService;->-$$Nest$mDoSendNotification(Lcom/moba/unityplugin/PushNotifacationAlarmService;Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    iget-object v6, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->this$0:Lcom/moba/unityplugin/PushNotifacationAlarmService;

    iget-object v7, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$context:Landroid/content/Context;

    iget-object v8, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$notificationManager:Landroid/app/NotificationManager;

    iget-object v9, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$notificationName:Ljava/lang/String;

    iget-object v10, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$title:Ljava/lang/String;

    iget-object v11, p0, Lcom/moba/unityplugin/PushNotifacationAlarmService$1;->val$body:Ljava/lang/String;

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lcom/moba/unityplugin/PushNotifacationAlarmService;->-$$Nest$mDoSendNotification(Lcom/moba/unityplugin/PushNotifacationAlarmService;Landroid/content/Context;Landroid/app/NotificationManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method
