.class final Lcom/ss/android/deviceregister/utils/c$1;
.super Ljava/lang/Object;
.source "GaidGetUitls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/deviceregister/utils/c;->getGaid(Landroid/content/Context;J)Landroid/util/Pair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:[Landroid/util/Pair;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Ljava/util/concurrent/CountDownLatch;

.field final synthetic d:Lcom/ss/android/deviceregister/base/g;

.field final synthetic e:J


# direct methods
.method constructor <init>([Landroid/util/Pair;Landroid/content/Context;Lcom/ss/android/deviceregister/base/g;JLjava/util/concurrent/CountDownLatch;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/utils/c$1;->a:[Landroid/util/Pair;

    iput-object p2, p0, Lcom/ss/android/deviceregister/utils/c$1;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/ss/android/deviceregister/utils/c$1;->d:Lcom/ss/android/deviceregister/base/g;

    iput-wide p4, p0, Lcom/ss/android/deviceregister/utils/c$1;->e:J

    iput-object p6, p0, Lcom/ss/android/deviceregister/utils/c$1;->c:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/ss/android/deviceregister/utils/c$1;->a:[Landroid/util/Pair;

    iget-object v1, p0, Lcom/ss/android/deviceregister/utils/c$1;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/ss/android/deviceregister/i;->getGaid(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v0, p0, Lcom/ss/android/deviceregister/utils/c$1;->d:Lcom/ss/android/deviceregister/base/g;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/android/deviceregister/utils/c$1;->a:[Landroid/util/Pair;

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/ss/android/deviceregister/utils/c$1;->a:[Landroid/util/Pair;

    aget-object v1, v1, v2

    if-eqz v1, :cond_1

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    iget-object v1, p0, Lcom/ss/android/deviceregister/utils/c$1;->d:Lcom/ss/android/deviceregister/base/g;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/ss/android/deviceregister/utils/c$1;->e:J

    sub-long/2addr v3, v5

    invoke-interface {v1, v3, v4, v0, v2}, Lcom/ss/android/deviceregister/base/g;->monitorGaid(JZZ)V

    :cond_2
    iget-object v0, p0, Lcom/ss/android/deviceregister/utils/c$1;->c:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
