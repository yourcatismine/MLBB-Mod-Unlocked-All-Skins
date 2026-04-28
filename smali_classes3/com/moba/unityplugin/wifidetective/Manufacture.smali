.class public Lcom/moba/unityplugin/wifidetective/Manufacture;
.super Ljava/lang/Object;
.source "Manufacture.java"


# static fields
.field private static mInstance:Lcom/moba/unityplugin/wifidetective/Manufacture;

.field private static mManufacture:Ljava/util/Properties;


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

.method public static getInstance()Lcom/moba/unityplugin/wifidetective/Manufacture;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/wifidetective/Manufacture;->mInstance:Lcom/moba/unityplugin/wifidetective/Manufacture;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/wifidetective/Manufacture;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/wifidetective/Manufacture;->mInstance:Lcom/moba/unityplugin/wifidetective/Manufacture;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/wifidetective/Manufacture;

    invoke-direct {v1}, Lcom/moba/unityplugin/wifidetective/Manufacture;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/wifidetective/Manufacture;->mInstance:Lcom/moba/unityplugin/wifidetective/Manufacture;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/wifidetective/Manufacture;->mInstance:Lcom/moba/unityplugin/wifidetective/Manufacture;

    return-object v0
.end method


# virtual methods
.method public final getManufacture(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0x8

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    monitor-enter p0

    :try_start_0
    sget-object p1, Lcom/moba/unityplugin/wifidetective/Manufacture;->mManufacture:Ljava/util/Properties;

    if-nez p1, :cond_1

    new-instance p1, Ljava/util/Properties;

    invoke-direct {p1}, Ljava/util/Properties;-><init>()V

    sput-object p1, Lcom/moba/unityplugin/wifidetective/Manufacture;->mManufacture:Ljava/util/Properties;

    :cond_1
    const-string p1, "Phone"

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
