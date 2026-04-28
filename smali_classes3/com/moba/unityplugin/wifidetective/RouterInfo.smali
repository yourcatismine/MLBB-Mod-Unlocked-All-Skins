.class public Lcom/moba/unityplugin/wifidetective/RouterInfo;
.super Ljava/lang/Object;
.source "RouterInfo.java"


# instance fields
.field public mChannel:I

.field public mFrequence:I

.field public mMac:Ljava/lang/String;

.field public mSecurity:Ljava/lang/String;

.field public mSsid:Ljava/lang/String;

.field public mStrength:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/RouterInfo;->mSsid:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/RouterInfo;->mMac:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/RouterInfo;->mSecurity:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/wifidetective/RouterInfo;->mFrequence:I

    iput v0, p0, Lcom/moba/unityplugin/wifidetective/RouterInfo;->mChannel:I

    iput v0, p0, Lcom/moba/unityplugin/wifidetective/RouterInfo;->mStrength:I

    return-void
.end method
