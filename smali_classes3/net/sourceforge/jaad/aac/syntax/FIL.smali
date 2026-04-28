.class Lnet/sourceforge/jaad/aac/syntax/FIL;
.super Lnet/sourceforge/jaad/aac/syntax/Element;
.source "FIL.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;
    }
.end annotation


# static fields
.field private static final TYPE_DYNAMIC_RANGE:I = 0xb

.field private static final TYPE_EXT_DATA_ELEMENT:I = 0x2

.field private static final TYPE_FILL:I = 0x0

.field private static final TYPE_FILL_DATA:I = 0x1

.field private static final TYPE_SBR_DATA:I = 0xd

.field private static final TYPE_SBR_DATA_CRC:I = 0xe


# instance fields
.field private final downSampledSBR:Z

.field private dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;


# direct methods
.method constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/syntax/Element;-><init>()V

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->downSampledSBR:Z

    return-void
.end method

.method private decodeDynamicRangeInfo(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    if-nez v0, :cond_0

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;-><init>()V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    invoke-static {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$002(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$102(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$202(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$302(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/FIL;->decodeExcludedChannels(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v0

    sub-int/2addr p2, v0

    :cond_2
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$402(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    invoke-static {v0, v4}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$502(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    invoke-static {v0, v1}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$602(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I

    add-int/lit8 p2, p2, -0x8

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-static {v0}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$500(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)I

    move-result v0

    add-int/2addr v0, v3

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    new-array v4, v0, [I

    invoke-static {v1, v4}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$702(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;[I)[I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-static {v4}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$700(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[I

    move-result-object v4

    const/16 v5, 0x8

    invoke-interface {p1, v5}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    aput v5, v4, v1

    add-int/lit8 p2, p2, -0x8

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    :cond_4
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v4

    invoke-static {v1, v4}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$802(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;Z)Z

    move-result v1

    const/4 v4, 0x7

    if-eqz v1, :cond_5

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    invoke-static {v1, v5}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$902(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-interface {p1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    invoke-static {v1, v3}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$1002(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;I)I

    add-int/lit8 p2, p2, -0x8

    :cond_5
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    new-array v3, v0, [Z

    invoke-static {v1, v3}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$1102(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;[Z)[Z

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    new-array v3, v0, [I

    invoke-static {v1, v3}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$1202(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;[I)[I

    :goto_1
    if-ge v2, v0, :cond_6

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-static {v1}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$1100(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[Z

    move-result-object v1

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v3

    aput-boolean v3, v1, v2

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-static {v1}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$1200(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[I

    move-result-object v1

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 p2, p2, -0x8

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    return p2
.end method

.method private decodeExcludedChannels(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/FIL;->dri:Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;

    invoke-static {v3}, Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;->access$1300(Lnet/sourceforge/jaad/aac/syntax/FIL$DynamicRangeInfo;)[Z

    move-result-object v3

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v4

    aput-boolean v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 v2, 0x39

    if-ge v1, v2, :cond_2

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    if-nez v2, :cond_0

    :cond_2
    div-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x8

    return v1
.end method

.method private decodeExtensionPayload(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ILnet/sourceforge/jaad/aac/syntax/Element;Lnet/sourceforge/jaad/aac/SampleFrequency;ZZ)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object v0, p0

    move-object v2, p1

    move-object v1, p3

    const/4 v3, 0x4

    invoke-interface {p1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    add-int/lit8 v5, p2, -0x4

    const/16 v3, 0xb

    if-eq v4, v3, :cond_5

    const/16 v3, 0xd

    const/16 v6, 0xe

    const/4 v9, 0x0

    if-eq v4, v3, :cond_0

    if-eq v4, v6, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p5, :cond_4

    instance-of v3, v1, Lnet/sourceforge/jaad/aac/syntax/SCE_LFE;

    if-nez v3, :cond_2

    instance-of v3, v1, Lnet/sourceforge/jaad/aac/syntax/CPE;

    if-nez v3, :cond_2

    instance-of v3, v1, Lnet/sourceforge/jaad/aac/syntax/CCE;

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SBR applied on unexpected element: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_0
    instance-of v7, v1, Lnet/sourceforge/jaad/aac/syntax/CPE;

    if-ne v4, v6, :cond_3

    const/4 v3, 0x1

    const/4 v6, 0x1

    goto :goto_1

    :cond_3
    const/4 v6, 0x0

    :goto_1
    iget-boolean v8, v0, Lnet/sourceforge/jaad/aac/syntax/FIL;->downSampledSBR:Z

    move-object v1, p3

    move-object v2, p1

    move-object v3, p4

    move v4, v5

    move v5, v7

    move v7, v8

    move/from16 v8, p6

    invoke-virtual/range {v1 .. v8}, Lnet/sourceforge/jaad/aac/syntax/Element;->decodeSBR(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/SampleFrequency;IZZZZ)V

    goto :goto_3

    :cond_4
    invoke-interface {p1, v5}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBits(I)V

    const/4 v5, 0x0

    :goto_2
    invoke-interface {p1, v5}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBits(I)V

    goto :goto_3

    :cond_5
    invoke-direct {p0, p1, v5}, Lnet/sourceforge/jaad/aac/syntax/FIL;->decodeDynamicRangeInfo(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result v9

    :goto_3
    return v9
.end method


# virtual methods
.method decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/Element;Lnet/sourceforge/jaad/aac/SampleFrequency;ZZ)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/16 v1, 0xf

    const/16 v2, 0x8

    if-ne v0, v1, :cond_0

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    :cond_0
    mul-int/lit8 v0, v0, 0x8

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result v1

    move v4, v0

    :goto_0
    if-lez v4, :cond_1

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v2 .. v8}, Lnet/sourceforge/jaad/aac/syntax/FIL;->decodeExtensionPayload(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ILnet/sourceforge/jaad/aac/syntax/Element;Lnet/sourceforge/jaad/aac/SampleFrequency;ZZ)I

    move-result v4

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result p2

    sub-int/2addr p2, v1

    sub-int/2addr v0, p2

    if-lez v0, :cond_2

    invoke-interface {p1, p2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBits(I)V

    goto :goto_1

    :cond_2
    if-ltz v0, :cond_3

    :goto_1
    return-void

    :cond_3
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "FIL element overread: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method
