.class public Lcom/ss/android/deviceregister/utils/h;
.super Ljava/lang/Object;
.source "SystemPropertiesWithCache.java"


# static fields
.field private static final a:Lcom/ss/android/deviceregister/utils/g;

.field private static final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ss/android/deviceregister/utils/g;

    invoke-direct {v0}, Lcom/ss/android/deviceregister/utils/g;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/utils/h;->a:Lcom/ss/android/deviceregister/utils/g;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/utils/h;->b:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/utils/h;->b:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/ss/android/deviceregister/utils/h;->a:Lcom/ss/android/deviceregister/utils/g;

    invoke-virtual {v1, p0}, Lcom/ss/android/deviceregister/utils/g;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v1
.end method
