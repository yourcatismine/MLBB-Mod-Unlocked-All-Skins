.class Lcom/bytedance/crash/runtime/ConfigManager$2;
.super Lcom/bytedance/crash/runtime/config/b;
.source "ConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/runtime/ConfigManager;->isCrashIgnored(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/crash/runtime/ConfigManager;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/ConfigManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager$2;->b:Lcom/bytedance/crash/runtime/ConfigManager;

    iput-object p2, p0, Lcom/bytedance/crash/runtime/ConfigManager$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/config/b;-><init>()V

    return-void
.end method


# virtual methods
.method public getJavaInfo(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const-string v0, "md5"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager$2;->a:Ljava/lang/String;

    return-object p1

    :cond_0
    invoke-super {p0, p1}, Lcom/bytedance/crash/runtime/config/b;->getJavaInfo(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
