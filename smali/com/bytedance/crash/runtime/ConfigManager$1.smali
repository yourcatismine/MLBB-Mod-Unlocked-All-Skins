.class Lcom/bytedance/crash/runtime/ConfigManager$1;
.super Ljava/lang/Object;
.source "ConfigManager.java"

# interfaces
.implements Lcom/bytedance/crash/IEncrypt;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/runtime/ConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/runtime/ConfigManager;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/ConfigManager;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager$1;->a:Lcom/bytedance/crash/runtime/ConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public encrypt([B)[B
    .locals 0

    invoke-static {p1}, Lcom/bytedance/crash/util/j;->encrypt([B)[B

    move-result-object p1

    return-object p1
.end method
