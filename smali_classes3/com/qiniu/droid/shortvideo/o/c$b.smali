.class Lcom/qiniu/droid/shortvideo/o/c$b;
.super Ljava/lang/Object;
.source "SurfaceRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/o/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:J

.field public e:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public constructor <init>(IIIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/qiniu/droid/shortvideo/o/c$b;->a:I

    iput p2, p0, Lcom/qiniu/droid/shortvideo/o/c$b;->b:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/o/c$b;->c:I

    iput-wide p4, p0, Lcom/qiniu/droid/shortvideo/o/c$b;->d:J

    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/o/c$b;->e:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method
