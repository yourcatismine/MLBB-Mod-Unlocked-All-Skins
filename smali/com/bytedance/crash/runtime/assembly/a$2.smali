.class Lcom/bytedance/crash/runtime/assembly/a$2;
.super Ljava/lang/Object;
.source "ActivityDataManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;JLjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:J

.field final synthetic d:I

.field final synthetic e:Lcom/bytedance/crash/runtime/assembly/a;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;Ljava/lang/String;JI)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->e:Lcom/bytedance/crash/runtime/assembly/a;

    iput-object p2, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->b:Ljava/lang/String;

    iput-wide p4, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->c:J

    iput p6, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->e:Lcom/bytedance/crash/runtime/assembly/a;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->b:Ljava/lang/String;

    iget-wide v3, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->c:J

    invoke-static {v0, v1, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;Ljava/lang/String;J)Lcom/bytedance/crash/runtime/assembly/a$a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->b:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/crash/runtime/assembly/a$a;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/crash/runtime/assembly/a$a;->a:Ljava/lang/String;

    iget-wide v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->c:J

    iput-wide v1, v0, Lcom/bytedance/crash/runtime/assembly/a$a;->c:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->d:I

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/crash/runtime/assembly/a$2;->c:J

    const-string v3, "activityLifeCycle"

    invoke-static {v3, v0, v1, v2}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method
