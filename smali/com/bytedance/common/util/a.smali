.class public Lcom/bytedance/common/util/a;
.super Ljava/lang/Object;
.source "GingerBreadV10Compat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/util/a$b;,
        Lcom/bytedance/common/util/a$a;
    }
.end annotation


# static fields
.field static final a:Lcom/bytedance/common/util/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/common/util/a$b;

    invoke-direct {v0}, Lcom/bytedance/common/util/a$b;-><init>()V

    sput-object v0, Lcom/bytedance/common/util/a;->a:Lcom/bytedance/common/util/a$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createVideoThumbnail(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/a;->a:Lcom/bytedance/common/util/a$a;

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/common/util/a$a;->createVideoThumbnail(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createVideoThumbnail(Ljava/lang/String;III)Landroid/graphics/Bitmap;
    .locals 1

    sget-object v0, Lcom/bytedance/common/util/a;->a:Lcom/bytedance/common/util/a$a;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/bytedance/common/util/a$a;->createVideoThumbnail(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
