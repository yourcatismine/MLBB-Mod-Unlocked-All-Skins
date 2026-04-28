.class final Lorg/jcodec/codecs/mpeg12/TimestampUtil$2;
.super Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;
.source "TimestampUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/codecs/mpeg12/TimestampUtil;->main1([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$scale:Lorg/jcodec/common/model/RationalLarge;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/jcodec/common/model/RationalLarge;)V
    .locals 0

    iput-object p2, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$2;->val$scale:Lorg/jcodec/common/model/RationalLarge;

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected withTimestamp(JZ)J
    .locals 0

    iget-object p3, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$2;->val$scale:Lorg/jcodec/common/model/RationalLarge;

    invoke-virtual {p3, p1, p2}, Lorg/jcodec/common/model/RationalLarge;->multiplyS(J)J

    move-result-wide p1

    return-wide p1
.end method
