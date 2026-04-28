.class public Lcom/ss/bytertc/base/data/RtcPreferences;
.super Ljava/lang/Object;
.source "RtcPreferences.java"


# static fields
.field public static final ONER_RTC_PREFERENCE:Ljava/lang/String; = "oner_rtc_preference"

.field public static final PREF_CONFIGURE:Ljava/lang/String; = "pref_configure"

.field public static final PREF_FEEDBACK:Ljava/lang/String; = "pref_rtc_feedback_data"

.field public static final PREF_HOST_RTT_HISTORY:Ljava/lang/String; = "pref_host_rtt_history"

.field private static final RTC_PREFERENCE:Ljava/lang/String; = "rtc_preference"

.field private static volatile sInstance:Lcom/ss/bytertc/base/data/RtcPreferences;


# instance fields
.field private final mSharedPreferences:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string/jumbo v0, "rtc_preference"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/base/data/RtcPreferences;->mSharedPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method private static getInstance()Lcom/ss/bytertc/base/data/RtcPreferences;
    .locals 1

    invoke-static {}, Lorg/webrtc/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/bytertc/base/data/RtcPreferences;->instance(Landroid/content/Context;)Lcom/ss/bytertc/base/data/RtcPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static instance(Landroid/content/Context;)Lcom/ss/bytertc/base/data/RtcPreferences;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/base/data/RtcPreferences;->sInstance:Lcom/ss/bytertc/base/data/RtcPreferences;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/bytertc/base/data/RtcPreferences;

    monitor-enter v0

    if-eqz p0, :cond_0

    :try_start_0
    new-instance v1, Lcom/ss/bytertc/base/data/RtcPreferences;

    invoke-direct {v1, p0}, Lcom/ss/bytertc/base/data/RtcPreferences;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/ss/bytertc/base/data/RtcPreferences;->sInstance:Lcom/ss/bytertc/base/data/RtcPreferences;

    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unable to init RtcPreferences without context"

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_1
    sget-object p0, Lcom/ss/bytertc/base/data/RtcPreferences;->sInstance:Lcom/ss/bytertc/base/data/RtcPreferences;

    return-object p0
.end method


# virtual methods
.method public get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ss/bytertc/base/data/RtcPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-static {p1, p2}, Lcom/ss/bytertc/base/utils/JsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Ljava/lang/String;I)I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/base/data/RtcPreferences;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/base/data/RtcPreferences;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p2}, Lcom/ss/bytertc/base/utils/JsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ss/bytertc/base/data/RtcPreferences;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public putInt(Ljava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/base/data/RtcPreferences;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/base/data/RtcPreferences;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/base/data/RtcPreferences;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
