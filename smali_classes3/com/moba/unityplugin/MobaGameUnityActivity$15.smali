.class Lcom/moba/unityplugin/MobaGameUnityActivity$15;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->checkNativeLoginRequestIfCClass()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$15;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "MobaGameUnityActivity"

    const-string v1, "checkNativeLoginRequestIfCClass, timeout1000"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$15;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v1, -0x1

    const-string v2, "0"

    const-string v3, "Timeout"

    const-string v4, ""

    invoke-static {v0, v3, v4, v1, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$monNativeLoginIfCClassServerReturn(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
