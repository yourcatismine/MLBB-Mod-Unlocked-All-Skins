.class public abstract Lcom/qiniu/pili/droid/shortvideo/PLTransition;
.super Ljava/lang/Object;
.source "PLTransition.java"


# instance fields
.field protected a:J

.field protected b:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a:J

    return-void
.end method


# virtual methods
.method public a()J
    .locals 4

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->a:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public abstract a(Landroid/view/View;)Landroid/animation/Animator;
.end method

.method public b()J
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/PLTransition;->b:J

    return-wide v0
.end method
