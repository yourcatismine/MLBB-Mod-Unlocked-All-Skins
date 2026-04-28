.class Lcom/vivo/vturbo/GameWatchDelegate;
.super Ljava/lang/Object;
.source "GameWatchDelegate.java"


# static fields
.field private static sGameWatchDelegate:Lcom/vivo/vturbo/GameWatchDelegate;


# instance fields
.field private mExecute:Ljava/lang/reflect/Method;

.field private mGameWatchManager:Ljava/lang/Object;

.field private mGwClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/vivo/vturbo/GameWatchDelegate;

    invoke-direct {v0}, Lcom/vivo/vturbo/GameWatchDelegate;-><init>()V

    sput-object v0, Lcom/vivo/vturbo/GameWatchDelegate;->sGameWatchDelegate:Lcom/vivo/vturbo/GameWatchDelegate;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    const-string v0, "com.vivo.gamewatch.common.GameWatchManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mGwClass:Ljava/lang/Class;

    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mGameWatchManager:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public static getInstance()Lcom/vivo/vturbo/GameWatchDelegate;
    .locals 1

    sget-object v0, Lcom/vivo/vturbo/GameWatchDelegate;->sGameWatchDelegate:Lcom/vivo/vturbo/GameWatchDelegate;

    return-object v0
.end method


# virtual methods
.method varargs execute(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mGameWatchManager:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mGwClass:Ljava/lang/Class;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v1, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mExecute:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-nez v1, :cond_0

    const-string v1, "execute"

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v3

    const-class v6, [Ljava/lang/Object;

    aput-object v6, v5, v2

    invoke-virtual {v0, v1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mExecute:Ljava/lang/reflect/Method;

    :cond_0
    iget-object v0, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mExecute:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/vivo/vturbo/GameWatchDelegate;->mGameWatchManager:Ljava/lang/Object;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v3

    aput-object p2, v4, v2

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
