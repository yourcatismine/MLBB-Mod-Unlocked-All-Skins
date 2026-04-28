.class public Lorg/jcodec/audio/Audio;
.super Ljava/lang/Object;
.source "Audio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/audio/Audio$DummyFilter;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static filterTransfer(Lorg/jcodec/audio/AudioSource;Lorg/jcodec/audio/AudioFilter;Lorg/jcodec/audio/AudioSink;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Lorg/jcodec/audio/AudioFilter;->getNInputs()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    invoke-interface {p1}, Lorg/jcodec/audio/AudioFilter;->getNOutputs()I

    move-result v0

    if-ne v0, v1, :cond_2

    invoke-interface {p1}, Lorg/jcodec/audio/AudioFilter;->getDelay()I

    move-result v0

    if-nez v0, :cond_1

    new-array v0, v1, [Ljava/nio/FloatBuffer;

    const/16 v2, 0x1000

    invoke-static {v2}, Ljava/nio/FloatBuffer;->allocate(I)Ljava/nio/FloatBuffer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/nio/FloatBuffer;

    const/16 v4, 0x2000

    invoke-static {v4}, Ljava/nio/FloatBuffer;->allocate(I)Ljava/nio/FloatBuffer;

    move-result-object v4

    aput-object v4, v2, v3

    new-array v1, v1, [J

    :goto_0
    aget-object v4, v0, v3

    invoke-interface {p0, v4}, Lorg/jcodec/audio/AudioSource;->readFloat(Ljava/nio/FloatBuffer;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    invoke-interface {p1, v0, v1, v2}, Lorg/jcodec/audio/AudioFilter;->filter([Ljava/nio/FloatBuffer;[J[Ljava/nio/FloatBuffer;)V

    aget-wide v4, v1, v3

    aget-object v6, v0, v3

    invoke-virtual {v6}, Ljava/nio/FloatBuffer;->position()I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    aput-wide v4, v1, v3

    aget-object v4, v0, v3

    invoke-static {v4}, Lorg/jcodec/audio/Audio;->rotate(Ljava/nio/FloatBuffer;)V

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    aget-object v4, v2, v3

    invoke-interface {p2, v4}, Lorg/jcodec/audio/AudioSink;->writeFloat(Ljava/nio/FloatBuffer;)V

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Audio filter has delay"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Audio filter has # outputs != 1"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Audio filter has # inputs != 1"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static print(Ljava/nio/FloatBuffer;)V
    .locals 4

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->duplicate()Ljava/nio/FloatBuffer;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->get()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%.3f,"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->println()V

    return-void
.end method

.method public static rotate(Ljava/nio/FloatBuffer;)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->get()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/FloatBuffer;->limit(I)Ljava/nio/Buffer;

    return-void
.end method

.method public static transfer(Lorg/jcodec/audio/AudioSource;Lorg/jcodec/audio/AudioSink;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/audio/Audio$DummyFilter;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/jcodec/audio/Audio$DummyFilter;-><init>(I)V

    invoke-static {p0, v0, p1}, Lorg/jcodec/audio/Audio;->filterTransfer(Lorg/jcodec/audio/AudioSource;Lorg/jcodec/audio/AudioFilter;Lorg/jcodec/audio/AudioSink;)V

    return-void
.end method
