.class public Lcom/moba/unityplugin/SocialShare;
.super Ljava/lang/Object;
.source "SocialShare.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SocialShare"

.field private static mContext:Landroid/content/Context;

.field private static mDebug:Z

.field private static mSocialShare:Lcom/moba/unityplugin/SocialShare;


# direct methods
.method static bridge synthetic -$$Nest$sfgetmDebug()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    return v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-object p1, Lcom/moba/unityplugin/SocialShare;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/moba/unityplugin/SocialShare;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialShare;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    if-nez v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/SocialShare;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/SocialShare;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/moba/unityplugin/SocialShare;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    :cond_0
    sget-object p0, Lcom/moba/unityplugin/SocialShare;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    return-object p0
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public shareMultipleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/moba/unityplugin/SocialShare;->mContext:Landroid/content/Context;

    const-string v1, "SocialShare"

    if-nez v0, :cond_1

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "shareMultipleImage, mContext is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_3

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_2

    const-string/jumbo p1, "shareMultipleImage, activity is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const-string p1, "Share Images"

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    const-string p2, "Subject"

    :cond_7
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    :cond_8
    const-string p3, "Content"

    :cond_9
    if-eqz p4, :cond_b

    :try_start_0
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_b

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_0
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_c

    invoke-interface {p4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    invoke-static {v0, v4}, Lcom/moba/unityplugin/Utile;->UriFromFile(Landroid/app/Activity;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_b
    const/4 v2, 0x0

    :cond_c
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p4

    if-lez p4, :cond_d

    new-instance p4, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND_MULTIPLE"

    invoke-direct {p4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "image/*"

    invoke-virtual {p4, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {p4, v3, v2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    goto :goto_1

    :cond_d
    new-instance p4, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {p4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string/jumbo v2, "text/plain"

    invoke-virtual {p4, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    :goto_1
    const-string v2, "android.intent.extra.SUBJECT"

    invoke-virtual {p4, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {p4, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p2, Lcom/moba/unityplugin/SocialShare$3;

    invoke-direct {p2, p0, v0, p4, p1}, Lcom/moba/unityplugin/SocialShare$3;-><init>(Lcom/moba/unityplugin/SocialShare;Landroid/app/Activity;Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    sget-boolean p2, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p2, :cond_e

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareMultipleImage, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    :goto_3
    return-void
.end method

.method public shareSingleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/SocialShare;->mContext:Landroid/content/Context;

    const-string v1, "SocialShare"

    if-nez v0, :cond_1

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "shareSingleImage, mContext is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_3

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_2

    const-string/jumbo p1, "shareSingleImage, activity is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const-string p1, "Share Image"

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    const-string p2, "Subject"

    :cond_7
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    :cond_8
    const-string p3, "Content"

    :cond_9
    if-eqz p4, :cond_a

    :try_start_0
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    invoke-static {v0, p4}, Lcom/moba/unityplugin/Utile;->UriFromFile(Landroid/app/Activity;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    goto :goto_0

    :cond_a
    const/4 p4, 0x0

    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_b

    const-string v3, "image/*"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v2, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_1

    :cond_b
    const-string/jumbo p4, "text/plain"

    invoke-virtual {v2, p4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    :goto_1
    const-string p4, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {v2, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p2, Lcom/moba/unityplugin/SocialShare$2;

    invoke-direct {p2, p0, v0, v2, p1}, Lcom/moba/unityplugin/SocialShare$2;-><init>(Lcom/moba/unityplugin/SocialShare;Landroid/app/Activity;Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p2, :cond_c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareSingleImage, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_2
    return-void
.end method

.method public shareText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/SocialShare;->mContext:Landroid/content/Context;

    const-string v1, "SocialShare"

    if-nez v0, :cond_1

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "shareText, mContext is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_3

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_2

    const-string/jumbo p1, "shareText, activity is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const-string p1, "Share Text"

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    const-string p2, "Subject"

    :cond_7
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    :cond_8
    const-string p3, "Content"

    :cond_9
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string/jumbo v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {v2, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p2, Lcom/moba/unityplugin/SocialShare$1;

    invoke-direct {p2, p0, v0, v2, p1}, Lcom/moba/unityplugin/SocialShare$1;-><init>(Lcom/moba/unityplugin/SocialShare;Landroid/app/Activity;Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p2, :cond_a

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareText, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_0
    return-void
.end method

.method public shareVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/SocialShare;->mContext:Landroid/content/Context;

    const-string v1, "SocialShare"

    if-nez v0, :cond_1

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "shareVideo, mContext is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_3

    sget-boolean p1, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p1, :cond_2

    const-string/jumbo p1, "shareVideo, activity is null"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    const-string p1, "Share Video"

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    const-string p2, "Subject"

    :cond_7
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    :cond_8
    const-string p3, "Content"

    :cond_9
    if-eqz p4, :cond_a

    :try_start_0
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    invoke-static {v0, p4}, Lcom/moba/unityplugin/Utile;->UriFromFile(Landroid/app/Activity;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    goto :goto_0

    :cond_a
    const/4 p4, 0x0

    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_b

    const-string/jumbo v3, "video/*"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v2, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_1

    :cond_b
    const-string/jumbo p4, "text/plain"

    invoke-virtual {v2, p4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    :goto_1
    const-string p4, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {v2, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p2, Lcom/moba/unityplugin/SocialShare$4;

    invoke-direct {p2, p0, v0, v2, p1}, Lcom/moba/unityplugin/SocialShare$4;-><init>(Lcom/moba/unityplugin/SocialShare;Landroid/app/Activity;Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/moba/unityplugin/SocialShare;->mDebug:Z

    if-eqz p2, :cond_c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "shareVideo, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_2
    return-void
.end method
