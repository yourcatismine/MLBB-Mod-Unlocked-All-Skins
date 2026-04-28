.class final Lcom/ss/android/deviceregister/base/f;
.super Ljava/lang/Object;
.source "ServiceBlockBinder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/base/f$b;,
        Lcom/ss/android/deviceregister/base/f$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<SERVICE:",
        "Ljava/lang/Object;",
        "RESU",
        "LT:Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final a:Ljava/util/concurrent/CountDownLatch;

.field private final b:Landroid/content/Intent;

.field private final c:Lcom/ss/android/deviceregister/base/f$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ss/android/deviceregister/base/f$b<",
            "TSERVICE;TRESU",
            "LT;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Intent;Lcom/ss/android/deviceregister/base/f$b;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Intent;",
            "Lcom/ss/android/deviceregister/base/f$b<",
            "TSERVICE;TRESU",
            "LT;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/deviceregister/base/f;->d:Landroid/content/Context;

    iput-object p2, p0, Lcom/ss/android/deviceregister/base/f;->b:Landroid/content/Intent;

    iput-object p3, p0, Lcom/ss/android/deviceregister/base/f;->c:Lcom/ss/android/deviceregister/base/f$b;

    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/ss/android/deviceregister/base/f;->a:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method private a(Lcom/ss/android/deviceregister/base/f$a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ss/android/deviceregister/base/f<",
            "TSERVICE;TRESU",
            "LT;",
            ">.a;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/base/f;->d:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method a()Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TRESU",
            "LT;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/ss/android/deviceregister/base/f$a;

    iget-object v2, p0, Lcom/ss/android/deviceregister/base/f;->a:Ljava/util/concurrent/CountDownLatch;

    iget-object v3, p0, Lcom/ss/android/deviceregister/base/f;->c:Lcom/ss/android/deviceregister/base/f$b;

    invoke-direct {v1, p0, v2, v3}, Lcom/ss/android/deviceregister/base/f$a;-><init>(Lcom/ss/android/deviceregister/base/f;Ljava/util/concurrent/CountDownLatch;Lcom/ss/android/deviceregister/base/f$b;)V

    iget-object v2, p0, Lcom/ss/android/deviceregister/base/f;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/ss/android/deviceregister/base/f;->b:Landroid/content/Intent;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    iget-object v2, p0, Lcom/ss/android/deviceregister/base/f;->a:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/ss/android/deviceregister/base/f;->c:Lcom/ss/android/deviceregister/base/f$b;

    iget-object v3, v1, Lcom/ss/android/deviceregister/base/f$a;->a:Ljava/lang/Object;

    invoke-interface {v2, v3}, Lcom/ss/android/deviceregister/base/f$b;->fetchResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-direct {p0, v1}, Lcom/ss/android/deviceregister/base/f;->a(Lcom/ss/android/deviceregister/base/f$a;)V

    return-object v0

    :catchall_0
    move-exception v2

    goto :goto_0

    :catchall_1
    move-exception v2

    move-object v1, v0

    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-direct {p0, v1}, Lcom/ss/android/deviceregister/base/f;->a(Lcom/ss/android/deviceregister/base/f$a;)V

    return-object v0

    :catchall_2
    move-exception v0

    invoke-direct {p0, v1}, Lcom/ss/android/deviceregister/base/f;->a(Lcom/ss/android/deviceregister/base/f$a;)V

    throw v0
.end method
