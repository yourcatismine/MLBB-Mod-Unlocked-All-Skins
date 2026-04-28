.class public interface abstract Lcom/vk/api/sdk/VKApiProgressListener;
.super Ljava/lang/Object;
.source "VKApiProgressListener.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vk/api/sdk/VKApiProgressListener$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008f\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H&\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/vk/api/sdk/VKApiProgressListener;",
        "",
        "onProgress",
        "",
        "progressValue",
        "",
        "progressMaxValue",
        "Companion",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/vk/api/sdk/VKApiProgressListener$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/vk/api/sdk/VKApiProgressListener$Companion;->$$INSTANCE:Lcom/vk/api/sdk/VKApiProgressListener$Companion;

    sput-object v0, Lcom/vk/api/sdk/VKApiProgressListener;->Companion:Lcom/vk/api/sdk/VKApiProgressListener$Companion;

    return-void
.end method


# virtual methods
.method public abstract onProgress(II)V
.end method
