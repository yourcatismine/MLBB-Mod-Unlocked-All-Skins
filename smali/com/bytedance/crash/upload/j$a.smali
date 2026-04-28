.class Lcom/bytedance/crash/upload/j$a;
.super Ljava/lang/Object;
.source "EventUploadQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static final a:I = 0x0

.field static final b:I = 0x1

.field private static final e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/crash/upload/j$a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final c:Ljava/lang/Object;

.field final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/j$a;->e:Ljava/util/HashMap;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/upload/j$a;->c:Ljava/lang/Object;

    iput p2, p0, Lcom/bytedance/crash/upload/j$a;->d:I

    return-void
.end method

.method static a(Lcom/bytedance/crash/entity/d;)I
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/d;->isEvent()Z

    move-result p0

    return p0
.end method

.method static a(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)I
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    invoke-static {p1}, Lcom/bytedance/crash/upload/j$a;->a(Lcom/bytedance/crash/entity/d;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static get(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)Lcom/bytedance/crash/upload/j$a;
    .locals 3

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/j$a;->a(Ljava/lang/Object;Lcom/bytedance/crash/entity/d;)I

    move-result v0

    sget-object v1, Lcom/bytedance/crash/upload/j$a;->e:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/upload/j$a;

    if-nez v2, :cond_0

    new-instance v2, Lcom/bytedance/crash/upload/j$a;

    invoke-static {p1}, Lcom/bytedance/crash/upload/j$a;->a(Lcom/bytedance/crash/entity/d;)I

    move-result p1

    invoke-direct {v2, p0, p1}, Lcom/bytedance/crash/upload/j$a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v2
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    instance-of v0, p1, Lcom/bytedance/crash/upload/j$a;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    check-cast p1, Lcom/bytedance/crash/upload/j$a;

    iget v0, p0, Lcom/bytedance/crash/upload/j$a;->d:I

    iget v2, p1, Lcom/bytedance/crash/upload/j$a;->d:I

    if-eq v0, v2, :cond_2

    return v1

    :cond_2
    iget-object v0, p0, Lcom/bytedance/crash/upload/j$a;->c:Ljava/lang/Object;

    iget-object p1, p1, Lcom/bytedance/crash/upload/j$a;->c:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/upload/j$a;->c:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/bytedance/crash/upload/j$a;->d:I

    add-int/2addr v0, v1

    return v0
.end method
