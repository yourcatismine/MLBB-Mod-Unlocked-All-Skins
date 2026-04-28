.class public Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;
.super Ljava/lang/Object;
.source "BatteryEnergyCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/battery/BatteryEnergyCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field a:F

.field b:J

.field c:J

.field d:J

.field e:Ljava/lang/StringBuilder;

.field final synthetic f:Lcom/bytedance/apm/battery/BatteryEnergyCollector;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->f:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->e:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method a()F
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->a:F

    return v0
.end method

.method a(F)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->a:F

    return-void
.end method

.method a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->b:J

    return-void
.end method

.method a(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->e:Ljava/lang/StringBuilder;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->e:Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    return-void
.end method

.method b()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->b:J

    return-wide v0
.end method

.method b(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->c:J

    return-void
.end method

.method c()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->c:J

    return-wide v0
.end method

.method d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentCapacity()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->d:J

    return-wide v0
.end method

.method public setCurrentCapacity(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->d:J

    return-void
.end method
