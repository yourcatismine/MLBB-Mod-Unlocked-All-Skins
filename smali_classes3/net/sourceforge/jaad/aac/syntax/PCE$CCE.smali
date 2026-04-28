.class public Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;
.super Ljava/lang/Object;
.source "PCE.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/sourceforge/jaad/aac/syntax/PCE;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CCE"
.end annotation


# instance fields
.field private final isIndSW:Z

.field private final tag:I


# direct methods
.method public constructor <init>(ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;->isIndSW:Z

    iput p2, p0, Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;->tag:I

    return-void
.end method


# virtual methods
.method public getTag()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;->tag:I

    return v0
.end method

.method public isIsIndSW()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/PCE$CCE;->isIndSW:Z

    return v0
.end method
