.class public Lcom/qiniu/droid/shortvideo/u/a;
.super Ljava/lang/Object;
.source "CompatibleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/u/a$b;,
        Lcom/qiniu/droid/shortvideo/u/a$c;
    }
.end annotation


# static fields
.field public static final c:[Ljava/lang/String;

.field public static final d:[Ljava/lang/String;


# instance fields
.field private a:Lcom/qiniu/droid/shortvideo/u/a$c;

.field private b:Lcom/qiniu/droid/shortvideo/u/a$c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "GT-I9260"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/qiniu/droid/shortvideo/u/a;->c:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/qiniu/droid/shortvideo/u/a;->d:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->d:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Build.MODEL:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CompatibleManager"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/droid/shortvideo/u/a$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/u/a;-><init>()V

    return-void
.end method

.method private c()Lcom/qiniu/droid/shortvideo/u/a$c;
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a;->c:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->c:Lcom/qiniu/droid/shortvideo/u/a$c;

    return-object v0
.end method

.method private d()Lcom/qiniu/droid/shortvideo/u/a$c;
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a;->d:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->c:Lcom/qiniu/droid/shortvideo/u/a$c;

    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    return-object v0
.end method

.method public static e()Lcom/qiniu/droid/shortvideo/u/a;
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$b;->a:Lcom/qiniu/droid/shortvideo/u/a;

    return-object v0
.end method


# virtual methods
.method public a()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/a$c;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/u/a;->c()Lcom/qiniu/droid/shortvideo/u/a$c;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/a$c;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public b()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/a$c;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/u/a;->d()Lcom/qiniu/droid/shortvideo/u/a$c;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/u/a;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/a$c;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
