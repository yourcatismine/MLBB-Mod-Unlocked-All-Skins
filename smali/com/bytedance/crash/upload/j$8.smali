.class final Lcom/bytedance/crash/upload/j$8;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"

# interfaces
.implements Lcom/bytedance/crash/entity/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/j;->a(Lcom/bytedance/crash/entity/d;Ljava/lang/Object;JLjava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/io/File;

.field final synthetic b:J


# direct methods
.method constructor <init>(Ljava/io/File;J)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/upload/j$8;->a:Ljava/io/File;

    iput-wide p2, p0, Lcom/bytedance/crash/upload/j$8;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public upload(Lorg/json/JSONObject;)Z
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getExceptionZipUploadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    new-array v1, v1, [Lcom/bytedance/crash/util/m$b;

    new-instance v2, Lcom/bytedance/crash/util/m$b;

    iget-object v3, p0, Lcom/bytedance/crash/upload/j$8;->a:Ljava/io/File;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object v5

    invoke-direct {v2, v5, v3}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v2, v1, v4

    iget-wide v2, p0, Lcom/bytedance/crash/upload/j$8;->b:J

    invoke-static {v2, v3}, Lcom/bytedance/crash/runtime/p;->processTrackFiles(J)Lcom/bytedance/crash/util/m$b;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "ensure_zip"

    invoke-static {v2, v0, p1, v1}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    return v4
.end method
