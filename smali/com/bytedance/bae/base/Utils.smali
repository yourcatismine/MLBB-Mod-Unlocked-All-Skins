.class public Lcom/bytedance/bae/base/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static SetContext(Landroid/content/Context;)V
    .locals 0

    sput-object p0, Lcom/bytedance/bae/base/Utils;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static convertAudioModeStrategyTable(Lcom/bytedance/bae/ByteAudioModeStrategyTable;)I
    .locals 5

    const/4 v0, 0x6

    new-array v1, v0, [Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->buildIn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v4, 0x2

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->wiredHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v4, 0x3

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object v2, v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOn:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v4, 0x4

    aput-object v2, v1, v4

    iget-object p0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable;->btHeadset:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;

    iget-object p0, p0, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Option;->micOff:Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;

    const/4 v2, 0x5

    aput-object p0, v1, v2

    const/4 p0, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aget-object v2, v1, v3

    iget v2, v2, Lcom/bytedance/bae/ByteAudioModeStrategyTable$Mode;->value:I

    shl-int/2addr v2, v3

    or-int/2addr p0, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return p0
.end method

.method public static getAppPath()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/bae/base/BaeLogging$Severity;->LS_INFO:Lcom/bytedance/bae/base/BaeLogging$Severity;

    invoke-static {v0}, Lcom/bytedance/bae/base/BaeLogging;->enableLogToDebugOutput(Lcom/bytedance/bae/base/BaeLogging$Severity;)V

    const-string v0, "Utils"

    const-string v1, "this is jni logging test"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/bae/base/Utils;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/bae/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/bytedance/bae/base/Utils;->mContext:Landroid/content/Context;

    :cond_0
    sget-object v0, Lcom/bytedance/bae/base/Utils;->mContext:Landroid/content/Context;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
