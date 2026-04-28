.class public Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;
.super Lmaster/flame/danmaku/danmaku/renderer/Renderer;
.source "DanmakuRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;
    }
.end annotation


# instance fields
.field private mCacheManager:Lmaster/flame/danmaku/danmaku/model/ICacheManager;

.field private mConsumer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

.field private final mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

.field private final mDanmakusRetainer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

.field private mOnDanmakuShownListener:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;

.field private mStartTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

.field private mVerifier:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;

.field private final verifier:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;


# direct methods
.method public constructor <init>(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V
    .locals 2

    invoke-direct {p0}, Lmaster/flame/danmaku/danmaku/renderer/Renderer;-><init>()V

    new-instance v0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$1;

    invoke-direct {v0, p0}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$1;-><init>(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->verifier:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;

    new-instance v0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;-><init>(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mConsumer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    new-instance v0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->isAlignBottom()Z

    move-result p1

    invoke-direct {v0, p1}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;-><init>(Z)V

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mDanmakusRetainer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

    return-void
.end method

.method static synthetic access$0(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    return-object p0
.end method

.method static synthetic access$1(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mStartTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    return-object p0
.end method

.method static synthetic access$2(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)Lmaster/flame/danmaku/danmaku/model/ICacheManager;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mCacheManager:Lmaster/flame/danmaku/danmaku/model/ICacheManager;

    return-object p0
.end method

.method static synthetic access$3(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mDanmakusRetainer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

    return-object p0
.end method

.method static synthetic access$4(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mVerifier:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;

    return-object p0
.end method

.method static synthetic access$5(Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mOnDanmakuShownListener:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;

    return-object p0
.end method


# virtual methods
.method public alignBottom(Z)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mDanmakusRetainer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;->alignBottom(Z)V

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    invoke-virtual {p0}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->clearRetainer()V

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFilters:Lmaster/flame/danmaku/controller/DanmakuFilters;

    invoke-virtual {v0}, Lmaster/flame/danmaku/controller/DanmakuFilters;->clear()V

    return-void
.end method

.method public clearRetainer()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mDanmakusRetainer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;->clear()V

    return-void
.end method

.method public draw(Lmaster/flame/danmaku/danmaku/model/IDisplayer;Lmaster/flame/danmaku/danmaku/model/IDanmakus;JLmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;)V
    .locals 1

    iget-object v0, p5, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mStartTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mConsumer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

    iput-object p1, v0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;->disp:Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mConsumer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

    iput-object p5, p1, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;->renderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mConsumer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

    iput-wide p3, p1, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;->startRenderTime:J

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mConsumer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer$Consumer;

    invoke-interface {p2, p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V

    return-void
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mDanmakusRetainer:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer;->release()V

    iget-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFilters:Lmaster/flame/danmaku/controller/DanmakuFilters;

    invoke-virtual {v0}, Lmaster/flame/danmaku/controller/DanmakuFilters;->clear()V

    return-void
.end method

.method public removeOnDanmakuShownListener()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mOnDanmakuShownListener:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;

    return-void
.end method

.method public setCacheManager(Lmaster/flame/danmaku/danmaku/model/ICacheManager;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mCacheManager:Lmaster/flame/danmaku/danmaku/model/ICacheManager;

    return-void
.end method

.method public setOnDanmakuShownListener(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mOnDanmakuShownListener:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;

    return-void
.end method

.method public setVerifierEnabled(Z)V
    .locals 0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->verifier:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;->mVerifier:Lmaster/flame/danmaku/danmaku/renderer/android/DanmakusRetainer$Verifier;

    return-void
.end method
