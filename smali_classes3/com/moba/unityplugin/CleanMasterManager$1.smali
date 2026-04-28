.class Lcom/moba/unityplugin/CleanMasterManager$1;
.super Ljava/lang/Object;
.source "CleanMasterManager.java"

# interfaces
.implements Lcom/moba/unityplugin/CleanMaster$IConnectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/CleanMasterManager;->ConnectService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$gameObjectName:Ljava/lang/String;

.field private final synthetic val$methodName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMasterManager$1;->val$gameObjectName:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/CleanMasterManager$1;->val$methodName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected(Lcom/moba/unityplugin/CleanMaster;I)V
    .locals 2

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMasterManager$1;->val$gameObjectName:Ljava/lang/String;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMasterManager$1;->val$methodName:Ljava/lang/String;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMasterManager$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMasterManager$1;->val$methodName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
