.class Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;
.super Ljava/lang/Object;
.source "NetworkUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/wifidetective/NetworkUtil;->registerPhoneStateListener(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$gameObjectName:Ljava/lang/String;

.field private final synthetic val$stateCallBackName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$gameObjectName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$stateCallBackName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    new-instance v0, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;

    invoke-direct {v0}, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;-><init>()V

    invoke-static {v0}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->access$0(Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;)V

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->access$1()Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$stateCallBackName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->setUnityObject(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/NetworkUtil$1;->val$context:Landroid/content/Context;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->access$1()Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;

    move-result-object v1

    const/16 v2, 0x100

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    return-void
.end method
