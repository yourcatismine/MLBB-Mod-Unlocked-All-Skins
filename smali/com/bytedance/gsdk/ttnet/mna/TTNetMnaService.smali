.class public Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;
.super Ljava/lang/Object;
.source "TTNetMnaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService$SingletonInstance;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final CRONET_MNA_SERVICE_IMPL_CLASS:Ljava/lang/String; = "org.chromium.gsdk.mna.CronetMnaServiceImpl"

.field public static final TAG:Ljava/lang/String; = "TTNetMnaService"


# instance fields
.field private mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;
    .locals 1

    invoke-static {}, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService$SingletonInstance;->access$100()Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;

    move-result-object v0

    return-object v0
.end method

.method private tryResolveCronetMnaServiceImpl()Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    const-string v0, "org.chromium.gsdk.mna.CronetMnaServiceImpl"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    move-object v2, v0

    check-cast v2, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    iput-object v0, p0, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method


# virtual methods
.method public isEnabled()Z
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->tryResolveCronetMnaServiceImpl()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    invoke-interface {v0}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;->isEnabled()Z

    move-result v0

    return v0
.end method

.method public start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JI",
            "Ljava/lang/String;",
            "Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;",
            ")V"
        }
    .end annotation

    move-object/from16 v8, p8

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->tryResolveCronetMnaServiceImpl()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "Mna Not available."

    invoke-interface {v8, v1, v0}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;->onFinished(ZLjava/lang/String;)V

    return-void

    :cond_0
    if-lez p1, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p3, :cond_2

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v2, 0x0

    cmp-long v0, p4, v2

    if-lez v0, :cond_2

    if-lez p6, :cond_2

    invoke-static/range {p7 .. p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v9, p0

    iget-object v0, v9, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-interface/range {v0 .. v8}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;->start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V

    return-void

    :cond_2
    :goto_0
    move-object v9, p0

    const-string v0, "Params Error."

    invoke-interface {v8, v1, v0}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;->onFinished(ZLjava/lang/String;)V

    return-void
.end method

.method public stop(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->tryResolveCronetMnaServiceImpl()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "Mna Not available."

    invoke-interface {p1, v0, v1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;->onFinished(ZLjava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mna/TTNetMnaService;->mMnaService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;

    invoke-interface {v0, p1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;->stop(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V

    return-void
.end method
