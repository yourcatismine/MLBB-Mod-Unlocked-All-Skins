.class public abstract Lcom/bytedance/gameprotect/b;
.super Ljava/lang/Thread;
.source ""


# instance fields
.field protected final a:Lcom/bytedance/gameprotect/UserConfig;

.field protected final b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/gameprotect/UserConfig;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/gameprotect/b;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/bytedance/gameprotect/b;->a:Lcom/bytedance/gameprotect/UserConfig;

    invoke-virtual {p0, p2}, Lcom/bytedance/gameprotect/b;->a(Lcom/bytedance/gameprotect/UserConfig;)V

    invoke-virtual {p0, p1}, Lcom/bytedance/gameprotect/b;->a(Landroid/content/Context;)V

    return-void
.end method

.method static b()V
    .locals 0

    invoke-static {}, Lcom/bytedance/gameprotect/AppLifecycleListener;->a()V

    return-void
.end method

.method static c()V
    .locals 1

    new-instance v0, Lcom/bytedance/gameprotect/b$a;

    invoke-direct {v0}, Lcom/bytedance/gameprotect/b$a;-><init>()V

    invoke-static {v0}, Lcom/bytedance/gameprotect/j;->a(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public abstract a(Landroid/content/Context;)V
.end method

.method public abstract a(Lcom/bytedance/gameprotect/UserConfig;)V
.end method

.method public run()V
    .locals 1

    invoke-static {}, Lcom/bytedance/gameprotect/b;->b()V

    invoke-static {}, Lcom/bytedance/gameprotect/b;->c()V

    invoke-virtual {p0}, Lcom/bytedance/gameprotect/b;->a()V

    iget-object v0, p0, Lcom/bytedance/gameprotect/b;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/gameprotect/o;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/gameprotect/IlIlllIiI;->a()V

    return-void
.end method
