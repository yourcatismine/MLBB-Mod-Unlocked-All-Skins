.class public final Lcom/bytedance/gameprotect/UserConfig$Builder;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/gameprotect/UserConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final BRANCH_CHINA:I = 0x0

.field private static final BRANCH_OTHER:I = 0x1

.field private static final UNSPECIFIED_FLAVOR:Ljava/lang/String; = "unspecified"


# instance fields
.field private final mAppContext:Landroid/content/Context;

.field private final mAppId:Ljava/lang/String;

.field private mIsSandbox:Z

.field private mProductFlavor:Ljava/lang/String;

.field private mRegion:I

.field private mUsePacketChannel:Z

.field private mgpLoadType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mAppContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mAppId:Ljava/lang/String;

    const/4 p1, 0x2

    iput p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mRegion:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mIsSandbox:Z

    iput-boolean p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mUsePacketChannel:Z

    const-string p1, "g_sdk"

    iput-object p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mProductFlavor:Ljava/lang/String;

    const-string p1, "AAR"

    iput-object p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mgpLoadType:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/gameprotect/UserConfig$Builder;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mAppContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lcom/bytedance/gameprotect/UserConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mAppId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/bytedance/gameprotect/UserConfig$Builder;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mRegion:I

    return p0
.end method

.method static synthetic access$300(Lcom/bytedance/gameprotect/UserConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mIsSandbox:Z

    return p0
.end method

.method static synthetic access$400(Lcom/bytedance/gameprotect/UserConfig$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mUsePacketChannel:Z

    return p0
.end method

.method static synthetic access$500(Lcom/bytedance/gameprotect/UserConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mProductFlavor:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/bytedance/gameprotect/UserConfig$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mgpLoadType:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/bytedance/gameprotect/UserConfig;
    .locals 2

    new-instance v0, Lcom/bytedance/gameprotect/UserConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/gameprotect/UserConfig;-><init>(Lcom/bytedance/gameprotect/UserConfig$Builder;Lcom/bytedance/gameprotect/UserConfig$a;)V

    return-object v0
.end method

.method public setRegion(I)Lcom/bytedance/gameprotect/UserConfig$Builder;
    .locals 0

    iput p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mRegion:I

    return-object p0
.end method

.method public setSandbox(Z)Lcom/bytedance/gameprotect/UserConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mIsSandbox:Z

    return-object p0
.end method

.method public setgpNativeType(Ljava/lang/String;)Lcom/bytedance/gameprotect/UserConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/gameprotect/UserConfig$Builder;->mgpLoadType:Ljava/lang/String;

    return-object p0
.end method
