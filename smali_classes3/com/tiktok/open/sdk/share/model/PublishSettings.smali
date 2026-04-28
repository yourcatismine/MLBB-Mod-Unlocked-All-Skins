.class public final Lcom/tiktok/open/sdk/share/model/PublishSettings;
.super Ljava/lang/Object;
.source "ShareBeta.kt"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0018\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B[\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\n\u0012\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r\u00a2\u0006\u0002\u0010\u000eJ\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\nH\u00c6\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\nH\u00c6\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00010\rH\u00c6\u0003\u00a2\u0006\u0002\u0010\u0016Jd\u0010#\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\n2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\rH\u00c6\u0001\u00a2\u0006\u0002\u0010$J\t\u0010%\u001a\u00020&H\u00d6\u0001J\u0013\u0010\'\u001a\u00020\u00052\u0008\u0010(\u001a\u0004\u0018\u00010)H\u00d6\u0003J\t\u0010*\u001a\u00020&H\u00d6\u0001J\u0006\u0010+\u001a\u00020,J\t\u0010-\u001a\u00020\nH\u00d6\u0001J\u0019\u0010.\u001a\u00020/2\u0006\u00100\u001a\u0002012\u0006\u00102\u001a\u00020&H\u00d6\u0001R\u0016\u0010\u0008\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0016\u0010\u0006\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0016\u0010\u0007\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R\u0018\u0010\u000b\u001a\u0004\u0018\u00010\n8\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u001a\u0010\u000c\u001a\u0004\u0018\u00010\r8\u0006X\u0087\u0004\u00a2\u0006\n\n\u0002\u0010\u0017\u001a\u0004\u0008\u0015\u0010\u0016R\u0016\u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0010R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0018\u0010\t\u001a\u0004\u0018\u00010\n8\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0014\u00a8\u00063"
    }
    d2 = {
        "Lcom/tiktok/open/sdk/share/model/PublishSettings;",
        "Landroid/os/Parcelable;",
        "privacySetting",
        "Lcom/tiktok/open/sdk/share/model/PrivacySetting;",
        "isDirectPost",
        "",
        "allowDuet",
        "allowStitch",
        "allowComment",
        "title",
        "",
        "caption",
        "coverImageTimeStamp",
        "",
        "(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)V",
        "getAllowComment",
        "()Z",
        "getAllowDuet",
        "getAllowStitch",
        "getCaption",
        "()Ljava/lang/String;",
        "getCoverImageTimeStamp",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getPrivacySetting",
        "()Lcom/tiktok/open/sdk/share/model/PrivacySetting;",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)Lcom/tiktok/open/sdk/share/model/PublishSettings;",
        "describeContents",
        "",
        "equals",
        "other",
        "",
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
            "Lcom/tiktok/open/sdk/share/model/PublishSettings;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final allowComment:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "allow_comment"
    .end annotation
.end field

.field private final allowDuet:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "allow_duet"
    .end annotation
.end field

.field private final allowStitch:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "allow_stitch"
    .end annotation
.end field

.field private final caption:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "caption"
    .end annotation
.end field

.field private final coverImageTimeStamp:Ljava/lang/Double;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "cover_image_timestamp"
    .end annotation
.end field

.field private final isDirectPost:Z
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "is_direct_post"
    .end annotation
.end field

.field private final privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "privacy_setting"
    .end annotation
.end field

.field private final title:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "title"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/tiktok/open/sdk/share/model/PublishSettings$Creator;

    invoke-direct {v0}, Lcom/tiktok/open/sdk/share/model/PublishSettings$Creator;-><init>()V

    check-cast v0, Landroid/os/Parcelable$Creator;

    sput-object v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->CREATOR:Landroid/os/Parcelable$Creator;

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

    invoke-direct/range {v0 .. v10}, Lcom/tiktok/open/sdk/share/model/PublishSettings;-><init>(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)V
    .locals 1

    const-string v0, "privacySetting"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    iput-boolean p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    iput-boolean p3, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    iput-boolean p4, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    iput-boolean p5, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    iput-object p6, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    iput-object p7, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    iput-object p8, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/tiktok/open/sdk/share/model/PrivacySetting;->EVERYONE:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    move v2, p2

    :goto_1
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    move v3, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    const/4 v5, 0x1

    goto :goto_3

    :cond_3
    move v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    goto :goto_4

    :cond_4
    move v4, p5

    :goto_4
    and-int/lit8 v6, v0, 0x20

    const/4 v7, 0x0

    if-eqz v6, :cond_5

    move-object v6, v7

    goto :goto_5

    :cond_5
    move-object v6, p6

    :goto_5
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_6

    move-object v8, v7

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_7

    goto :goto_7

    :cond_7
    move-object/from16 v7, p8

    :goto_7
    move-object p1, p0

    move-object p2, v1

    move p3, v2

    move p4, v3

    move p5, v5

    move p6, v4

    move-object/from16 p7, v6

    move-object/from16 p8, v8

    move-object/from16 p9, v7

    invoke-direct/range {p1 .. p9}, Lcom/tiktok/open/sdk/share/model/PublishSettings;-><init>(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/tiktok/open/sdk/share/model/PublishSettings;Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;ILjava/lang/Object;)Lcom/tiktok/open/sdk/share/model/PublishSettings;
    .locals 9

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-boolean v3, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-boolean v5, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    goto :goto_3

    :cond_3
    move v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-boolean v6, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    goto :goto_4

    :cond_4
    move v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    goto :goto_7

    :cond_7
    move-object/from16 v1, p8

    :goto_7
    move-object p1, v2

    move p2, v3

    move p3, v4

    move p4, v5

    move p5, v6

    move-object p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v1

    invoke-virtual/range {p0 .. p8}, Lcom/tiktok/open/sdk/share/model/PublishSettings;->copy(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)Lcom/tiktok/open/sdk/share/model/PublishSettings;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/tiktok/open/sdk/share/model/PrivacySetting;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    return-object v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    return v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    return v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    return v0
.end method

.method public final component5()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    return v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    return-object v0
.end method

.method public final copy(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)Lcom/tiktok/open/sdk/share/model/PublishSettings;
    .locals 10

    const-string v0, "privacySetting"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/tiktok/open/sdk/share/model/PublishSettings;

    move-object v1, v0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/tiktok/open/sdk/share/model/PublishSettings;-><init>(Lcom/tiktok/open/sdk/share/model/PrivacySetting;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/Double;)V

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
    instance-of v1, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    iget-boolean v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    iget-boolean v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    iget-boolean v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    iget-boolean v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    iget-object v3, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    iget-object p1, p1, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getAllowComment()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    return v0
.end method

.method public final getAllowDuet()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    return v0
.end method

.method public final getAllowStitch()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    return v0
.end method

.method public final getCaption()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    return-object v0
.end method

.method public final getCoverImageTimeStamp()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    return-object v0
.end method

.method public final getPrivacySetting()Lcom/tiktok/open/sdk/share/model/PrivacySetting;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    invoke-virtual {v0}, Lcom/tiktok/open/sdk/share/model/PrivacySetting;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    :cond_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    move v2, v1

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_4

    const/4 v1, 0x0

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    if-nez v1, :cond_5

    const/4 v1, 0x0

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    if-nez v1, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    return v0
.end method

.method public final isDirectPost()Z
    .locals 1

    iget-boolean v0, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    return v0
.end method

.method public final toBundle()Landroid/os/Bundle;
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "publish_settings"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PublishSettings(privacySetting="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isDirectPost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", allowDuet="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", allowStitch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", allowComment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", caption="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", coverImageTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    const-string p2, "out"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->privacySetting:Lcom/tiktok/open/sdk/share/model/PrivacySetting;

    invoke-virtual {p2}, Lcom/tiktok/open/sdk/share/model/PrivacySetting;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->isDirectPost:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowDuet:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowStitch:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->allowComment:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->caption:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/tiktok/open/sdk/share/model/PublishSettings;->coverImageTimeStamp:Ljava/lang/Double;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    :goto_0
    return-void
.end method
