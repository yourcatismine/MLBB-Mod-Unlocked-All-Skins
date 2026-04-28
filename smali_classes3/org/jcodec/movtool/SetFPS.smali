.class public Lorg/jcodec/movtool/SetFPS;
.super Ljava/lang/Object;
.source "SetFPS.java"


# static fields
.field private static final MIN_TIMESCALE_ALLOWED:I = 0x19


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v1}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->argsLength()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    const-string v1, "movie"

    const-string v2, "num:den"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/tools/MainUtils;->printHelpNoFlags([Ljava/lang/String;)V

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/model/RationalLarge;->parse(Ljava/lang/String;)Lorg/jcodec/common/model/RationalLarge;

    move-result-object v1

    new-instance v2, Lorg/jcodec/movtool/InplaceMP4Editor;

    invoke-direct {v2}, Lorg/jcodec/movtool/InplaceMP4Editor;-><init>()V

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0, v0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p0, Lorg/jcodec/movtool/SetFPS$1;

    invoke-direct {p0, v1}, Lorg/jcodec/movtool/SetFPS$1;-><init>(Lorg/jcodec/common/model/RationalLarge;)V

    invoke-virtual {v2, v3, p0}, Lorg/jcodec/movtool/InplaceMP4Editor;->modify(Ljava/io/File;Lorg/jcodec/movtool/MP4Edit;)Z

    return-void
.end method
