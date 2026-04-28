.class Lcom/bytedance/apm6/cpu/exception/normal/f;
.super Lcom/bytedance/apm6/cpu/exception/normal/a;
.source "NormalProcessDetectState.java"


# static fields
.field private static final d:J = 0x7530L

.field private static final e:J = 0x927c0L


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/exception/normal/a;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    return-void
.end method


# virtual methods
.method protected a()J
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/f;->c:Z

    if-eqz v0, :cond_0

    const-wide/32 v0, 0x927c0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x7530

    :goto_0
    return-wide v0
.end method

.method protected a(Z)Z
    .locals 1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/c;->getInstance()Lcom/bytedance/apm6/cpu/exception/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/c;->getExceptionFilter()Lcom/bytedance/apm6/cpu/a$b;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/apm6/cpu/a$b;->needFilter()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/f;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDoubleDetect()V

    :cond_1
    return p1
.end method

.method protected b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public provideType()Lcom/bytedance/apm6/cpu/exception/h;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/h;->PROCESS_DETECT:Lcom/bytedance/apm6/cpu/exception/h;

    return-object v0
.end method
