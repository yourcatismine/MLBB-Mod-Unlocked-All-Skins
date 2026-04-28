.class public Lcom/bytedance/apm/doctor/c;
.super Ljava/lang/Object;
.source "DoctorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/doctor/c$a;,
        Lcom/bytedance/apm/doctor/c$b;
    }
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm/doctor/c$a;",
            ">;"
        }
    .end annotation
.end field

.field private c:Z

.field private d:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "doctor"

    iput-object v0, p0, Lcom/bytedance/apm/doctor/c;->a:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/doctor/c;->b:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/doctor/c;->d:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/doctor/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/doctor/c;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/doctor/c;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/doctor/c$b;->a()Lcom/bytedance/apm/doctor/c;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public isEncrypt()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/doctor/c;->c:Z

    return v0
.end method

.method public isEncryptSet()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/doctor/c;->d:Z

    return v0
.end method

.method public onDataEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/doctor/c;->b:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/bytedance/apm/doctor/c;->b:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, Lcom/bytedance/monitor/util/thread/a;->getInstance()Lcom/bytedance/monitor/util/thread/a;

    move-result-object v1

    new-instance v2, Lcom/bytedance/apm/doctor/c$2;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/bytedance/apm/doctor/c$2;-><init>(Lcom/bytedance/apm/doctor/c;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/util/thread/a;->post(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/doctor/c;->b:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/bytedance/apm/doctor/c;->b:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, Lcom/bytedance/monitor/util/thread/a;->getInstance()Lcom/bytedance/monitor/util/thread/a;

    move-result-object v1

    new-instance v2, Lcom/bytedance/apm/doctor/c$1;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/bytedance/apm/doctor/c$1;-><init>(Lcom/bytedance/apm/doctor/c;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/monitor/util/thread/a;->post(Lcom/bytedance/monitor/util/thread/e;)V

    return-void
.end method

.method public registerApmListener(Lcom/bytedance/apm/doctor/c$a;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/doctor/c;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setEncrypt(Z)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/doctor/c;->d:Z

    iput-boolean p1, p0, Lcom/bytedance/apm/doctor/c;->c:Z

    return-void
.end method
