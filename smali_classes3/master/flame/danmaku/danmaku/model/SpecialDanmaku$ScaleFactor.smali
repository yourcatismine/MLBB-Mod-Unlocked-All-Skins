.class public Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;
.super Ljava/lang/Object;
.source "SpecialDanmaku.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ScaleFactor"
.end annotation


# instance fields
.field flag:I

.field height:I

.field scaleX:F

.field scaleY:F

.field width:I


# direct methods
.method public constructor <init>(IIFF)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->flag:I

    invoke-virtual {p0, p1, p2, p3, p4}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->update(IIFF)V

    return-void
.end method


# virtual methods
.method public isUpdated(III)Z
    .locals 1

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->flag:I

    if-eq v0, p1, :cond_1

    iget p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->width:I

    if-ne p1, p2, :cond_0

    iget p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->height:I

    if-eq p1, p3, :cond_1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public update(IIFF)V
    .locals 1

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->scaleX:F

    invoke-static {v0, p3}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->scaleY:F

    invoke-static {v0, p4}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->flag:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->flag:I

    :cond_1
    iput p1, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->width:I

    iput p2, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->height:I

    iput p3, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->scaleX:F

    iput p4, p0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku$ScaleFactor;->scaleY:F

    return-void
.end method
