.class Lcom/bytedance/gameprotect/g;
.super Lcom/bytedance/gameprotect/b;
.source ""


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/gameprotect/UserConfig;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/gameprotect/b;-><init>(Landroid/content/Context;Lcom/bytedance/gameprotect/UserConfig;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/gameprotect/q;->a(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/bytedance/gameprotect/m;->a(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/bytedance/gameprotect/j;->a(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/bytedance/gameprotect/i;->a(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/bytedance/gameprotect/a;->a(Landroid/content/Context;)V

    return-void
.end method

.method public a(Lcom/bytedance/gameprotect/UserConfig;)V
    .locals 9

    iget-object v0, p1, Lcom/bytedance/gameprotect/UserConfig;->appId:Ljava/lang/String;

    iget-object v1, p1, Lcom/bytedance/gameprotect/UserConfig;->productFlavor:Ljava/lang/String;

    iget v2, p1, Lcom/bytedance/gameprotect/UserConfig;->region:I

    iget-boolean v3, p1, Lcom/bytedance/gameprotect/UserConfig;->isSandbox:Z

    iget-boolean v4, p1, Lcom/bytedance/gameprotect/UserConfig;->usePacketChannel:Z

    invoke-static {}, Ltt/g/p/f/n/n;->a()Ltt/g/p/f/n/n;

    move-result-object v5

    iget-object v6, p1, Lcom/bytedance/gameprotect/UserConfig;->appContext:Landroid/content/Context;

    iget-object p1, p1, Lcom/bytedance/gameprotect/UserConfig;->appId:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Ltt/g/p/f/n/n;->a(Landroid/content/Context;J)V

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(Ljava/lang/String;Ljava/lang/String;IZZZ)V

    return-void
.end method
