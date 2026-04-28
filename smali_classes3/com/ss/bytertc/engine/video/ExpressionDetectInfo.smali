.class public Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;
.super Ljava/lang/Object;
.source "ExpressionDetectInfo.java"


# instance fields
.field public age:F

.field public angryScore:F

.field public arousal:F

.field public attractive:F

.field public boyProb:F

.field public happyScore:F

.field public sadScore:F

.field public surpriseScore:F

.field public valence:F


# direct methods
.method public constructor <init>(FFFFFFFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->age:F

    iput p2, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->boyProb:F

    iput p3, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->attractive:F

    iput p4, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->happyScore:F

    iput p5, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->sadScore:F

    iput p6, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->angryScore:F

    iput p7, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->surpriseScore:F

    iput p8, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->arousal:F

    iput p9, p0, Lcom/ss/bytertc/engine/video/ExpressionDetectInfo;->valence:F

    return-void
.end method
