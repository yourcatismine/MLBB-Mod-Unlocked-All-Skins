.class Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;
.super Ljava/lang/Object;
.source "HFGeneration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sourceforge/jaad/aac/sbr/HFGeneration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "acorr_coef"
.end annotation


# instance fields
.field det:F

.field r01:[F

.field r02:[F

.field r11:[F

.field r12:[F

.field r22:[F


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r02:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r22:[F

    return-void
.end method
