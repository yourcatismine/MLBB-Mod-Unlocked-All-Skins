.class public abstract Lnet/sourceforge/jaad/aac/syntax/Element;
.super Ljava/lang/Object;
.source "Element.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# instance fields
.field private elementInstanceTag:I

.field private sbr:Lnet/sourceforge/jaad/aac/sbr/SBR;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method decodeSBR(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/SampleFrequency;IZZZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object p4, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->sbr:Lnet/sourceforge/jaad/aac/sbr/SBR;

    if-nez p4, :cond_1

    new-instance p4, Lnet/sourceforge/jaad/aac/sbr/SBR;

    iget p5, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->elementInstanceTag:I

    const/4 v0, 0x1

    if-ne p5, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p4, p7, v0, p2, p6}, Lnet/sourceforge/jaad/aac/sbr/SBR;-><init>(ZZLnet/sourceforge/jaad/aac/SampleFrequency;Z)V

    iput-object p4, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->sbr:Lnet/sourceforge/jaad/aac/sbr/SBR;

    :cond_1
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->sbr:Lnet/sourceforge/jaad/aac/sbr/SBR;

    invoke-virtual {p2, p1, p3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    return-void
.end method

.method public getElementInstanceTag()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->elementInstanceTag:I

    return v0
.end method

.method getSBR()Lnet/sourceforge/jaad/aac/sbr/SBR;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->sbr:Lnet/sourceforge/jaad/aac/sbr/SBR;

    return-object v0
.end method

.method isSBRPresent()Z
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->sbr:Lnet/sourceforge/jaad/aac/sbr/SBR;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected readElementInstanceTag(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/Element;->elementInstanceTag:I

    return-void
.end method
