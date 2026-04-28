.class Lcom/bytedance/apm/config/e$a$1;
.super Ljava/lang/Object;
.source "ApmStartConfig.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/config/e$a;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/config/e$a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/config/e$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/e$a$1;->a:Lcom/bytedance/apm/config/e$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public encrypt([B)[B
    .locals 1

    array-length v0, p1

    invoke-static {p1, v0}, Lcom/bytedance/frameworks/core/encrypt/c;->encrypt([BI)[B

    move-result-object p1

    return-object p1
.end method
