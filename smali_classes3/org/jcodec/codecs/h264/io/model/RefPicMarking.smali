.class public Lorg/jcodec/codecs/h264/io/model/RefPicMarking;
.super Ljava/lang/Object;
.source "RefPicMarking.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;,
        Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;
    }
.end annotation


# instance fields
.field private instructions:[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;


# direct methods
.method public constructor <init>([Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/io/model/RefPicMarking;->instructions:[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;

    return-void
.end method


# virtual methods
.method public getInstructions()[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/io/model/RefPicMarking;->instructions:[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
