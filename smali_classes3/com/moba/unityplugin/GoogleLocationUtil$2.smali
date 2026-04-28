.class Lcom/moba/unityplugin/GoogleLocationUtil$2;
.super Ljava/lang/Object;
.source "GoogleLocationUtil.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/GoogleLocationUtil;->createLocationRequest(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/GoogleLocationUtil;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/GoogleLocationUtil;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/GoogleLocationUtil$2;->this$0:Lcom/moba/unityplugin/GoogleLocationUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "OnFailureListener"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->-$$Nest$sfgetUnityGameObjectName()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->-$$Nest$sfgetUnityFunctionName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NoProvider"

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
