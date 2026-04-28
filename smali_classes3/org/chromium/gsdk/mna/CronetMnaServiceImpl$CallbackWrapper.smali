.class Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;
.super Ljava/lang/Object;
.source "CronetMnaServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CallbackWrapper"
.end annotation


# instance fields
.field private final mCronetStartCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

.field private final mOuterCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;


# direct methods
.method constructor <init>(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper$1;

    invoke-direct {v0, p0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper$1;-><init>(Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;)V

    iput-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->mCronetStartCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

    iput-object p1, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->mOuterCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;

    return-void
.end method

.method static synthetic access$000(Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;
    .locals 0

    iget-object p0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->mOuterCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;

    return-object p0
.end method


# virtual methods
.method GetNativeCallback()Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;
    .locals 1

    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->mCronetStartCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

    return-object v0
.end method
