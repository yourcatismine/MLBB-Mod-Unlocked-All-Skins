.class Lcom/moba/unityplugin/GoogleLocationUtil$4;
.super Ljava/lang/Object;
.source "GoogleLocationUtil.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/GoogleLocationUtil;->startLocationUpdate(Landroid/app/Activity;)V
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

    iput-object p1, p0, Lcom/moba/unityplugin/GoogleLocationUtil$4;->this$0:Lcom/moba/unityplugin/GoogleLocationUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startLocationUpdate ,Get Last Google location Failed, e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->-$$Nest$sfgetUnityGameObjectName()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/GoogleLocationUtil;->-$$Nest$sfgetUnityFunctionName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NoProvider"

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
