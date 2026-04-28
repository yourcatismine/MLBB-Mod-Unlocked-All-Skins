.class public Lcom/moonton/Accountkit/EntryPoint;
.super Ljava/lang/Object;
.source "EntryPoint.java"


# static fields
.field private static INTERNET_PERMISSION:Ljava/lang/String; = "android.permission.INTERNET"

.field public static TAG:Ljava/lang/String; = "MoontonKit"

.field private static tmpDialog:Lcom/moonton/Accountkit/KitWebDialog;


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

.method private static CheckPrerequest()Z
    .locals 4

    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    const-string v2, "need call InitAccountKit first"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget-object v2, Lcom/moonton/Accountkit/EntryPoint;->INTERNET_PERMISSION:Ljava/lang/String;

    sget-object v3, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    sget-object v0, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    const-string v2, "need add android.permission.INTERNET to manifest.xml"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    return v2
.end method

.method public static CloseAccountKit()V
    .locals 2

    invoke-static {}, Lcom/moonton/Accountkit/EntryPoint;->CheckPrerequest()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    new-instance v1, Lcom/moonton/Accountkit/EntryPoint$2;

    invoke-direct {v1}, Lcom/moonton/Accountkit/EntryPoint$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static ShowAccountKit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    invoke-static {}, Lcom/moonton/Accountkit/EntryPoint;->CheckPrerequest()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    new-instance v8, Lcom/moonton/Accountkit/EntryPoint$1;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/moonton/Accountkit/EntryPoint$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$0(Lcom/moonton/Accountkit/KitWebDialog;)V
    .locals 0

    sput-object p0, Lcom/moonton/Accountkit/EntryPoint;->tmpDialog:Lcom/moonton/Accountkit/KitWebDialog;

    return-void
.end method

.method static synthetic access$1()Lcom/moonton/Accountkit/KitWebDialog;
    .locals 1

    sget-object v0, Lcom/moonton/Accountkit/EntryPoint;->tmpDialog:Lcom/moonton/Accountkit/KitWebDialog;

    return-object v0
.end method
