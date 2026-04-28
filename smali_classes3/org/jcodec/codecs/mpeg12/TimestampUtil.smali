.class public Lorg/jcodec/codecs/mpeg12/TimestampUtil;
.super Ljava/lang/Object;
.source "TimestampUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;
    }
.end annotation


# static fields
.field private static final ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final COMMAND_ROUND:Ljava/lang/String; = "round"

.field private static final COMMAND_SCALE:Ljava/lang/String; = "scale"

.field private static final COMMAND_SHIFT:Ljava/lang/String; = "shift"

.field private static final FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final STRAM_VIDEO:Ljava/lang/String; = "video"

.field private static final STREAM_ALL:Ljava/lang/String; = "all"

.field private static final STREAM_AUDIO:Ljava/lang/String; = "audio"


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v1, "s"

    const-string v2, "A stream to shift, i.e. \'video\' or \'audio\' or \'all\' [default]"

    const-string/jumbo v3, "stream"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/codecs/mpeg12/TimestampUtil;->FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v1, 0x1

    new-array v1, v1, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sput-object v1, Lorg/jcodec/codecs/mpeg12/TimestampUtil;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/codecs/mpeg12/TimestampUtil;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v0}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "A utility to tweak MPEG TS timestamps."

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string p0, "in name"

    const-string v1, "?out file"

    const-string v2, "command"

    const-string v3, "arg"

    filled-new-array {v2, v3, p0, v1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/jcodec/common/tools/MainUtils;->printHelp([Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/util/List;)V

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Where command is:\n\tshift\tShift timestamps of selected stream by arg.\n\tscale\tScale timestams of selected stream by arg [num:den].\n\tround\tRound timestamps of selected stream to multiples of arg."

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->argsLength()I

    move-result v1

    if-le v1, v2, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lorg/jcodec/common/io/IOUtils;->copyFile(Ljava/io/File;Ljava/io/File;)V

    move-object v0, v1

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/jcodec/codecs/mpeg12/TimestampUtil;->FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v3, "all"

    invoke-virtual {p0, v2, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "shift"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-virtual {p0, v4}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    new-instance p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$1;

    invoke-direct {p0, v2, v3, v4}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$1;-><init>(Ljava/lang/String;J)V

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$1;->fix(Ljava/io/File;)V

    goto :goto_0

    :cond_2
    const-string/jumbo v3, "scale"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0, v4}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/model/RationalLarge;->parse(Ljava/lang/String;)Lorg/jcodec/common/model/RationalLarge;

    move-result-object p0

    new-instance v1, Lorg/jcodec/codecs/mpeg12/TimestampUtil$2;

    invoke-direct {v1, v2, p0}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$2;-><init>(Ljava/lang/String;Lorg/jcodec/common/model/RationalLarge;)V

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$2;->fix(Ljava/io/File;)V

    goto :goto_0

    :cond_3
    const-string/jumbo v3, "round"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, v4}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    new-instance v1, Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;

    invoke-direct {v1, v2, p0}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;->fix(Ljava/io/File;)V

    :cond_4
    :goto_0
    return-void
.end method
