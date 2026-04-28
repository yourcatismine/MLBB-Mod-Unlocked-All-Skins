.class Lcom/moba/unityplugin/Z7Extractor$1;
.super Ljava/lang/Thread;
.source "Z7Extractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Z7Extractor;->startExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$assetManager:Landroid/content/res/AssetManager;

.field final synthetic val$bufSize:J

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$outputDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;J)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$assetManager:Landroid/content/res/AssetManager;

    iput-object p2, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$fileName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$outputDir:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$handler:Landroid/os/Handler;

    iput-wide p5, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$bufSize:J

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/16 v0, 0xa

    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    iget-object v1, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$assetManager:Landroid/content/res/AssetManager;

    iget-object v2, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$fileName:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$outputDir:Ljava/lang/String;

    new-instance v4, Lcom/moba/unityplugin/Z7Extractor$1$1;

    invoke-direct {v4, p0}, Lcom/moba/unityplugin/Z7Extractor$1$1;-><init>(Lcom/moba/unityplugin/Z7Extractor$1;)V

    iget-wide v5, p0, Lcom/moba/unityplugin/Z7Extractor$1;->val$bufSize:J

    invoke-static/range {v1 .. v6}, Lcom/moba/unityplugin/Z7Extractor;->extractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;J)I

    return-void
.end method
