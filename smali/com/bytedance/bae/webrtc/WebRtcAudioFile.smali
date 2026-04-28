.class Lcom/bytedance/bae/webrtc/WebRtcAudioFile;
.super Ljava/lang/Object;
.source "WebRtcAudioFile.java"


# static fields
.field private static final MAX_DECODER_RETRY_COUNT:I = 0x64

.field private static final TAG:Ljava/lang/String; = "WebRtcAudioRecordFile"


# instance fields
.field private eoInputStream:Z

.field private eoOutputStream:Z

.field private mChannels:I

.field private mDecodedData:[B

.field private mExtractor:Landroid/media/MediaExtractor;

.field private mFileLength:J

.field private mInputBuffers:[Ljava/nio/ByteBuffer;

.field private mMediaCodec:Landroid/media/MediaCodec;

.field private mOutputBuffers:[Ljava/nio/ByteBuffer;

.field private mRetryCount:I

.field private mSampleRate:I

.field private mTrackIds:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mUsedTrackFormat:Landroid/media/MediaFormat;

.field private mUsedTrackIdx:I

.field private oc:Ljava/net/HttpURLConnection;


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    const-string v0, "WebRtcAudioRecordFile"

    const-string v1, "AudioMix WebRtcAudioFile"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private checkInfoChange()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    const-string v2, "sample-rate"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    const-string v3, "channel-count"

    invoke-virtual {v1, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    iget v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    if-ne v3, v2, :cond_1

    iget v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    if-eq v3, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    :goto_1
    iput v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    iput v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v1, "WebRtcAudioRecordFile"

    const-string v2, "Error when checking file\'s new format"

    invoke-static {v1, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private checkUrlEncoded(Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/lit8 p1, p1, 0x1

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "WebRtcAudioRecordFile"

    const-string v0, "Error when releasing audio file stream"

    invoke-static {p1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method private encodeUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const-string v0, "WebRtcAudioRecordFile"

    const-string v1, "encodedUrl"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    new-instance v9, Ljava/net/URI;

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v5

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Ljava/net/URL;->getRef()Ljava/lang/String;

    move-result-object v8

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object p1
.end method

.method private isAvailableOnlineURL(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "url is not available, error:"

    const-string v1, "++Error when test online url: "

    const-string v2, "isAvailableOnlineURL"

    const-string v3, "WebRtcAudioRecordFile"

    invoke-static {v3, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    const/4 v2, 0x0

    :try_start_0
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    const/16 v4, 0xfa0

    invoke-virtual {p1, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const-string p1, "connect done...."

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v4, 0xc8

    if-ne v4, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    move v2, p1

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    :goto_1
    return v2

    :goto_2
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    throw p1
.end method


# virtual methods
.method public disConnectURL()V
    .locals 2

    const-string v0, "WebRtcAudioRecordFile"

    const-string v1, "disConnectURL"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->oc:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void
.end method

.method public getAudioTrackCount()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getChannelCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    return v0
.end method

.method public getCurrentFilePosition()J
    .locals 4

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public getDecodedData()[B
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    return-object v0
.end method

.method public getFileLength()J
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mFileLength:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public getSampleRate()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    return v0
.end method

.method public getUsedTrackIdx()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackIdx:I

    return v0
.end method

.method init(Ljava/lang/String;I)Z
    .locals 9

    const-string v0, "WebRtcAudioRecordFile"

    const-string v1, "Try to decode audio file : "

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    invoke-static {p1}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->checkUrlEncoded(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->encodeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    invoke-direct {p0, p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->isAvailableOnlineURL(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    return v2

    :cond_2
    iput v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mRetryCount:I

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "/assets/"

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const/16 v3, 0x8

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    goto :goto_1

    :cond_3
    const-string v3, "content://"

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-eqz v1, :cond_4

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "r"

    invoke-virtual {v1, p1, v3}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;)V

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v1, p1}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    :goto_1
    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p1, :cond_5

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v3, v1}, Landroid/media/MediaExtractor;->unselectTrack(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v1, p2, 0x1

    if-le v1, p1, :cond_6

    const-string p1, "useTrack > trackCount"

    invoke-static {v0, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_6
    iput v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_3
    if-ge v1, p1, :cond_9

    iget-object v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v4, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v4

    const-string v5, "mime"

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "audio/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    if-ne p2, v3, :cond_7

    iget-object v6, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v6, v1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    invoke-static {v5}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6, v6, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iput-object v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackFormat:Landroid/media/MediaFormat;

    iput v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackIdx:I

    :cond_7
    add-int/lit8 v3, v3, 0x1

    iget-object v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v5, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const-string v5, "channel-count"

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    iget v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    if-le v4, v5, :cond_8

    iput v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/media/MediaCodec;->start()V

    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackFormat:Landroid/media/MediaFormat;

    const-string p2, "sample-rate"

    invoke-virtual {p1, p2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    iget-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackFormat:Landroid/media/MediaFormat;

    const-string p2, "durationUs"

    invoke-virtual {p1, p2}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mFileLength:J

    const/4 p1, 0x1

    return p1

    :cond_a
    const-string p1, "mMediaCodec is null"

    invoke-static {v0, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Error when creating audio file decode, error:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "stack track: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public readAudioData()Z
    .locals 17

    move-object/from16 v1, p0

    const-string/jumbo v0, "vivo"

    const-string v2, "meizu"

    const-string v3, "EAGAIN count="

    :try_start_0
    iget-boolean v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoInputStream:Z

    const/16 v5, 0x15

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v4, :cond_3

    iget-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v4, v6, v7}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v11

    if-ltz v11, :cond_3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v5, :cond_0

    iget-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v4, v11}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    goto :goto_0

    :cond_0
    iget-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v4}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v4

    iput-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mInputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v4, v4, v11

    :goto_0
    iget-object v10, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v10, v4, v9}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v4

    if-gtz v4, :cond_1

    iput-boolean v8, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoInputStream:Z

    const/4 v13, 0x0

    goto :goto_1

    :cond_1
    move v13, v4

    :goto_1
    iget-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v14

    iget-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v4

    iget-boolean v10, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoInputStream:Z

    if-eqz v10, :cond_2

    or-int/lit8 v4, v4, 0x4

    :cond_2
    move/from16 v16, v4

    iget-object v10, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v12, 0x0

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iget-object v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->advance()Z

    :cond_3
    iget-boolean v4, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    if-nez v4, :cond_d

    new-instance v4, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v4}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iget-object v10, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v10, v4, v6, v7}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v6

    const/4 v7, 0x0

    iput-object v7, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    const/4 v7, -0x3

    if-eq v6, v7, :cond_c

    const/4 v7, -0x2

    if-eq v6, v7, :cond_c

    const/4 v7, -0x1

    if-eq v6, v7, :cond_9

    iput v9, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mRetryCount:I

    if-ltz v6, :cond_d

    iget v0, v4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v2, 0x4

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_4

    iput-boolean v8, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v5, :cond_5

    iget-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, v6}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    goto :goto_2

    :cond_5
    iget-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mOutputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, v6

    iget v2, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :goto_2
    iget-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackFormat:Landroid/media/MediaFormat;

    const-string v3, "channel-count"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    iget v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mChannels:I

    if-eq v2, v3, :cond_7

    const/4 v5, 0x2

    if-ne v3, v5, :cond_7

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [B

    iput-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    const/4 v2, 0x0

    :goto_3
    iget v3, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    div-int/2addr v3, v5

    if-ge v2, v3, :cond_6

    iget-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    mul-int/lit8 v7, v2, 0x4

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v8

    aput-byte v8, v3, v7

    iget-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    add-int/lit8 v8, v7, 0x2

    aget-byte v10, v3, v7

    aput-byte v10, v3, v8

    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    aput-byte v10, v3, v8

    iget-object v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    add-int/lit8 v7, v7, 0x3

    aget-byte v8, v3, v8

    aput-byte v8, v3, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_4

    :cond_7
    if-ne v2, v3, :cond_8

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    new-array v2, v2, [B

    iput-object v2, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    iget v3, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v0, v2, v3, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :cond_8
    :goto_4
    iget-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, v6, v9}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    goto/16 :goto_5

    :cond_9
    iget v5, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mRetryCount:I

    add-int/2addr v5, v8

    iput v5, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mRetryCount:I

    const/16 v6, 0x64

    if-lt v5, v6, :cond_b

    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    const-string v0, "WebRtcAudioRecordFile"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mRetryCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " presentationTimeUs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " totalUs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mFileLength:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " Force EOS"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v8, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    iput v9, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mRetryCount:I

    :cond_b
    new-array v0, v9, [B

    iput-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B

    goto :goto_5

    :cond_c
    new-array v0, v9, [B

    iput-object v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mDecodedData:[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_d
    :goto_5
    iget-boolean v0, v1, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    return v0
.end method

.method public selectTrack(I)V
    .locals 7

    const-string v0, "sample-rate"

    const-string v1, "WebRtcAudioRecordFile"

    const-string v2, "++current_postion = "

    const-string v3, "mSampleRate = "

    :try_start_0
    iget-object v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    if-nez v4, :cond_0

    return-void

    :cond_0
    add-int/lit8 v5, p1, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    if-le v5, v4, :cond_1

    return-void

    :cond_1
    iget v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackIdx:I

    if-ne v4, p1, :cond_2

    return-void

    :cond_2
    iget-object v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    iget-object v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    invoke-virtual {v5, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v4

    iget v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    if-eq v5, v6, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mSampleRate:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", used_SampleRate = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    iget-object v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    iget v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackIdx:I

    invoke-virtual {v2, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaExtractor;->unselectTrack(I)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    const-string v0, "mime"

    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    iget-object v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mTrackIds:Ljava/util/Vector;

    invoke-virtual {v2, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/media/MediaExtractor;->selectTrack(I)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    const/4 v2, 0x2

    invoke-virtual {v0, v5, v6, v2}, Landroid/media/MediaExtractor;->seekTo(JI)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v4, v3, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    iput-object v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackFormat:Landroid/media/MediaFormat;

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mUsedTrackIdx:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "Error when selectTrack"

    invoke-static {v1, p1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setCurrentFilePosition(J)V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "WebRtcAudioRecordFile"

    const-string v1, "Error when setCurrentFilePosition"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    const-wide/16 v1, 0x3e8

    mul-long p1, p1, v1

    const/4 v1, 0x2

    invoke-virtual {v0, p1, p2, v1}, Landroid/media/MediaExtractor;->seekTo(JI)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoInputStream:Z

    iput-boolean p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    return-void
.end method

.method public uninit()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mMediaCodec:Landroid/media/MediaCodec;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    iput-object v1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->mExtractor:Landroid/media/MediaExtractor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error when releasing audio file stream"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebRtcAudioRecordFile"

    invoke-static {v1, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoOutputStream:Z

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioFile;->eoInputStream:Z

    return-void
.end method
