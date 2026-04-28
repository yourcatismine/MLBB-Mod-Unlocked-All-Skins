.class Lcom/bytedance/apm6/cpu/exception/normal/g;
.super Lcom/bytedance/apm6/cpu/exception/normal/a;
.source "NormalProcessDoubleDetectState.java"


# static fields
.field private static final d:J = 0x1388L

.field private static final e:J = 0x493e0L

.field private static final f:I = 0x2


# instance fields
.field private g:I


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/exception/normal/a;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    return-void
.end method


# virtual methods
.method protected a()J
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->c:Z

    if-eqz v0, :cond_0

    const-wide/32 v0, 0x493e0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1388

    :goto_0
    return-wide v0
.end method

.method protected a(Z)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "over time: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " max over time: 2"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm6/cpu/exception/normal/g;->a(Ljava/lang/String;)V

    iget p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    const/4 v2, 0x2

    if-lt p1, v2, :cond_0

    iput v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/d;->onThreadDetect()V

    return v0

    :cond_0
    return v1

    :cond_1
    iput v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V

    return v0
.end method

.method protected b()Z
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V

    const/4 v0, 0x1

    return v0
.end method

.method public onLifeCycleChange(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/g;->g:I

    :cond_0
    invoke-super {p0, p1}, Lcom/bytedance/apm6/cpu/exception/normal/a;->onLifeCycleChange(Z)V

    return-void
.end method

.method public provideType()Lcom/bytedance/apm6/cpu/exception/h;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/h;->PROCESS_DOUBLE_DETECT:Lcom/bytedance/apm6/cpu/exception/h;

    return-object v0
.end method
