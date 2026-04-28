.class public final Lcom/tiktok/open/sdk/share/model/BetaFeatures;
.super Ljava/lang/Object;
.source "ShareBeta.kt"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001c\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0099\u0001\u0012\u0018\u0008\u0002\u0010\u0002\u001a\u0012\u0012\u0004\u0012\u00020\u00040\u0003j\u0008\u0012\u0004\u0012\u00020\u0004`\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0004\u00122\u0008\u0002\u0010\t\u001a,\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u00010\nj\u0015\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u0001`\u000c\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\r\u0012\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u0012\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u0012\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u0012\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0015\u00a2\u0006\u0002\u0010\u0016J\u0019\u0010\'\u001a\u0012\u0012\u0004\u0012\u00020\u00040\u0003j\u0008\u0012\u0004\u0012\u00020\u0004`\u0005H\u00c6\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J3\u0010*\u001a,\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u00010\nj\u0015\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u0001`\u000c\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\rH\u00c6\u0003J\u000b\u0010+\u001a\u0004\u0018\u00010\u000fH\u00c6\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0011H\u00c6\u0003J\u0010\u0010-\u001a\u0004\u0018\u00010\u0013H\u00c6\u0003\u00a2\u0006\u0002\u0010\u001dJ\t\u0010.\u001a\u00020\u0015H\u00c6\u0003J\u00a2\u0001\u0010/\u001a\u00020\u00002\u0018\u0008\u0002\u0010\u0002\u001a\u0012\u0012\u0004\u0012\u00020\u00040\u0003j\u0008\u0012\u0004\u0012\u00020\u0004`\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u000422\u0008\u0002\u0010\t\u001a,\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u00010\nj\u0015\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u0001`\u000c\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\r2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0015H\u00c6\u0001\u00a2\u0006\u0002\u00100J\t\u00101\u001a\u000202H\u00d6\u0001J\u0013\u00103\u001a\u00020\u00132\u0008\u00104\u001a\u0004\u0018\u00010\u000bH\u00d6\u0003J\t\u00105\u001a\u000202H\u00d6\u0001J\u0006\u00106\u001a\u000207J\t\u00108\u001a\u00020\u0004H\u00d6\u0001J\u0019\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020<2\u0006\u0010=\u001a\u000202H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R;\u0010\t\u001a,\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u00010\nj\u0015\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b\u0018\u0001`\u000c\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR!\u0010\u0002\u001a\u0012\u0012\u0004\u0012\u00020\u00040\u0003j\u0008\u0012\u0004\u0012\u00020\u0004`\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0015\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u00a2\u0006\n\n\u0002\u0010\u001e\u001a\u0004\u0008\u0012\u0010\u001dR\u0011\u0010\u0014\u001a\u00020\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\"R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010$R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&\u00a8\u0006>"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/share/model/BetaFeatures;",
        "Landroid/os/Parcelable;",
        "hashTagList",
        "Ljava/util/ArrayList;",
        "",
        "Lkotlin/collections/ArrayList;",
        "anchor",
        "Lcom/tiktok/open/sdk/share/model/Anchor;",
        "shareExtra",
        "extraShareOptions",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "Lkotlinx/parcelize/RawValue;",
        "publishSettings",
        "Lcom/tiktok/open/sdk/share/model/PublishSettings;",
        "musicContent",
        "Lcom/tiktok/open/sdk/share/model/MusicContent;",
        "isPhotoMode",
        "",
        "landOption",
        "Lcom/tiktok/open/sdk/share/model/LandOption;",
        "(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)V",
        "getAnchor",
        "()Lcom/tiktok/open/sdk/share/model/Anchor;",
        "getExtraShareOptions",
        "()Ljava/util/HashMap;",
        "getHashTagList",
        "()Ljava/util/ArrayList;",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getLandOption",
        "()Lcom/tiktok/open/sdk/share/model/LandOption;",
        "getMusicContent",
        "()Lcom/tiktok/open/sdk/share/model/MusicContent;",
        "getPublishSettings",
        "()Lcom/tiktok/open/sdk/share/model/PublishSettings;",
        "getShareExtra",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)Lcom/tiktok/open/sdk/share/model/BetaFeatures;",
        "describeContents",
        "",
        "equals",
        "other",
        "hashCode",
        "toBundle",
        "Landroid/os/Bundle;",
        "toString",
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
            "Lcom/tiktok/open/sdk/share/model/BetaFeatures;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

.field private final extraShareOptions:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final hashTagList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final isPhotoMode:Ljava/lang/Boolean;

.field private final landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

.field private final musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

.field private final publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

.field private final shareExtra:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures$Creator;

    invoke-direct {v0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures$Creator;-><init>()V

    check-cast v0, Landroid/os/Parcelable$Creator;

    sput-object v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 11

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xff

    const/4 v10, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;-><init>(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/tiktok/open/sdk/share/model/Anchor;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/tiktok/open/sdk/share/model/PublishSettings;",
            "Lcom/tiktok/open/sdk/share/model/MusicContent;",
            "Ljava/lang/Boolean;",
            "Lcom/tiktok/open/sdk/share/model/LandOption;",
            ")V"
        }
    .end annotation

    const-string v0, "hashTagList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "landOption"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    iput-object p3, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    iput-object p4, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    iput-object p5, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    iput-object p6, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    iput-object p7, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    iput-object p8, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move-object v2, v3

    goto :goto_1

    :cond_1
    move-object v2, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    move-object v4, v3

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    move-object v5, v3

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    move-object v6, v3

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_5

    move-object v7, v3

    goto :goto_5

    :cond_5
    move-object v7, p6

    :goto_5
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_6

    goto :goto_6

    :cond_6
    move-object/from16 v3, p7

    :goto_6
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_7

    sget-object v0, Lcom/tiktok/open/sdk/share/model/LandOption;->DEFAULT:Lcom/tiktok/open/sdk/share/model/LandOption;

    goto :goto_7

    :cond_7
    move-object/from16 v0, p8

    :goto_7
    move-object p1, p0

    move-object p2, v1

    move-object p3, v2

    move-object p4, v4

    move-object p5, v5

    move-object p6, v6

    move-object/from16 p7, v7

    move-object/from16 p8, v3

    move-object/from16 p9, v0

    invoke-direct/range {p1 .. p9}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;-><init>(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/tiktok/open/sdk/share/model/BetaFeatures;Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;ILjava/lang/Object;)Lcom/tiktok/open/sdk/share/model/BetaFeatures;
    .locals 9

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    goto :goto_5

    :cond_5
    move-object v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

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

    invoke-virtual/range {p0 .. p8}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->copy(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final component2()Lcom/tiktok/open/sdk/share/model/Anchor;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    return-object v0
.end method

.method public final component5()Lcom/tiktok/open/sdk/share/model/PublishSettings;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    return-object v0
.end method

.method public final component6()Lcom/tiktok/open/sdk/share/model/MusicContent;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    return-object v0
.end method

.method public final component7()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component8()Lcom/tiktok/open/sdk/share/model/LandOption;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    return-object v0
.end method

.method public final copy(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)Lcom/tiktok/open/sdk/share/model/BetaFeatures;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/tiktok/open/sdk/share/model/Anchor;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/tiktok/open/sdk/share/model/PublishSettings;",
            "Lcom/tiktok/open/sdk/share/model/MusicContent;",
            "Ljava/lang/Boolean;",
            "Lcom/tiktok/open/sdk/share/model/LandOption;",
            ")",
            "Lcom/tiktok/open/sdk/share/model/BetaFeatures;"
        }
    .end annotation

    const-string v0, "hashTagList"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "landOption"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    move-object v1, v0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v9}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;-><init>(Ljava/util/ArrayList;Lcom/tiktok/open/sdk/share/model/Anchor;Ljava/lang/String;Ljava/util/HashMap;Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/MusicContent;Ljava/lang/Boolean;Lcom/tiktok/open/sdk/share/model/LandOption;)V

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
    instance-of v1, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    iget-object p1, p1, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    if-eq v1, p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getAnchor()Lcom/tiktok/open/sdk/share/model/Anchor;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    return-object v0
.end method

.method public final getExtraShareOptions()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getHashTagList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final getLandOption()Lcom/tiktok/open/sdk/share/model/LandOption;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    return-object v0
.end method

.method public final getMusicContent()Lcom/tiktok/open/sdk/share/model/MusicContent;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    return-object v0
.end method

.method public final getPublishSettings()Lcom/tiktok/open/sdk/share/model/PublishSettings;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    return-object v0
.end method

.method public final getShareExtra()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/Anchor;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/util/HashMap;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    if-nez v1, :cond_3

    const/4 v1, 0x0

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/PublishSettings;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    if-nez v1, :cond_4

    const/4 v1, 0x0

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/MusicContent;->hashCode()I

    move-result v1

    :goto_4
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    if-nez v1, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_5
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/LandOption;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isPhotoMode()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final toBundle()Landroid/os/Bundle;
    .locals 4

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "extra"

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getShareExtra()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getExtraShareOptions()Ljava/util/HashMap;

    move-result-object v1

    check-cast v1, Ljava/io/Serializable;

    const-string v2, "_aweme_open_sdk_extra_share_options"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "photo_mode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :goto_0
    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getHashTagList()Ljava/util/ArrayList;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "_aweme_open_sdk_params_target_scene"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v2, "_aweme_open_sdk_params_hashtag_list"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getAnchor()Lcom/tiktok/open/sdk/share/model/Anchor;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/Anchor;->getAnchorBusinessType()I

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_3

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/Anchor;->toBundle()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_3
    const-string v2, "anchor_source_type"

    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/Anchor;->getSourceType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getPublishSettings()Lcom/tiktok/open/sdk/share/model/PublishSettings;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/PublishSettings;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :goto_2
    invoke-virtual {p0}, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->getMusicContent()Lcom/tiktok/open/sdk/share/model/MusicContent;

    move-result-object v1

    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Lcom/tiktok/open/sdk/share/model/MusicContent;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :goto_3
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BetaFeatures(hashTagList="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", anchor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", shareExtra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", extraShareOptions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", publishSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", musicContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isPhotoMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", landOption="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 5

    const-string v0, "out"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->hashTagList:Ljava/util/ArrayList;

    check-cast v0, Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->anchor:Lcom/tiktok/open/sdk/share/model/Anchor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p1, p2}, Lcom/tiktok/open/sdk/share/model/Anchor;->writeToParcel(Landroid/os/Parcel;I)V

    :goto_0
    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->shareExtra:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->extraShareOptions:Ljava/util/HashMap;

    if-nez v0, :cond_1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_2

    :cond_1
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->publishSettings:Lcom/tiktok/open/sdk/share/model/PublishSettings;

    if-nez v0, :cond_3

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p1, p2}, Lcom/tiktok/open/sdk/share/model/PublishSettings;->writeToParcel(Landroid/os/Parcel;I)V

    :goto_3
    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->musicContent:Lcom/tiktok/open/sdk/share/model/MusicContent;

    if-nez v0, :cond_4

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_4

    :cond_4
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p1, p2}, Lcom/tiktok/open/sdk/share/model/MusicContent;->writeToParcel(Landroid/os/Parcel;I)V

    :goto_4
    iget-object p2, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->isPhotoMode:Ljava/lang/Boolean;

    if-nez p2, :cond_5

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_5

    :cond_5
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_5
    iget-object p2, p0, Lcom/tiktok/open/sdk/share/model/BetaFeatures;->landOption:Lcom/tiktok/open/sdk/share/model/LandOption;

    invoke-virtual {p2}, Lcom/tiktok/open/sdk/share/model/LandOption;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
