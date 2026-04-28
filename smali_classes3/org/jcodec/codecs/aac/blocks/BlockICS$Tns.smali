.class public Lorg/jcodec/codecs/aac/blocks/BlockICS$Tns;
.super Ljava/lang/Object;
.source "BlockICS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/aac/blocks/BlockICS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Tns"
.end annotation


# instance fields
.field private coeff:[[[F

.field private direction:[[I

.field private length:[[I

.field private nFilt:[I

.field private order:[[I


# direct methods
.method public constructor <init>([I[[I[[I[[I[[[F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/aac/blocks/BlockICS$Tns;->nFilt:[I

    iput-object p2, p0, Lorg/jcodec/codecs/aac/blocks/BlockICS$Tns;->length:[[I

    iput-object p3, p0, Lorg/jcodec/codecs/aac/blocks/BlockICS$Tns;->order:[[I

    iput-object p4, p0, Lorg/jcodec/codecs/aac/blocks/BlockICS$Tns;->direction:[[I

    iput-object p5, p0, Lorg/jcodec/codecs/aac/blocks/BlockICS$Tns;->coeff:[[[F

    return-void
.end method
