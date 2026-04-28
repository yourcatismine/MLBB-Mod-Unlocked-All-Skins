.class public final Lcom/tiktok/open/sdk/share/ShareResponseKt;
.super Ljava/lang/Object;
.source "ShareResponse.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u000c\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u00a8\u0006\u0003"
    }
    d2 = {
        "toShareResponse",
        "Lcom/tiktok/open/sdk/share/ShareResponse;",
        "Landroid/os/Bundle;",
        "tiktok-open-sdk-share_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final toShareResponse(Landroid/os/Bundle;)Lcom/tiktok/open/sdk/share/ShareResponse;
    .locals 7

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "_aweme_open_sdk_params_state"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "_aweme_open_sdk_params_sub_error_code"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "_aweme_open_sdk_params_error_code"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v1, "_aweme_open_sdk_params_error_msg"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "_bytedance_params_extra"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    new-instance p0, Lcom/tiktok/open/sdk/share/ShareResponse;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/tiktok/open/sdk/share/ShareResponse;-><init>(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/String;Landroid/os/Bundle;)V

    return-object p0
.end method
