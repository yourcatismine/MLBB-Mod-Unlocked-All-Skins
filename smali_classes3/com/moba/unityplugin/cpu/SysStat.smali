.class public Lcom/moba/unityplugin/cpu/SysStat;
.super Ljava/lang/Object;
.source "SysStat.java"


# instance fields
.field private cpu:Lcom/moba/unityplugin/cpu/Stat;

.field private cpuNs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/cpu/Stat;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCpu()Lcom/moba/unityplugin/cpu/Stat;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/cpu/SysStat;->cpu:Lcom/moba/unityplugin/cpu/Stat;

    return-object v0
.end method

.method public getCpuNs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/cpu/Stat;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/unityplugin/cpu/SysStat;->cpuNs:Ljava/util/List;

    return-object v0
.end method

.method public setCpu(Lcom/moba/unityplugin/cpu/Stat;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/cpu/SysStat;->cpu:Lcom/moba/unityplugin/cpu/Stat;

    return-void
.end method

.method public setCpuNs(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/cpu/Stat;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/cpu/SysStat;->cpuNs:Ljava/util/List;

    return-void
.end method
