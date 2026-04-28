.class Lcom/moba/unityplugin/AndroidUtile$14;
.super Ljava/lang/Object;
.source "AndroidUtile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/AndroidUtile;->getTotalCpuRate()F
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$CpuRate:[F


# direct methods
.method constructor <init>([F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/AndroidUtile$14;->val$CpuRate:[F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->-$$Nest$smgetTotalCpuTime()J

    move-result-wide v0

    long-to-float v0, v0

    sget-object v1, Lcom/moba/unityplugin/AndroidUtile;->sStatus:Lcom/moba/unityplugin/AndroidUtile$Status;

    iget-wide v1, v1, Lcom/moba/unityplugin/AndroidUtile$Status;->idletime:J

    long-to-float v1, v1

    sub-float v1, v0, v1

    :try_start_0
    sget-object v2, Lcom/moba/unityplugin/AndroidUtile;->testThread:Ljava/lang/Thread;

    const-wide/16 v2, 0x168

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getTotalCpuRate, Exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MobaGame-AndroidUtile"

    invoke-static {v3, v2}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->-$$Nest$smgetTotalCpuTime()J

    move-result-wide v2

    long-to-float v2, v2

    sget-object v3, Lcom/moba/unityplugin/AndroidUtile;->sStatus:Lcom/moba/unityplugin/AndroidUtile$Status;

    iget-wide v3, v3, Lcom/moba/unityplugin/AndroidUtile$Status;->idletime:J

    long-to-float v3, v3

    sub-float v3, v2, v3

    const/high16 v4, 0x42c80000    # 100.0f

    sub-float/2addr v3, v1

    mul-float v3, v3, v4

    sub-float/2addr v2, v0

    div-float/2addr v3, v2

    iget-object v0, p0, Lcom/moba/unityplugin/AndroidUtile$14;->val$CpuRate:[F

    const/4 v1, 0x0

    aput v3, v0, v1

    return-void
.end method
