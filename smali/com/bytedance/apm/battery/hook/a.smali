.class public Lcom/bytedance/apm/battery/hook/a;
.super Ljava/lang/Object;
.source "BinderHookHandler.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# static fields
.field private static final a:Ljava/lang/String; = "BinderHookHandler"


# instance fields
.field private b:Ljava/lang/Object;

.field private c:Lcom/bytedance/apm/battery/hook/d;

.field private d:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;Ljava/lang/Class;Lcom/bytedance/apm/battery/hook/d;Landroid/os/IBinder;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bytedance/apm/battery/hook/d;",
            "Landroid/os/IBinder;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/battery/hook/a;->d:Landroid/os/IBinder;

    :try_start_0
    const-string v1, "asInterface"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/os/IBinder;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {p2, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {p2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/battery/hook/a;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/bytedance/apm/battery/hook/a;->c:Lcom/bytedance/apm/battery/hook/d;

    iput-object p4, p0, Lcom/bytedance/apm/battery/hook/a;->d:Landroid/os/IBinder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/battery/hook/a;->d:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "asBinder"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/battery/hook/a;->d:Landroid/os/IBinder;

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/hook/a;->c:Lcom/bytedance/apm/battery/hook/d;

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/apm/battery/hook/d;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/bytedance/apm/battery/hook/a;->b:Ljava/lang/Object;

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public setHooked(Landroid/os/IBinder;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/hook/a;->d:Landroid/os/IBinder;

    return-void
.end method
