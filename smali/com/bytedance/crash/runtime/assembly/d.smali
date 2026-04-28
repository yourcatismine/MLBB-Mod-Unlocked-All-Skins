.class public Lcom/bytedance/crash/runtime/assembly/d;
.super Ljava/lang/Object;
.source "CrashContextAssembly.java"


# static fields
.field private static volatile a:Lcom/bytedance/crash/runtime/assembly/d;


# instance fields
.field private final b:Landroid/content/Context;

.field private final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/bytedance/crash/CrashType;",
            "Lcom/bytedance/crash/runtime/assembly/b;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/bytedance/crash/runtime/assembly/a;

.field private e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/d;->c:Ljava/util/Map;

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    new-instance v0, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-direct {v0, p1}, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private a(Lcom/bytedance/crash/CrashType;)Lcom/bytedance/crash/runtime/assembly/b;
    .locals 8

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/d;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/runtime/assembly/b;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/bytedance/crash/runtime/assembly/d$2;->a:[I

    invoke-virtual {p1}, Lcom/bytedance/crash/CrashType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/d$1;

    sget-object v4, Lcom/bytedance/crash/CrashType;->ENSURE:Lcom/bytedance/crash/CrashType;

    iget-object v5, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v6, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v7, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/crash/runtime/assembly/d$1;-><init>(Lcom/bytedance/crash/runtime/assembly/d;Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    goto :goto_0

    :pswitch_1
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/c;

    sget-object v1, Lcom/bytedance/crash/CrashType;->CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v4, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/c;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    goto :goto_0

    :pswitch_2
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/c;

    sget-object v1, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v4, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/c;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    goto :goto_0

    :pswitch_3
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/c;

    sget-object v1, Lcom/bytedance/crash/CrashType;->DART:Lcom/bytedance/crash/CrashType;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v4, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/c;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    goto :goto_0

    :pswitch_4
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/c;

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v4, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/c;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    goto :goto_0

    :pswitch_5
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/f;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/assembly/f;-><init>(Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    goto :goto_0

    :pswitch_6
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/e;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/e;-><init>(Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;Z)V

    goto :goto_0

    :pswitch_7
    new-instance v0, Lcom/bytedance/crash/runtime/assembly/e;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/d;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/d;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/e;-><init>(Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;Z)V

    :goto_0
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/d;->c:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getInstance()Lcom/bytedance/crash/runtime/assembly/d;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/assembly/d;->a:Lcom/bytedance/crash/runtime/assembly/d;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/bytedance/crash/runtime/assembly/d;

    invoke-direct {v1, v0}, Lcom/bytedance/crash/runtime/assembly/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/bytedance/crash/runtime/assembly/d;->a:Lcom/bytedance/crash/runtime/assembly/d;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "NpthBus not init"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/runtime/assembly/d;->a:Lcom/bytedance/crash/runtime/assembly/d;

    return-object v0
.end method


# virtual methods
.method public assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/runtime/assembly/b$a;Z)Lcom/bytedance/crash/entity/b;

    move-result-object p1

    return-object p1
.end method

.method public assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/runtime/assembly/b$a;Z)Lcom/bytedance/crash/entity/b;
    .locals 0

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/crash/runtime/assembly/d;->a(Lcom/bytedance/crash/CrashType;)Lcom/bytedance/crash/runtime/assembly/b;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2, p3, p4}, Lcom/bytedance/crash/runtime/assembly/b;->assemblyCrashBody(Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/runtime/assembly/b$a;Z)Lcom/bytedance/crash/entity/b;

    move-result-object p1

    return-object p1

    :cond_1
    return-object p2
.end method

.method public assemblyCrash(Ljava/util/List;)Lcom/bytedance/crash/entity/b;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/entity/b;",
            ">;)",
            "Lcom/bytedance/crash/entity/b;"
        }
    .end annotation

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Lcom/bytedance/crash/entity/b;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/b;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/entity/b;

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    const-string p1, "data"

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/bytedance/crash/runtime/assembly/d;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->createHeader(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->addRuntimeHeader(Lcom/bytedance/crash/entity/Header;)V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->expandCommonParams()Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->setDeviceId()V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->setUserId()V

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->addOtherHeader(Lcom/bytedance/crash/entity/Header;)V

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method
