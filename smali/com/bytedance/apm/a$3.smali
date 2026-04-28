.class Lcom/bytedance/apm/a$3;
.super Ljava/lang/Object;
.source "Apm.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/a;->start(Lcom/bytedance/apm/config/e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/a$3;->a:Lcom/bytedance/apm/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "Apm#start"

    const-string v1, "Apm start"

    invoke-static {v0, v1}, Lcom/bytedance/apm/b;->storeLogBypass(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
