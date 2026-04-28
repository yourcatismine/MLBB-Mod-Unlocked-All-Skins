.class Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$Holder;
.super Ljava/lang/Object;
.source "BuildInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static sInstance:Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;-><init>(Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$1;)V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$Holder;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/base/BuildInfo$Holder;->sInstance:Lcom/ttnet/gsdk/org/chromium/base/BuildInfo;

    return-object v0
.end method
