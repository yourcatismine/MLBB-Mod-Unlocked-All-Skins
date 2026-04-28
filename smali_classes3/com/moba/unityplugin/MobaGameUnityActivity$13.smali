.class Lcom/moba/unityplugin/MobaGameUnityActivity$13;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->preSetup(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$from:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput-object p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->val$from:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->val$from:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mcheckExtract(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mshowSplashLogo(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "__SDKOverrideExec__"

    const/4 v2, 0x1

    const-string v3, ""

    invoke-static {v0, v1, v3, v2}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "__SDKOverrideZoneId__"

    invoke-static {v0, v1, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "__SDKOverrideAccountId__"

    invoke-static {v0, v1, v3}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/moba/unityplugin/SDKReportManager;->getInstance()Lcom/moba/unityplugin/SDKReportManager;

    move-result-object v4

    iget-object v5, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v6, "SDKOverride"

    const-string v9, ""

    const-string v10, "preSetup"

    invoke-virtual/range {v4 .. v10}, Lcom/moba/unityplugin/SDKReportManager;->reportColdStartApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$13;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mdoPreSetup(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    return-void
.end method
