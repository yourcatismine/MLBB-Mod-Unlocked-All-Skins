.class public Lcom/bytedance/gameprotect/AppLifecycleListener;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroidx/lifecycle/LifecycleObserver;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()V
    .locals 1

    new-instance v0, Lcom/bytedance/gameprotect/AppLifecycleListener$a;

    invoke-direct {v0}, Lcom/bytedance/gameprotect/AppLifecycleListener$a;-><init>()V

    invoke-static {v0}, Lcom/bytedance/gameprotect/j;->a(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onMoveToBackground()V
    .locals 1
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(I)V

    return-void
.end method

.method public onMoveToForeground()V
    .locals 1
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(I)V

    return-void
.end method
