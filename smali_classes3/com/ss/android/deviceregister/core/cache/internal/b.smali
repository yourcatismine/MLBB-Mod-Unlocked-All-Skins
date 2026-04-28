.class public abstract Lcom/ss/android/deviceregister/core/cache/internal/b;
.super Ljava/lang/Object;
.source "CacheHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/core/cache/internal/b$a;
    }
.end annotation


# instance fields
.field private a:Lcom/ss/android/deviceregister/core/cache/internal/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()Lcom/ss/android/deviceregister/core/cache/internal/b;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/b;->a:Lcom/ss/android/deviceregister/core/cache/internal/b;

    return-object v0
.end method

.method private a(Ljava/lang/Object;Ljava/lang/Object;Lcom/ss/android/deviceregister/core/cache/internal/b$a;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;",
            "Lcom/ss/android/deviceregister/core/cache/internal/b$a<",
            "TT;>;)TT;"
        }
    .end annotation

    if-eqz p3, :cond_7

    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/cache/internal/b;->a()Lcom/ss/android/deviceregister/core/cache/internal/b;

    move-result-object v0

    invoke-interface {p3}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->getCache()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p3, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->checkValid(Ljava/lang/Object;)Z

    move-result v2

    invoke-interface {p3, v1}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->checkValid(Ljava/lang/Object;)Z

    move-result v3

    if-nez v2, :cond_0

    if-eqz v3, :cond_0

    move-object p1, v1

    :cond_0
    if-eqz v0, :cond_2

    invoke-interface {p3, p1, p2, v0}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->load(Ljava/lang/Object;Ljava/lang/Object;Lcom/ss/android/deviceregister/core/cache/internal/b;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p3, p1, v1}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->isValueEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-interface {p3, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->restoreCache(Ljava/lang/Object;)V

    :cond_1
    return-object p1

    :cond_2
    if-nez v2, :cond_3

    if-nez v3, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    move-object p2, p1

    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    invoke-interface {p3, p2}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->checkValid(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    :cond_4
    if-eqz v2, :cond_6

    invoke-interface {p3, p2, v1}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->isValueEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    :cond_5
    invoke-interface {p3, p2}, Lcom/ss/android/deviceregister/core/cache/internal/b$a;->restoreCache(Ljava/lang/Object;)V

    :cond_6
    return-object p2

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "agent == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected abstract a(Ljava/lang/String;)Ljava/lang/String;
.end method

.method protected abstract a(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public clear(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/cache/internal/b;->a()Lcom/ss/android/deviceregister/core/cache/internal/b;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b;->clear(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public loadDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    new-instance v0, Lcom/ss/android/deviceregister/core/cache/internal/b$1;

    invoke-direct {v0, p0}, Lcom/ss/android/deviceregister/core/cache/internal/b$1;-><init>(Lcom/ss/android/deviceregister/core/cache/internal/b;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/ss/android/deviceregister/core/cache/internal/b;->a(Ljava/lang/Object;Ljava/lang/Object;Lcom/ss/android/deviceregister/core/cache/internal/b$a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public setSuccessor(Lcom/ss/android/deviceregister/core/cache/internal/b;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/cache/internal/b;->a:Lcom/ss/android/deviceregister/core/cache/internal/b;

    return-void
.end method
