.class Lcom/moba/unityplugin/CleanMaster$1;
.super Ljava/lang/Object;
.source "CleanMaster.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/CleanMaster;->connectService(Ljava/lang/String;Lcom/moba/unityplugin/CleanMaster$IConnectListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/CleanMaster;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/CleanMaster;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    const-string p1, "CleanMaster"

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {p2}, Lcom/cleanmaster/api/IBoostApi$Stub;->asInterface(Landroid/os/IBinder;)Lcom/cleanmaster/api/IBoostApi;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/moba/unityplugin/CleanMaster;->access$0(Lcom/moba/unityplugin/CleanMaster;Lcom/cleanmaster/api/IBoostApi;)V

    iget-object p2, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v0, 0x2

    invoke-static {p2, v0}, Lcom/moba/unityplugin/CleanMaster;->access$1(Lcom/moba/unityplugin/CleanMaster;I)V

    invoke-static {}, Lcom/moba/unityplugin/CleanMaster;->access$2()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "connectService, onServiceConnected"

    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    invoke-static {}, Lcom/moba/unityplugin/CleanMaster;->access$2()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connectService, onServiceConnected, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 p2, -0x1

    invoke-static {p1, p2}, Lcom/moba/unityplugin/CleanMaster;->access$1(Lcom/moba/unityplugin/CleanMaster;I)V

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {p1}, Lcom/moba/unityplugin/CleanMaster;->access$3(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {p1}, Lcom/moba/unityplugin/CleanMaster;->access$3(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {p2}, Lcom/moba/unityplugin/CleanMaster;->access$4(Lcom/moba/unityplugin/CleanMaster;)I

    move-result v0

    invoke-interface {p1, p2, v0}, Lcom/moba/unityplugin/CleanMaster$IConnectListener;->onConnected(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/moba/unityplugin/CleanMaster;->access$5(Lcom/moba/unityplugin/CleanMaster;Lcom/moba/unityplugin/CleanMaster$IConnectListener;)V

    :cond_2
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/CleanMaster;->access$2()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "CleanMaster"

    const-string v0, "connectService, onServiceDisconnected"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/moba/unityplugin/CleanMaster;->access$1(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {p1}, Lcom/moba/unityplugin/CleanMaster;->access$3(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {p1}, Lcom/moba/unityplugin/CleanMaster;->access$3(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    move-result-object p1

    iget-object v0, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    invoke-static {v0}, Lcom/moba/unityplugin/CleanMaster;->access$4(Lcom/moba/unityplugin/CleanMaster;)I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/moba/unityplugin/CleanMaster$IConnectListener;->onConnected(Lcom/moba/unityplugin/CleanMaster;I)V

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster$1;->this$0:Lcom/moba/unityplugin/CleanMaster;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/CleanMaster;->access$5(Lcom/moba/unityplugin/CleanMaster;Lcom/moba/unityplugin/CleanMaster$IConnectListener;)V

    :cond_1
    return-void
.end method
