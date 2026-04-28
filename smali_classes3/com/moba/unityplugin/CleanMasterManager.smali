.class public Lcom/moba/unityplugin/CleanMasterManager;
.super Ljava/lang/Object;
.source "CleanMasterManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CleanMasterManager"

.field private static mDebug:Z

.field private static mInstance:Lcom/moba/unityplugin/CleanMaster;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Clean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "CleanMasterManager"

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    sget-boolean v1, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Clean, gameObjectName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", methodName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", jsonParameters: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/moba/unityplugin/CleanMasterManager;->mInstance:Lcom/moba/unityplugin/CleanMaster;

    if-nez v1, :cond_4

    sget-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz p0, :cond_3

    const-string p0, "Clean, mInstance is null"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    new-instance v0, Lcom/moba/unityplugin/CleanMasterManager$2;

    invoke-direct {v0, p0, p1}, Lcom/moba/unityplugin/CleanMasterManager$2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p2, v0}, Lcom/moba/unityplugin/CleanMaster;->clean(Ljava/lang/String;Lcom/moba/unityplugin/CleanMaster$ICleanListener;)V

    return-void

    :cond_5
    :goto_0
    sget-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz p0, :cond_6

    const-string p0, "Clean, methodName is null or empty"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void

    :cond_7
    :goto_1
    sget-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz p0, :cond_8

    const-string p0, "Clean, gameObjectName is null or empty"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method public static ConnectService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "CleanMasterManager"

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    sget-boolean v1, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ConnectService, gameObjectName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", methodName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", jsonParameters: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object v1, Lcom/moba/unityplugin/CleanMasterManager;->mInstance:Lcom/moba/unityplugin/CleanMaster;

    if-nez v1, :cond_4

    sget-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz p0, :cond_3

    const-string p0, "ConnectService, mInstance is null"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    new-instance v0, Lcom/moba/unityplugin/CleanMasterManager$1;

    invoke-direct {v0, p0, p1}, Lcom/moba/unityplugin/CleanMasterManager$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p2, v0}, Lcom/moba/unityplugin/CleanMaster;->connectService(Ljava/lang/String;Lcom/moba/unityplugin/CleanMaster$IConnectListener;)V

    return-void

    :cond_5
    :goto_0
    sget-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz p0, :cond_6

    const-string p0, "ConnectService, methodName is null or empty"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void

    :cond_7
    :goto_1
    sget-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    if-eqz p0, :cond_8

    const-string p0, "ConnectService, gameObjectName is null or empty"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method public static Init(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/CleanMaster;->getInstance(Landroid/app/Activity;)Lcom/moba/unityplugin/CleanMaster;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/CleanMasterManager;->mInstance:Lcom/moba/unityplugin/CleanMaster;

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/CleanMasterManager;->mDebug:Z

    invoke-static {p0}, Lcom/moba/unityplugin/CleanMaster;->SetDebug(Z)V

    return-void
.end method
