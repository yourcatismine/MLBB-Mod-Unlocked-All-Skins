.class public Lcom/ss/bytertc/engine/data/Position;
.super Ljava/lang/Object;
.source "Position.java"


# instance fields
.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, v0}, Lcom/ss/bytertc/engine/data/Position;-><init>(III)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ss/bytertc/engine/data/Position;->x:I

    iput p2, p0, Lcom/ss/bytertc/engine/data/Position;->y:I

    iput p3, p0, Lcom/ss/bytertc/engine/data/Position;->z:I

    return-void
.end method
