.class Lcom/moba/unityplugin/UnityMetadata$Segment;
.super Ljava/lang/Object;
.source "UnityMetadata.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/UnityMetadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Segment"
.end annotation


# static fields
.field private static final length:I = 0x800

.field private static md5s:[Ljava/lang/String; = null

.field private static p:[J = null

.field private static final size:I = 0x3


# direct methods
.method static bridge synthetic -$$Nest$sfgetmd5s()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/UnityMetadata$Segment;->md5s:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetp()[J
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/UnityMetadata$Segment;->p:[J

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputmd5s([Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/UnityMetadata$Segment;->md5s:[Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputp([J)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/UnityMetadata$Segment;->p:[J

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static release()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/UnityMetadata$Segment;->md5s:[Ljava/lang/String;

    sput-object v0, Lcom/moba/unityplugin/UnityMetadata$Segment;->p:[J

    return-void
.end method
