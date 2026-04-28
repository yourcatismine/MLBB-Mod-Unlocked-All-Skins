.class Lcom/bytedance/apm/launch/evil/c$2$1;
.super Ljava/lang/Object;
.source "LaunchLockDetector.java"

# interfaces
.implements Lcom/bytedance/apm/trace/f$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/launch/evil/c$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/launch/evil/c$2;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/launch/evil/c$2;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/launch/evil/c$2$1;->a:Lcom/bytedance/apm/launch/evil/c$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lockTime(J)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "lock time in one min: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/launch/b;->logD(Ljava/lang/String;)V

    return-void
.end method
