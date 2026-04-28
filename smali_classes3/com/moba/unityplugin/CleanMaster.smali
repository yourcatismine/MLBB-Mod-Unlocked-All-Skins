.class public Lcom/moba/unityplugin/CleanMaster;
.super Ljava/lang/Object;
.source "CleanMaster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/CleanMaster$ICleanListener;,
        Lcom/moba/unityplugin/CleanMaster$IConnectListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CleanMaster"

.field public static final kCleanFinished_Code_Frequently:I = 0x2

.field public static final kCleanFinished_Code_Succeeded:I = 0x0

.field public static final kCleanStatus_Error:I = -0x1

.field public static final kCleanStatus_Finished:I = 0x4

.field public static final kCleanStatus_InProgress:I = 0x3

.field public static final kCleanStatus_Invalid:I = 0x0

.field public static final kCleanStatus_Started:I = 0x2

.field public static final kCleanStatus_Starting:I = 0x1

.field public static final kConnectServiceStatus_Error:I = -0x1

.field public static final kConnectServiceStatus_Failed:I = 0x3

.field public static final kConnectServiceStatus_Invalid:I = 0x0

.field public static final kConnectServiceStatus_Starting:I = 0x1

.field public static final kConnectServiceStatus_Succeeded:I = 0x2

.field private static mActivity:Landroid/app/Activity;

.field private static mDebug:Z

.field private static mInstance:Lcom/moba/unityplugin/CleanMaster;


# instance fields
.field private mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

.field private mCleanStatus:I

.field private mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

.field private mIBoostApi:Lcom/cleanmaster/api/IBoostApi;

.field private mServiceConnectStatus:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/CleanMaster;->mIBoostApi:Lcom/cleanmaster/api/IBoostApi;

    const/4 v1, 0x0

    iput v1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    iput-object v0, p0, Lcom/moba/unityplugin/CleanMaster;->mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    iput v1, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanStatus:I

    iput-object v0, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    sput-object p1, Lcom/moba/unityplugin/CleanMaster;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/CleanMaster;Lcom/cleanmaster/api/IBoostApi;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mIBoostApi:Lcom/cleanmaster/api/IBoostApi;

    return-void
.end method

.method static synthetic access$1(Lcom/moba/unityplugin/CleanMaster;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    return-void
.end method

.method static synthetic access$2()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    return v0
.end method

.method static synthetic access$3(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$IConnectListener;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/CleanMaster;->mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    return-object p0
.end method

.method static synthetic access$4(Lcom/moba/unityplugin/CleanMaster;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    return p0
.end method

.method static synthetic access$5(Lcom/moba/unityplugin/CleanMaster;Lcom/moba/unityplugin/CleanMaster$IConnectListener;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    return-void
.end method

.method static synthetic access$6(Lcom/moba/unityplugin/CleanMaster;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanStatus:I

    return-void
.end method

.method static synthetic access$7(Lcom/moba/unityplugin/CleanMaster;)Lcom/moba/unityplugin/CleanMaster$ICleanListener;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    return-object p0
.end method

.method static synthetic access$8(Lcom/moba/unityplugin/CleanMaster;Lcom/moba/unityplugin/CleanMaster$ICleanListener;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    return-void
.end method

.method public static getInstance(Landroid/app/Activity;)Lcom/moba/unityplugin/CleanMaster;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/CleanMaster;->mInstance:Lcom/moba/unityplugin/CleanMaster;

    if-nez v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/CleanMaster;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/CleanMaster;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/moba/unityplugin/CleanMaster;->mInstance:Lcom/moba/unityplugin/CleanMaster;

    :cond_0
    sget-object p0, Lcom/moba/unityplugin/CleanMaster;->mInstance:Lcom/moba/unityplugin/CleanMaster;

    return-object p0
.end method


# virtual methods
.method public clean(Ljava/lang/String;Lcom/moba/unityplugin/CleanMaster$ICleanListener;)V
    .locals 7

    const-string v0, "clean, Throwable: "

    iget v1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    const/4 v2, -0x1

    const-string v3, "CleanMaster"

    const/4 v4, 0x2

    if-eq v1, v4, :cond_2

    sget-boolean p1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p1, :cond_0

    const-string p1, "clean, service is not connected"

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_1

    invoke-interface {p2, p0, v2}, Lcom/moba/unityplugin/CleanMaster$ICleanListener;->onCleanFinished(Lcom/moba/unityplugin/CleanMaster;I)V

    :cond_1
    return-void

    :cond_2
    iget v1, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanStatus:I

    const/4 v5, 0x3

    if-ne v1, v5, :cond_4

    sget-boolean p1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p1, :cond_3

    const-string p1, "clean, is in progress"

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    if-ne v1, v4, :cond_6

    sget-boolean p1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p1, :cond_5

    const-string p1, "clean, is started"

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void

    :cond_6
    const/4 v4, 0x1

    if-ne v1, v4, :cond_8

    sget-boolean p1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p1, :cond_7

    const-string p1, "clean, is starting..."

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void

    :cond_8
    iput v4, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanStatus:I

    iput-object p2, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    :try_start_0
    iget-object p2, p0, Lcom/moba/unityplugin/CleanMaster;->mIBoostApi:Lcom/cleanmaster/api/IBoostApi;

    new-instance v1, Lcom/moba/unityplugin/CleanMaster$2;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/CleanMaster$2;-><init>(Lcom/moba/unityplugin/CleanMaster;)V

    invoke-interface {p2, v1}, Lcom/cleanmaster/api/IBoostApi;->setBoostListener(Lcom/cleanmaster/api/IBoostListener;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    sget-object v1, Lcom/moba/unityplugin/CleanMaster;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    sget-boolean v4, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz v4, :cond_9

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_0
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez v1, :cond_d

    :try_start_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    const-string/jumbo p1, "whiteList"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d

    const/4 v1, 0x0

    :goto_1
    array-length v4, p1

    if-lt v1, v4, :cond_a

    goto/16 :goto_3

    :cond_a
    aget-object v4, p1, v1

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c

    invoke-interface {p2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-boolean v5, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz v5, :cond_c

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "clean, add white pkg: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_b
    sget-boolean v5, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz v5, :cond_c

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "clean, exist white pkg: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_c
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    sget-boolean v1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "clean, whiteList Throwable: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    :try_start_6
    sget-boolean v1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "clean, parameters Throwable: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    :goto_3
    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mIBoostApi:Lcom/cleanmaster/api/IBoostApi;

    invoke-interface {p1, p2}, Lcom/cleanmaster/api/IBoostApi;->startBoost(Ljava/util/List;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    sget-boolean p2, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p2, :cond_e

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    iput v2, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanStatus:I

    iget-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    if-eqz p1, :cond_f

    invoke-interface {p1, p0, v2}, Lcom/moba/unityplugin/CleanMaster$ICleanListener;->onCleanFinished(Lcom/moba/unityplugin/CleanMaster;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mCleanListener:Lcom/moba/unityplugin/CleanMaster$ICleanListener;

    :cond_f
    :goto_4
    return-void
.end method

.method public connectService(Ljava/lang/String;Lcom/moba/unityplugin/CleanMaster$IConnectListener;)V
    .locals 4

    iget p1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    const-string v0, "CleanMaster"

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    sget-boolean p1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p1, :cond_0

    const-string p1, "connectService, is connecting..."

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const/4 v2, 0x2

    if-ne p1, v2, :cond_4

    sget-boolean p1, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p1, :cond_2

    const-string p1, "connectService, is connected"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-eqz p2, :cond_3

    iget p1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    invoke-interface {p2, p0, p1}, Lcom/moba/unityplugin/CleanMaster$IConnectListener;->onConnected(Lcom/moba/unityplugin/CleanMaster;I)V

    :cond_3
    return-void

    :cond_4
    iput v1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    iput-object p2, p0, Lcom/moba/unityplugin/CleanMaster;->mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    new-instance p2, Landroid/content/ComponentName;

    const-string v2, "com.cleanmaster.mguard"

    const-string v3, "com.cleanmaster.api.a"

    invoke-direct {p2, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string p2, "com.cleanmaster.mguard.api.mt.message"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    sget-object p2, Lcom/moba/unityplugin/CleanMaster;->mActivity:Landroid/app/Activity;

    new-instance v2, Lcom/moba/unityplugin/CleanMaster$1;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/CleanMaster$1;-><init>(Lcom/moba/unityplugin/CleanMaster;)V

    invoke-virtual {p2, p1, v2, v1}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/moba/unityplugin/CleanMaster;->mDebug:Z

    if-eqz p2, :cond_5

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "connectService, Throwable: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 p1, -0x1

    iput p1, p0, Lcom/moba/unityplugin/CleanMaster;->mServiceConnectStatus:I

    iget-object p2, p0, Lcom/moba/unityplugin/CleanMaster;->mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    if-eqz p2, :cond_6

    invoke-interface {p2, p0, p1}, Lcom/moba/unityplugin/CleanMaster$IConnectListener;->onConnected(Lcom/moba/unityplugin/CleanMaster;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/CleanMaster;->mConnectListener:Lcom/moba/unityplugin/CleanMaster$IConnectListener;

    :cond_6
    :goto_0
    return-void
.end method
