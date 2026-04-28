.class Lorg/jcodec/codecs/mpa/MpaConst$Sftable;
.super Ljava/lang/Object;
.source "MpaConst.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpa/MpaConst;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Sftable"
.end annotation


# instance fields
.field l:[I

.field s:[I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/MpaConst$Sftable;->l:[I

    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/MpaConst$Sftable;->s:[I

    return-void
.end method

.method constructor <init>([I[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/mpa/MpaConst$Sftable;->l:[I

    iput-object p2, p0, Lorg/jcodec/codecs/mpa/MpaConst$Sftable;->s:[I

    return-void
.end method
