.class public Lorg/jcodec/api/transcode/filters/DumpMvFilter;
.super Ljava/lang/Object;
.source "DumpMvFilter.java"

# interfaces
.implements Lorg/jcodec/api/transcode/Filter;


# instance fields
.field private js:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/jcodec/api/transcode/filters/DumpMvFilter;->js:Z

    return-void
.end method

.method private dumpMvJs(Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 8

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string/jumbo v1, "{"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getFrameType()Lorg/jcodec/codecs/h264/io/model/SliceType;

    move-result-object v0

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_5

    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    if-nez v2, :cond_1

    const-string v4, "backRef"

    goto :goto_1

    :cond_1
    const-string v4, "forwardRef"

    :goto_1
    const-string v5, ": ["

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getHeight()I

    move-result v4

    if-ge v3, v4, :cond_3

    const/4 v4, 0x0

    :goto_3
    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getWidth()I

    move-result v5

    if-ge v4, v5, :cond_2

    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "{x: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", y: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", mx: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v7

    invoke-static {v7}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", my: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v7

    invoke-static {v7}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", ridx:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v7

    invoke-static {v7}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "},"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "],"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getFrameType()Lorg/jcodec/codecs/h264/io/model/SliceType;

    move-result-object v3

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v3, v4, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_5
    :goto_4
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string/jumbo v0, "}"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpMvTxt(Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 13

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "FRAME ================================================================"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getFrameType()Lorg/jcodec/codecs/h264/io/model/SliceType;

    move-result-object v0

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getMvs()Lorg/jcodec/codecs/h264/H264Utils$MvList2D;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_5

    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    if-nez v2, :cond_1

    const-string v4, "BCK"

    goto :goto_1

    :cond_1
    const-string v4, "FWD"

    :goto_1
    const-string v5, " ==========================================================================="

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getHeight()I

    move-result v4

    if-ge v3, v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "+"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "|"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    :goto_3
    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getWidth()I

    move-result v9

    if-ge v6, v9, :cond_2

    const-string v9, "------+"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    invoke-virtual {v0, v6, v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v11

    invoke-static {v11}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v1

    const-string v11, "%6d|"

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v10, v9, [Ljava/lang/Object;

    invoke-virtual {v0, v6, v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v12

    invoke-static {v12}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v10, v1

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v0, v6, v3, v2}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->getMv(III)I

    move-result v10

    invoke-static {v10}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v1

    const-string v10, "    %2d|"

    invoke-static {v10, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_2
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getFrameType()Lorg/jcodec/codecs/h264/io/model/SliceType;

    move-result-object v3

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v3, v4, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_5
    :goto_4
    return-void
.end method


# virtual methods
.method public filter(Lorg/jcodec/common/model/Picture;Lorg/jcodec/api/transcode/PixelStore;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;
    .locals 0

    check-cast p1, Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-boolean p2, p0, Lorg/jcodec/api/transcode/filters/DumpMvFilter;->js:Z

    if-nez p2, :cond_0

    invoke-direct {p0, p1}, Lorg/jcodec/api/transcode/filters/DumpMvFilter;->dumpMvTxt(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lorg/jcodec/api/transcode/filters/DumpMvFilter;->dumpMvJs(Lorg/jcodec/codecs/h264/io/model/Frame;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getInputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputColor()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
