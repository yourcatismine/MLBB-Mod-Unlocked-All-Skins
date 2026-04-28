.class public final Lcom/qiniu/droid/shortvideo/j/e$c;
.super Ljava/lang/Object;
.source "ImageTrack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/j/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

.field public final b:J

.field public final c:J


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    iput-wide p2, p0, Lcom/qiniu/droid/shortvideo/j/e$c;->b:J

    iput-wide p4, p0, Lcom/qiniu/droid/shortvideo/j/e$c;->c:J

    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/j/e$c;->b:J

    return-wide v0
.end method

.method public b()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/j/e$c;->c:J

    return-wide v0
.end method

.method public c()Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;

    return-object v0
.end method
