.class Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;
.super Lorg/jcodec/containers/mps/MTSUtils$TSReader;
.source "FixTimestamp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/codecs/mpeg12/FixTimestamp;->fix(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jcodec/codecs/mpeg12/FixTimestamp;

.field final synthetic val$self:Lorg/jcodec/codecs/mpeg12/FixTimestamp;


# direct methods
.method constructor <init>(Lorg/jcodec/codecs/mpeg12/FixTimestamp;ZLorg/jcodec/codecs/mpeg12/FixTimestamp;)V
    .locals 0

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;->this$0:Lorg/jcodec/codecs/mpeg12/FixTimestamp;

    iput-object p3, p0, Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;->val$self:Lorg/jcodec/codecs/mpeg12/FixTimestamp;

    invoke-direct {p0, p2}, Lorg/jcodec/containers/mps/MTSUtils$TSReader;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public onPkt(IZLjava/nio/ByteBuffer;JZLjava/nio/ByteBuffer;)Z
    .locals 0

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/FixTimestamp$1;->val$self:Lorg/jcodec/codecs/mpeg12/FixTimestamp;

    invoke-static {p1, p2, p3, p6, p7}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;->access$000(Lorg/jcodec/codecs/mpeg12/FixTimestamp;ZLjava/nio/ByteBuffer;ZLjava/nio/ByteBuffer;)Z

    move-result p1

    return p1
.end method
