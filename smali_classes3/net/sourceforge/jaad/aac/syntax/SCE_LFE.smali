.class Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;
.super Lnet/sourceforge/jaad/aac/syntax/Element;
.source "SCE_LFE.java"


# instance fields
.field private final ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;


# direct methods
.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/syntax/Element;-><init>()V

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;-><init>(I)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    return-void
.end method


# virtual methods
.method decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->readElementInstanceTag(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZLnet/sourceforge/jaad/aac/DecoderConfig;)V

    return-void
.end method

.method public getICStream()Lnet/sourceforge/jaad/aac/syntax/ICStream;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    return-object v0
.end method
