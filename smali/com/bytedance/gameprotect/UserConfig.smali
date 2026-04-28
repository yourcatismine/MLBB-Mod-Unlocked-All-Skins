.class public Lcom/bytedance/gameprotect/UserConfig;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gameprotect/UserConfig$Builder;
    }
.end annotation


# static fields
.field public static final GP_NATIVE_TYPE_AAR:Ljava/lang/String; = "AAR"

.field public static final GP_NATIVE_TYPE_BUNDLE:Ljava/lang/String; = "BUNDLE"


# instance fields
.field public final appContext:Landroid/content/Context;

.field public final appId:Ljava/lang/String;

.field public final gpLoadType:Ljava/lang/String;

.field public final isSandbox:Z

.field public final productFlavor:Ljava/lang/String;

.field public final region:I

.field public final usePacketChannel:Z


# direct methods
.method private constructor <init>(Lcom/bytedance/gameprotect/UserConfig$Builder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$000(Lcom/bytedance/gameprotect/UserConfig$Builder;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/gameprotect/UserConfig;->appContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$100(Lcom/bytedance/gameprotect/UserConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/gameprotect/UserConfig;->appId:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$200(Lcom/bytedance/gameprotect/UserConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/gameprotect/UserConfig;->region:I

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$300(Lcom/bytedance/gameprotect/UserConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/UserConfig;->isSandbox:Z

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$400(Lcom/bytedance/gameprotect/UserConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/UserConfig;->usePacketChannel:Z

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$500(Lcom/bytedance/gameprotect/UserConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/gameprotect/UserConfig;->productFlavor:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/gameprotect/UserConfig$Builder;->access$600(Lcom/bytedance/gameprotect/UserConfig$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/gameprotect/UserConfig;->gpLoadType:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/gameprotect/UserConfig$Builder;Lcom/bytedance/gameprotect/UserConfig$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/UserConfig;-><init>(Lcom/bytedance/gameprotect/UserConfig$Builder;)V

    return-void
.end method
