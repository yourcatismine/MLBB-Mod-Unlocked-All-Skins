.class public Lcom/ss/bytertc/engine/data/HumanOrientation;
.super Ljava/lang/Object;
.source "HumanOrientation.java"


# instance fields
.field public forward:Lcom/ss/bytertc/engine/data/Orientation;

.field public right:Lcom/ss/bytertc/engine/data/Orientation;

.field public up:Lcom/ss/bytertc/engine/data/Orientation;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/data/Orientation;Lcom/ss/bytertc/engine/data/Orientation;Lcom/ss/bytertc/engine/data/Orientation;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/HumanOrientation;->forward:Lcom/ss/bytertc/engine/data/Orientation;

    iput-object p2, p0, Lcom/ss/bytertc/engine/data/HumanOrientation;->right:Lcom/ss/bytertc/engine/data/Orientation;

    iput-object p3, p0, Lcom/ss/bytertc/engine/data/HumanOrientation;->up:Lcom/ss/bytertc/engine/data/Orientation;

    return-void
.end method
