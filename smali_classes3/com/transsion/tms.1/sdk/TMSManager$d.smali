.class public Lcom/transsion/tms/sdk/TMSManager$d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/transsion/tms/sdk/TMSManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Lcom/transsion/tms/sdk/TMSManager;


# direct methods
.method public constructor <init>(Lcom/transsion/tms/sdk/TMSManager;)V
    .locals 0

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/TMSManager$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/tms/sdk/TMSManager$d;-><init>(Lcom/transsion/tms/sdk/TMSManager;)V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p2}, Lcom/transsion/tms/sdk/aidl/ITMSServer$Stub;->asInterface(Landroid/os/IBinder;)Lcom/transsion/tms/sdk/aidl/ITMSServer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/transsion/tms/sdk/TMSManager;->access$502(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/aidl/ITMSServer;)Lcom/transsion/tms/sdk/aidl/ITMSServer;

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$500(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/aidl/ITMSServer;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string/jumbo p1, "service connect success !!"

    const-string p2, "Tran_TMSManager"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$600(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/aidl/ITMSCallback;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/transsion/tms/sdk/TMSManager;->access$700(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "registerCallBack:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {v0}, Lcom/transsion/tms/sdk/TMSManager;->access$800(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSConnectionListener;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$800(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSConnectionListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/transsion/tms/sdk/TMSConnectionListener;->onConnected()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$800(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSConnectionListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/transsion/tms/sdk/TMSConnectionListener;->onServerBindFail()V

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$1000(Lcom/transsion/tms/sdk/TMSManager;)Landroid/app/Application;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {v0}, Lcom/transsion/tms/sdk/TMSManager;->access$900(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSManager$c;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$1100(Lcom/transsion/tms/sdk/TMSManager;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "app start completed notified before service connected."

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/transsion/tms/sdk/TMSManager;->access$1102(Lcom/transsion/tms/sdk/TMSManager;Z)Z

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$500(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/aidl/ITMSServer;

    move-result-object p1

    invoke-interface {p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->appStartCompleted()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "Tran_TMSManager"

    const-string v0, "onServiceDisconnected"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/transsion/tms/sdk/TMSManager;->access$502(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/aidl/ITMSServer;)Lcom/transsion/tms/sdk/aidl/ITMSServer;

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/transsion/tms/sdk/TMSManager;->access$1202(Lcom/transsion/tms/sdk/TMSManager;I)I

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$800(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSConnectionListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$800(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSConnectionListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/transsion/tms/sdk/TMSConnectionListener;->onDisconnected()V

    :cond_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->access$1000(Lcom/transsion/tms/sdk/TMSManager;)Landroid/app/Application;

    move-result-object p1

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager$d;->a:Lcom/transsion/tms/sdk/TMSManager;

    invoke-static {v0}, Lcom/transsion/tms/sdk/TMSManager;->access$900(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSManager$c;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method
