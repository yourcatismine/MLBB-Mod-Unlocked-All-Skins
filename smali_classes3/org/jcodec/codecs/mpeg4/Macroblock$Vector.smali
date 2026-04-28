.class public Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;
.super Ljava/lang/Object;
.source "Macroblock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpeg4/Macroblock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Vector"
.end annotation


# instance fields
.field public x:I

.field public y:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput p2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    return-void
.end method
