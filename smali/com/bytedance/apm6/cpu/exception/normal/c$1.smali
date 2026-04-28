.class Lcom/bytedance/apm6/cpu/exception/normal/c$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "NormalCoolDownState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/cpu/exception/normal/c;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/cpu/exception/d;

.field final synthetic b:Lcom/bytedance/apm6/cpu/exception/normal/c;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/cpu/exception/normal/c;JJLcom/bytedance/apm6/cpu/exception/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/c$1;->b:Lcom/bytedance/apm6/cpu/exception/normal/c;

    iput-object p6, p0, Lcom/bytedance/apm6/cpu/exception/normal/c$1;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/c$1;->b:Lcom/bytedance/apm6/cpu/exception/normal/c;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cool down task run, is back?: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/c$1;->b:Lcom/bytedance/apm6/cpu/exception/normal/c;

    invoke-static {v2}, Lcom/bytedance/apm6/cpu/exception/normal/c;->a(Lcom/bytedance/apm6/cpu/exception/normal/c;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/cpu/exception/normal/c;->a(Lcom/bytedance/apm6/cpu/exception/normal/c;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/c$1;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->onIdle()V

    return-void
.end method
