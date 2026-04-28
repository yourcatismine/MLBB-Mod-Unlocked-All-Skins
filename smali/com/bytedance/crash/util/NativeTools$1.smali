.class Lcom/bytedance/crash/util/NativeTools$1;
.super Lcom/bytedance/crash/util/v$a;
.source "NativeTools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/util/NativeTools;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/util/NativeTools;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/util/NativeTools;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/util/NativeTools$1;->a:Lcom/bytedance/crash/util/NativeTools;

    invoke-direct {p0}, Lcom/bytedance/crash/util/v$a;-><init>()V

    return-void
.end method


# virtual methods
.method a()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method a(Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/util/u;->TMP_LOGERR_PATH:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/crash/util/NativeTools;->dumpLogcat(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
