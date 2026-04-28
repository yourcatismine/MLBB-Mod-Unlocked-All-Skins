.class Lcom/moba/unityplugin/LBSManager$1$1;
.super Ljava/lang/Object;
.source "LBSManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/LBSManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/LBSManager$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/LBSManager$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/LBSManager$1$1;->this$0:Lcom/moba/unityplugin/LBSManager$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/LBSManager$1$1$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/LBSManager$1$1$1;-><init>(Lcom/moba/unityplugin/LBSManager$1$1;)V

    invoke-static {v0}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfputm_LocationListener(Landroid/location/LocationListener;)V

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetm_LocationManager()Landroid/location/LocationManager;

    move-result-object v1

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetprovider()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x7d0

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetm_LocationListener()Landroid/location/LocationListener;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RegiestLocationListenner,requestLocationUpdates, Exception :  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
