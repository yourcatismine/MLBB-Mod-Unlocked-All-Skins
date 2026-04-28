.class public final Lcom/tiktok/open/sdk/share/ShareRequest;
.super Lcom/tiktok/open/sdk/core/model/Base$Request;
.source "ShareRequest.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001BS\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u0012\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\u0002\u0010\u000fJ\t\u0010\'\u001a\u00020\u0003H\u00c6\u0003J\t\u0010(\u001a\u00020\u0005H\u00c6\u0003J\t\u0010)\u001a\u00020\u0007H\u00c6\u0003J\t\u0010*\u001a\u00020\u0003H\u00c6\u0003J\t\u0010+\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010-\u001a\u0004\u0018\u00010\u000cH\u00c6\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u000eH\u00c6\u0003J_\u0010/\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000eH\u00c6\u0001J\t\u00100\u001a\u00020 H\u00d6\u0001J\u0013\u00101\u001a\u0002022\u0008\u00103\u001a\u0004\u0018\u000104H\u00d6\u0003J\t\u00105\u001a\u00020 H\u00d6\u0001J\u0008\u00106\u001a\u00020\u000eH\u0016J\t\u00107\u001a\u00020\u0003H\u00d6\u0001J\u0008\u00108\u001a\u000202H\u0016J\u0019\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020<2\u0006\u0010=\u001a\u00020 H\u00d6\u0001R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u001c\u0010\n\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0013\"\u0004\u0008\u001d\u0010\u001eR \u0010\u001f\u001a\u00020 X\u0096\u000e\u00a2\u0006\u0014\n\u0000\u0012\u0004\u0008!\u0010\"\u001a\u0004\u0008#\u0010$\"\u0004\u0008%\u0010&\u00a8\u0006>"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/share/ShareRequest;",
        "Lcom/tiktok/open/sdk/core/model/Base$Request;",
        "clientKey",
        "",
        "mediaContent",
        "Lcom/tiktok/open/sdk/share/model/MediaContent;",
        "shareFormat",
        "Lcom/tiktok/open/sdk/share/Format;",
        "packageName",
        "resultActivityFullPath",
        "state",
        "betaFeatures",
        "Lcom/tiktok/open/sdk/share/model/BetaFeatures;",
        "extras",
        "Landroid/os/Bundle;",
        "(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)V",
        "getBetaFeatures",
        "()Lcom/tiktok/open/sdk/share/model/BetaFeatures;",
        "getClientKey",
        "()Ljava/lang/String;",
        "getExtras",
        "()Landroid/os/Bundle;",
        "getMediaContent",
        "()Lcom/tiktok/open/sdk/share/model/MediaContent;",
        "getPackageName",
        "getResultActivityFullPath",
        "getShareFormat",
        "()Lcom/tiktok/open/sdk/share/Format;",
        "getState",
        "setState",
        "(Ljava/lang/String;)V",
        "type",
        "",
        "getType$annotations",
        "()V",
        "getType",
        "()I",
        "setType",
        "(I)V",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "describeContents",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "toBundle",
        "toString",
        "validate",
        "writeToParcel",
        "",
        "parcel",
        "Landroid/os/Parcel;",
        "flags",
        "tiktok-open-sdk-share_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/tiktok/open/sdk/share/ShareRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

.field private final clientKey:Ljava/lang/String;

.field private final extras:Landroid/os/Bundle;

.field private final mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

.field private final packageName:Ljava/lang/String;

.field private final resultActivityFullPath:Ljava/lang/String;

.field private final shareFormat:Lcom/tiktok/open/sdk/share/Format;

.field private state:Ljava/lang/String;

.field private type:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tiktok/open/sdk/share/ShareRequest$Creator;

    invoke-direct {v0}, Lcom/tiktok/open/sdk/share/ShareRequest$Creator;-><init>()V

    check-cast v0, Landroid/os/Parcelable$Creator;

    sput-object v0, Lcom/tiktok/open/sdk/share/ShareRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "clientKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaContent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "shareFormat"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resultActivityFullPath"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/tiktok/open/sdk/core/model/Base$Request;-><init>()V

    iput-object p1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    iput-object p3, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    iput-object p4, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    iput-object p5, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    iput-object p6, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    iput-object p7, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    iput-object p8, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    const/4 p1, 0x3

    iput p1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->type:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 11

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    sget-object v1, Lcom/tiktok/open/sdk/share/Format;->DEFAULT:Lcom/tiktok/open/sdk/share/Format;

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object v5, p3

    :goto_0
    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v8, v2

    goto :goto_1

    :cond_1
    move-object/from16 v8, p6

    :goto_1
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_2

    move-object v9, v2

    goto :goto_2

    :cond_2
    move-object/from16 v9, p7

    :goto_2
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_3

    move-object v10, v2

    goto :goto_3

    :cond_3
    move-object/from16 v10, p8

    :goto_3
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v2 .. v10}, Lcom/tiktok/open/sdk/share/ShareRequest;-><init>(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/tiktok/open/sdk/share/ShareRequest;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;ILjava/lang/Object;)Lcom/tiktok/open/sdk/share/ShareRequest;
    .locals 9

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    goto :goto_7

    :cond_7
    move-object/from16 v1, p8

    :goto_7
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v1

    invoke-virtual/range {p0 .. p8}, Lcom/tiktok/open/sdk/share/ShareRequest;->copy(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)Lcom/tiktok/open/sdk/share/ShareRequest;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getType$annotations()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Lcom/tiktok/open/sdk/share/model/MediaContent;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    return-object v0
.end method

.method public final component3()Lcom/tiktok/open/sdk/share/Format;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Lcom/tiktok/open/sdk/share/model/BetaFeatures;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    return-object v0
.end method

.method public final component8()Landroid/os/Bundle;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)Lcom/tiktok/open/sdk/share/ShareRequest;
    .locals 10

    const-string v0, "clientKey"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaContent"

    move-object v3, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "shareFormat"

    move-object v4, p3

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    move-object v5, p4

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resultActivityFullPath"

    move-object v6, p5

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/tiktok/open/sdk/share/ShareRequest;

    move-object v1, v0

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/tiktok/open/sdk/share/ShareRequest;-><init>(Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/MediaContent;Lcom/tiktok/open/sdk/share/Format;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tiktok/open/sdk/share/model/BetaFeatures;Landroid/os/Bundle;)V

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/tiktok/open/sdk/share/ShareRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/tiktok/open/sdk/share/ShareRequest;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    iget-object p1, p1, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getBetaFeatures()Lcom/tiktok/open/sdk/share/model/BetaFeatures;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    return-object v0
.end method

.method public final getClientKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getExtras()Landroid/os/Bundle;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    return-object v0
.end method

.method public final getMediaContent()Lcom/tiktok/open/sdk/share/model/MediaContent;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    return-object v0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public final getResultActivityFullPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getShareFormat()Lcom/tiktok/open/sdk/share/Format;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    return-object v0
.end method

.method public final getState()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->type:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/MediaContent;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/Format;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Landroid/os/Bundle;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    return v0
.end method

.method public final setState(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    iput p1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->type:I

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .locals 3

    const-string v0, "TikTok-Open-Android-SDK-Share"

    const-string v1, "2.0.7"

    invoke-super {p0, v0, v1}, Lcom/tiktok/open/sdk/core/model/Base$Request;->toBundle(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "_aweme_open_sdk_params_client_key"

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getClientKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getMediaContent()Lcom/tiktok/open/sdk/share/model/MediaContent;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/MediaContent;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getShareFormat()Lcom/tiktok/open/sdk/share/Format;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/Format;->getFormat()I

    move-result v1

    const-string v2, "_aweme_open_sdk_params_share_format"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "_aweme_open_sdk_params_caller_package"

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "_aweme_open_sdk_params_caller_local_entry"

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getResultActivityFullPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "_aweme_open_sdk_params_state"

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getBetaFeatures()Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :goto_0
    const-string v1, "_bytedance_params_extra"

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/ShareRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ShareRequest(clientKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mediaContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", shareFormat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", resultActivityFullPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", betaFeatures="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", extras="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public validate()Z
    .locals 2

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    sget-object v1, Lcom/tiktok/open/sdk/share/Format;->GREEN_SCREEN:Lcom/tiktok/open/sdk/share/Format;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    invoke-virtual {v0}, Lcom/tiktok/open/sdk/share/model/MediaContent;->getMediaPaths()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    invoke-virtual {v0}, Lcom/tiktok/open/sdk/share/model/MediaContent;->validate()Z

    move-result v0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    const-string v0, "out"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->clientKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->mediaContent:Lcom/tiktok/open/sdk/share/model/MediaContent;

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->shareFormat:Lcom/tiktok/open/sdk/share/Format;

    invoke-virtual {v0}, Lcom/tiktok/open/sdk/share/Format;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->resultActivityFullPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->state:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->betaFeatures:Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object p2, p0, Lcom/tiktok/open/sdk/share/ShareRequest;->extras:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    return-void
.end method
