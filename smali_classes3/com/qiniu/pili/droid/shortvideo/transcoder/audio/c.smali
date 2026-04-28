.class public Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;
.super Ljava/lang/Object;
.source "MixVolume.java"


# instance fields
.field private a:F

.field private b:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;->a:F

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;->b:F

    return-void
.end method


# virtual methods
.method public a()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;->b:F

    return v0
.end method

.method public b()F
    .locals 1

    iget v0, p0, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/c;->a:F

    return v0
.end method
