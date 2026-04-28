.class Lcom/vivo/vturbo/ExceptionReceiver$Instance;
.super Ljava/lang/Object;
.source "ExceptionReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/vturbo/ExceptionReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Instance"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/vivo/vturbo/ExceptionReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/vivo/vturbo/ExceptionReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/vivo/vturbo/ExceptionReceiver;-><init>(Lcom/vivo/vturbo/ExceptionReceiver$1;)V

    sput-object v0, Lcom/vivo/vturbo/ExceptionReceiver$Instance;->INSTANCE:Lcom/vivo/vturbo/ExceptionReceiver;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/vivo/vturbo/ExceptionReceiver;
    .locals 1

    sget-object v0, Lcom/vivo/vturbo/ExceptionReceiver$Instance;->INSTANCE:Lcom/vivo/vturbo/ExceptionReceiver;

    return-object v0
.end method
