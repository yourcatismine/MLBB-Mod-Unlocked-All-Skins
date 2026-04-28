.class public Lcom/bytedance/apm/battery/hook/c;
.super Ljava/lang/Object;
.source "BinderProxyHookHandler.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# static fields
.field private static final f:Ljava/lang/String; = "BinderProxyHookHandler"


# instance fields
.field a:Landroid/os/IBinder;

.field b:Landroid/os/IBinder;

.field c:Lcom/bytedance/apm/battery/hook/d;

.field d:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field e:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/os/IBinder;Lcom/bytedance/apm/battery/hook/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/battery/hook/c;->a:Landroid/os/IBinder;

    iput-object p2, p0, Lcom/bytedance/apm/battery/hook/c;->c:Lcom/bytedance/apm/battery/hook/d;

    :try_start_0
    invoke-interface {p2}, Lcom/bytedance/apm/battery/hook/d;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$Stub"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/apm/battery/hook/c;->d:Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/battery/hook/c;->e:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    const-string v0, "queryLocalInterface"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Class;

    const/4 p3, 0x0

    iget-object v0, p0, Lcom/bytedance/apm/battery/hook/c;->e:Ljava/lang/Class;

    aput-object v0, p2, p3

    new-instance p3, Lcom/bytedance/apm/battery/hook/a;

    iget-object v0, p0, Lcom/bytedance/apm/battery/hook/c;->a:Landroid/os/IBinder;

    iget-object v1, p0, Lcom/bytedance/apm/battery/hook/c;->d:Ljava/lang/Class;

    iget-object v2, p0, Lcom/bytedance/apm/battery/hook/c;->c:Lcom/bytedance/apm/battery/hook/d;

    iget-object v3, p0, Lcom/bytedance/apm/battery/hook/c;->b:Landroid/os/IBinder;

    invoke-direct {p3, v0, v1, v2, v3}, Lcom/bytedance/apm/battery/hook/a;-><init>(Landroid/os/IBinder;Ljava/lang/Class;Lcom/bytedance/apm/battery/hook/d;Landroid/os/IBinder;)V

    invoke-static {p1, p2, p3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/battery/hook/c;->a:Landroid/os/IBinder;

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public setHook(Landroid/os/IBinder;)Lcom/bytedance/apm/battery/hook/c;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/hook/c;->b:Landroid/os/IBinder;

    return-object p0
.end method
