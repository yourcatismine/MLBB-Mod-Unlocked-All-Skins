.class Lcom/bytedance/apm6/cpu/exception/normal/c;
.super Lcom/bytedance/apm6/cpu/exception/a;
.source "NormalCoolDownState.java"


# static fields
.field private static final c:J = 0x1d4c0L

.field private static final d:J = 0x124f80L


# instance fields
.field private e:Lcom/bytedance/apm6/util/timetask/a;

.field private volatile f:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 8

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->f:Z

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/c$1;

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/c;->a()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/apm6/cpu/exception/normal/c$1;-><init>(Lcom/bytedance/apm6/cpu/exception/normal/c;JJLcom/bytedance/apm6/cpu/exception/d;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->e:Lcom/bytedance/apm6/util/timetask/a;

    return-void
.end method

.method private a()J
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->f:Z

    if-eqz v0, :cond_0

    const-wide/32 v0, 0x124f80

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x1d4c0

    :goto_0
    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/exception/normal/c;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/bytedance/apm6/cpu/exception/normal/c;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/exception/normal/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->f:Z

    return p0
.end method


# virtual methods
.method public onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/bytedance/apm6/cpu/exception/a;->onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public onLifeCycleChange(Z)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;->onLifeCycleChange(Z)V

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->f:Z

    return-void
.end method

.method public onStopDetect()V
    .locals 2

    invoke-super {p0}, Lcom/bytedance/apm6/cpu/exception/a;->onStopDetect()V

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/c;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public provideType()Lcom/bytedance/apm6/cpu/exception/h;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/h;->COOL_DOWN:Lcom/bytedance/apm6/cpu/exception/h;

    return-object v0
.end method
