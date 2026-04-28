.class public Lorg/jcodec/containers/mkv/boxes/EbmlDate;
.super Lorg/jcodec/containers/mkv/boxes/EbmlSint;
.source "EbmlDate.java"


# static fields
.field private static final MILISECONDS_IN_A_SECOND:I = 0x3e8

.field public static MILISECONDS_SINCE_UNIX_EPOCH_START:J = 0x3a4fc880L

.field private static final NANOSECONDS_IN_A_MILISECOND:I = 0xf4240

.field private static final NANOSECONDS_IN_A_SECOND:I = 0x3b9aca00


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlSint;-><init>([B)V

    return-void
.end method

.method private setMiliseconds(J)V
    .locals 2

    sget-wide v0, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->MILISECONDS_SINCE_UNIX_EPOCH_START:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0xf4240

    mul-long p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->setLong(J)V

    return-void
.end method


# virtual methods
.method public getDate()Ljava/util/Date;
    .locals 4

    invoke-virtual {p0}, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->getLong()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    sget-wide v2, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->MILISECONDS_SINCE_UNIX_EPOCH_START:J

    add-long/2addr v0, v2

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    return-object v2
.end method

.method public setDate(Ljava/util/Date;)V
    .locals 2

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->setMiliseconds(J)V

    return-void
.end method

.method public setLong(J)V
    .locals 1

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->data:Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlDate;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method
