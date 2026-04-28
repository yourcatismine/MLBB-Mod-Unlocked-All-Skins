.class public Lcom/moba/unityplugin/images2mp4/SequenceEncoder;
.super Ljava/lang/Object;
.source "SequenceEncoder.java"


# instance fields
.field private mSequenceEncoder:Lorg/jcodec/api/android/AndroidSequenceEncoder;


# direct methods
.method public constructor <init>(Ljava/io/File;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->mSequenceEncoder:Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-static {p1, p2}, Lorg/jcodec/api/android/AndroidSequenceEncoder;->createSequenceEncoder(Ljava/io/File;I)Lorg/jcodec/api/android/AndroidSequenceEncoder;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->mSequenceEncoder:Lorg/jcodec/api/android/AndroidSequenceEncoder;

    return-void
.end method


# virtual methods
.method public encodeImage(Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->mSequenceEncoder:Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-virtual {v0, p1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;->encodeImage(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/unityplugin/images2mp4/SequenceEncoder;->mSequenceEncoder:Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-virtual {v0}, Lorg/jcodec/api/android/AndroidSequenceEncoder;->finish()V

    return-void
.end method
