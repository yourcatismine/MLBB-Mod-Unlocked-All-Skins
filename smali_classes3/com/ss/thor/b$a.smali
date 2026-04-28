.class Lcom/ss/thor/b$a;
.super Landroid/os/Handler;
.source "Thor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/thor/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    invoke-static {}, Lcom/ss/thor/b;->a()Lcom/ss/thor/c;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    const/4 v1, 0x1

    const-wide/16 v2, -0x1

    const/high16 v4, -0x40800000    # -1.0f

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/ss/thor/b;->a()Lcom/ss/thor/c;

    move-result-object v1

    invoke-static {p1}, Lcom/ss/thor/d;->getGalvanicNow(Landroid/content/Context;)F

    move-result v2

    invoke-static {p1}, Lcom/ss/thor/d;->getVoltage(Landroid/content/Context;)F

    move-result v3

    invoke-static {p1}, Lcom/ss/thor/d;->getCapacity(Landroid/content/Context;)J

    move-result-wide v4

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/ss/thor/c;->onUpdate(FFJ)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/ss/thor/b;->a()Lcom/ss/thor/c;

    move-result-object v1

    invoke-static {p1}, Lcom/ss/thor/d;->getGalvanicNow(Landroid/content/Context;)F

    move-result v4

    invoke-static {p1}, Lcom/ss/thor/d;->getVoltage(Landroid/content/Context;)F

    move-result v5

    invoke-interface {v1, v4, v5, v2, v3}, Lcom/ss/thor/c;->onUpdate(FFJ)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/ss/thor/b;->a()Lcom/ss/thor/c;

    move-result-object v1

    invoke-static {p1}, Lcom/ss/thor/d;->getCapacity(Landroid/content/Context;)J

    move-result-wide v2

    invoke-interface {v1, v4, v4, v2, v3}, Lcom/ss/thor/c;->onUpdate(FFJ)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/ss/thor/b;->a()Lcom/ss/thor/c;

    move-result-object v1

    invoke-static {p1}, Lcom/ss/thor/d;->getVoltage(Landroid/content/Context;)F

    move-result v5

    invoke-interface {v1, v4, v5, v2, v3}, Lcom/ss/thor/c;->onUpdate(FFJ)V

    goto :goto_0

    :cond_5
    invoke-static {}, Lcom/ss/thor/b;->a()Lcom/ss/thor/c;

    move-result-object v1

    invoke-static {p1}, Lcom/ss/thor/d;->getGalvanicNow(Landroid/content/Context;)F

    move-result v5

    invoke-interface {v1, v5, v4, v2, v3}, Lcom/ss/thor/c;->onUpdate(FFJ)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/ss/thor/b$a;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-static {}, Lcom/ss/thor/b;->b()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/ss/thor/b$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method
