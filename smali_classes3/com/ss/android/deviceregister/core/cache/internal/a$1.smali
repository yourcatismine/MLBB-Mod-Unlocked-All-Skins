.class Lcom/ss/android/deviceregister/core/cache/internal/a$1;
.super Ljava/lang/Object;
.source "AccountCacheHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/deviceregister/core/cache/internal/a;->setAccount(Landroid/accounts/Account;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/accounts/Account;

.field final synthetic b:Lcom/ss/android/deviceregister/core/cache/internal/a;


# direct methods
.method constructor <init>(Lcom/ss/android/deviceregister/core/cache/internal/a;Landroid/accounts/Account;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    iput-object p2, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->a:Landroid/accounts/Account;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/cache/internal/a;->a(Lcom/ss/android/deviceregister/core/cache/internal/a;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/cache/internal/a;->a(Lcom/ss/android/deviceregister/core/cache/internal/a;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/cache/internal/a;->b(Lcom/ss/android/deviceregister/core/cache/internal/a;)Landroid/accounts/AccountManager;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/cache/internal/a;->a(Lcom/ss/android/deviceregister/core/cache/internal/a;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-static {v2}, Lcom/ss/android/deviceregister/core/cache/internal/a;->b(Lcom/ss/android/deviceregister/core/cache/internal/a;)Landroid/accounts/AccountManager;

    move-result-object v2

    iget-object v3, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->a:Landroid/accounts/Account;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v3, v4, v1}, Landroid/accounts/AccountManager;->setUserData(Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/cache/internal/a$1;->b:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-static {v0}, Lcom/ss/android/deviceregister/core/cache/internal/a;->a(Lcom/ss/android/deviceregister/core/cache/internal/a;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :cond_3
    :goto_1
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method
