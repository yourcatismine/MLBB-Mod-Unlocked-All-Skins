.class public Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;
.super Landroid/telephony/PhoneStateListener;
.source "MyPhoneStateListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener$MyPhoneStateListenerListener;
    }
.end annotation


# static fields
.field private static mGameObjectName:Ljava/lang/String; = null

.field private static mStateCallbackName:Ljava/lang/String; = null

.field public static sPosition:I = 0x0

.field private static final tag:Ljava/lang/String; = "MyPhoneStateListener"


# instance fields
.field signal:I

.field private telephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 16

    move-object/from16 v1, p0

    const-string/jumbo v0, "|"

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/telephony/SignalStrength;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x9

    aget-object v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I

    move-result v5

    mul-int/lit8 v6, v5, 0x2

    add-int/lit8 v6, v6, -0x71

    iget-object v7, v1, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v8, 0xd

    const/16 v9, 0x63

    const-string v11, "======Detail:"

    const-string v13, "NetWorkUtil"

    const/4 v14, 0x5

    const/16 v15, 0x8

    const/4 v10, 0x3

    const/4 v12, 0x2

    if-ne v7, v8, :cond_5

    if-le v5, v12, :cond_4

    if-ne v5, v9, :cond_0

    goto :goto_0

    :cond_0
    const/16 v4, 0xc

    if-lt v5, v4, :cond_1

    const/4 v10, 0x4

    goto :goto_1

    :cond_1
    if-lt v5, v15, :cond_2

    goto :goto_1

    :cond_2
    if-lt v5, v14, :cond_3

    const/4 v10, 0x2

    goto :goto_1

    :cond_3
    const/4 v10, 0x1

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v10, 0x0

    :goto_1
    :try_start_1
    sput v10, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_12

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "iconLevel:"

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ":asu:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "==lte:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_5
    iget-object v7, v1, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v8, "dbm:"

    if-eq v7, v15, :cond_d

    :try_start_2
    iget-object v7, v1, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v7

    const/16 v12, 0xa

    if-eq v7, v12, :cond_d

    iget-object v7, v1, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v7

    if-eq v7, v4, :cond_d

    iget-object v4, v1, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v4

    if-ne v4, v10, :cond_6

    goto :goto_4

    :cond_6
    if-ltz v5, :cond_c

    if-lt v5, v9, :cond_7

    goto :goto_2

    :cond_7
    const/16 v4, 0x10

    if-lt v5, v4, :cond_8

    sput v14, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_3

    :cond_8
    if-lt v5, v15, :cond_9

    const/4 v4, 0x4

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_3

    :cond_9
    const/4 v4, 0x4

    if-lt v5, v4, :cond_a

    sput v10, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_3

    :cond_a
    const/4 v4, 0x2

    if-lt v5, v4, :cond_b

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_3

    :cond_b
    const/4 v4, 0x1

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_3

    :cond_c
    :goto_2
    const/4 v4, 0x0

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    :goto_3
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_12

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "========sPosition"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_d
    :goto_4
    const/16 v4, -0x4b

    if-le v6, v4, :cond_e

    sput v14, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_5

    :cond_e
    const/16 v4, -0x55

    if-le v6, v4, :cond_f

    const/4 v4, 0x4

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_5

    :cond_f
    const/16 v4, -0x5f

    if-le v6, v4, :cond_10

    sput v10, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_5

    :cond_10
    const/16 v4, -0x64

    if-le v6, v4, :cond_11

    const/4 v4, 0x2

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    goto :goto_5

    :cond_11
    const/4 v4, 0x1

    sput v4, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    :goto_5
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_12

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "========sPosition:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    sget v5, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->sPosition:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->mGameObjectName:Ljava/lang/String;

    sget-object v3, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->mStateCallbackName:Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-super/range {p0 .. p1}, Landroid/telephony/PhoneStateListener;->onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_13

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSignalStrengthsChanged:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MyPhoneStateListener"

    invoke-static {v2, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    :goto_7
    return-void
.end method

.method public setUnityObject(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->telephonyManager:Landroid/telephony/TelephonyManager;

    sput-object p2, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->mGameObjectName:Ljava/lang/String;

    sput-object p3, Lcom/moba/unityplugin/wifidetective/MyPhoneStateListener;->mStateCallbackName:Ljava/lang/String;

    return-void
.end method
