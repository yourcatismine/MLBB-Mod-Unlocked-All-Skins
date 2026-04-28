.class Lcom/vivo/vturbo/VturboManager$Instance;
.super Ljava/lang/Object;
.source "VturboManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/vturbo/VturboManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Instance"
.end annotation


# static fields
.field private static INSTANCE:Lcom/vivo/vturbo/VturboManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/vivo/vturbo/VturboManager;

    invoke-direct {v0}, Lcom/vivo/vturbo/VturboManager;-><init>()V

    sput-object v0, Lcom/vivo/vturbo/VturboManager$Instance;->INSTANCE:Lcom/vivo/vturbo/VturboManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/vivo/vturbo/VturboManager;
    .locals 1

    sget-object v0, Lcom/vivo/vturbo/VturboManager$Instance;->INSTANCE:Lcom/vivo/vturbo/VturboManager;

    return-object v0
.end method
