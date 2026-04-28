.class Lnet/sourceforge/jaad/aac/error/HCR$Codeword;
.super Ljava/lang/Object;
.source "HCR.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sourceforge/jaad/aac/error/HCR;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Codeword"
.end annotation


# instance fields
.field bits:Lnet/sourceforge/jaad/aac/error/BitsBuffer;

.field cb:I

.field decoded:I

.field sp_offset:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lnet/sourceforge/jaad/aac/error/HCR$Codeword;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->fill(II)V

    return-void
.end method

.method private fill(II)V
    .locals 0

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->sp_offset:I

    iput p2, p0, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->cb:I

    const/4 p1, 0x0

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->decoded:I

    new-instance p1, Lnet/sourceforge/jaad/aac/error/BitsBuffer;

    invoke-direct {p1}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;-><init>()V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->bits:Lnet/sourceforge/jaad/aac/error/BitsBuffer;

    return-void
.end method
