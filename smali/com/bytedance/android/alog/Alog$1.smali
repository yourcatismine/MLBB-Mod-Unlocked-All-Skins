.class Lcom/bytedance/android/alog/Alog$1;
.super Ljava/lang/Object;
.source "Alog.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/android/alog/Alog;->getStatus()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/regex/Pattern;

.field final synthetic b:Lcom/bytedance/android/alog/Alog;


# direct methods
.method constructor <init>(Lcom/bytedance/android/alog/Alog;Ljava/util/regex/Pattern;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/android/alog/Alog$1;->b:Lcom/bytedance/android/alog/Alog;

    iput-object p2, p0, Lcom/bytedance/android/alog/Alog$1;->a:Ljava/util/regex/Pattern;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    iget-object p1, p0, Lcom/bytedance/android/alog/Alog$1;->a:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    return p1
.end method
