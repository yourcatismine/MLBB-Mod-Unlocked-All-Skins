.class Lcom/moba/unityplugin/MediaUtil$1;
.super Ljava/lang/Object;
.source "MediaUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MediaUtil;->GetFilesFromAlbum(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$albumDir:Ljava/lang/String;

.field final synthetic val$functionName:Ljava/lang/String;

.field final synthetic val$gameObjectName:Ljava/lang/String;

.field final synthetic val$mediaColumn:[Ljava/lang/String;

.field final synthetic val$mimeType:Ljava/lang/String;

.field final synthetic val$savedDirPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$savedDirPath:Ljava/lang/String;

    iput-object p5, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$albumDir:Ljava/lang/String;

    iput-object p6, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$gameObjectName:Ljava/lang/String;

    iput-object p7, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$functionName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const-string v0, "/"

    const-string v1, "failed"

    :try_start_0
    iget-object v2, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v2, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    invoke-static {v2}, Lcom/moba/unityplugin/MediaUtil;->getEnvironmentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    const-string v6, "mime_type=? or mime_type=?"

    const/4 v2, 0x1

    new-array v7, v2, [Ljava/lang/String;

    iget-object v8, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    const-string v8, "date_modified desc"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    iget-object v4, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    aget-object v4, v4, v9

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iget-object v6, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    const/4 v8, 0x2

    aget-object v7, v7, v8

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v10, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    invoke-static {v10}, Lcom/moba/unityplugin/MediaUtil;->getEnvironmentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    invoke-static {v10, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$savedDirPath:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$albumDir:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v4, :cond_1

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_0

    invoke-static {v5}, Lcom/moba/unityplugin/MediaUtil;->-$$Nest$smcreateNewFile(Ljava/lang/String;)Ljava/io/File;

    :cond_0
    iget-object v5, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$activity:Landroid/app/Activity;

    iget-object v7, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    invoke-static {v5, v4, v6, v7}, Lcom/moba/unityplugin/MediaUtil;->-$$Nest$smsaveFileFromUri(Landroid/app/Activity;Landroid/net/Uri;Ljava/io/File;Ljava/lang/String;)Z

    :cond_1
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    aget-object v4, v4, v9

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iget-object v6, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mediaColumn:[Ljava/lang/String;

    aget-object v7, v7, v8

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v10, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    invoke-static {v10}, Lcom/moba/unityplugin/MediaUtil;->getEnvironmentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    invoke-static {v10, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$savedDirPath:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$albumDir:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v4, :cond_1

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v5}, Lcom/moba/unityplugin/MediaUtil;->-$$Nest$smcreateNewFile(Ljava/lang/String;)Ljava/io/File;

    :cond_2
    iget-object v5, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$activity:Landroid/app/Activity;

    iget-object v7, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$mimeType:Ljava/lang/String;

    invoke-static {v5, v4, v6, v7}, Lcom/moba/unityplugin/MediaUtil;->-$$Nest$smsaveFileFromUri(Landroid/app/Activity;Landroid/net/Uri;Ljava/io/File;Ljava/lang/String;)Z

    goto :goto_0

    :cond_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    iget-object v0, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$functionName:Ljava/lang/String;

    const-string/jumbo v3, "succeed"

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$functionName:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/MediaUtil;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "GetFilesFromAlbum, error1: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    iget-object v0, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$gameObjectName:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/MediaUtil$1;->val$functionName:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
